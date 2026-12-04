extends Node
class_name MainConstructionLogisticsC5BI2B

# One explicit F6 action owner. No process/physics callbacks, charging,
# recovery or worker grant. All motion and cargo live on the actual drone.
@export var enable_physical_logistics_verification: bool = false
const SPEED: float = 2.0
const MAX_DELTA: float = 0.1
const EPS: float = 0.00001
var _owner_ref: WeakRef
var _drone_ref: WeakRef
var _site_ref: WeakRef
var _stage_ref: WeakRef
var _dock_ref: WeakRef
var _job: ConstructionJob
var _generation: RefCounted
var _flight_token: RefCounted
var _item: ItemDefinition
var _amount: int = 0
var _expected_transform: Transform3D
var _pickup_target: Vector3
var _delivery_target: Vector3
var phase: StringName = &"idle"
var _active: StringName = &""
var _drone_permit: bool = false
var _staging_permit: bool = false
var _transfer_open: bool = false
var _target: Vector3
var _delta: float = 0.0
var _last_step_frame: int = -1

func _ready() -> void:
	set_process(false)
	set_physics_process(false)

func _live(n: Variant) -> bool:
	return is_instance_valid(n) and n is Node and n.is_inside_tree() and not n.is_queued_for_deletion()

func exact_context() -> bool:
	if not enable_physical_logistics_verification or not _live(self) or not _live(get_parent()) or get_parent().get_node_or_null("PhysicalLogisticsVerification") != self or is_processing() or is_physics_processing():
		return false
	var owner := get_parent().get_node_or_null("OrdinaryConstructionAuthority")
	if not _live(owner):
		return false
	var script := owner.get_script() as Script
	return script != null and script.resource_path == "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd" and bool(owner.call("_c_context"))

func drone() -> PrototypeConstructionWorkerDrone:
	return _drone_ref.get_ref() as PrototypeConstructionWorkerDrone if _drone_ref != null else null

func staging() -> MainConstructionStagingC5BI2B:
	return _stage_ref.get_ref() as MainConstructionStagingC5BI2B if _stage_ref != null else null

func pristine(owner: Node, stage: MainConstructionStagingC5BI2B) -> bool:
	return exact_context() and owner == get_parent().get_node_or_null("OrdinaryConstructionAuthority") and phase == &"idle" and _flight_token == null and _active == &"" and _live(stage) and stage.get_parent() == get_parent() and stage == get_parent().get_node_or_null("PhysicalStagingVerification") and stage.pristine(self)

func can_action(action: StringName, delta: float) -> bool:
	if not exact_context() or _active != &"":
		return false
	if action == &"step":
		return phase in [&"pickup_outbound", &"delivery_outbound"] and is_finite(delta) and delta > 0.0 and delta <= MAX_DELTA and Engine.get_physics_frames() != _last_step_frame
	if delta != 0.0:
		return false
	match action:
		&"launch": return phase == &"idle"
		&"collect": return phase == &"at_pickup"
		&"begin_delivery": return phase == &"cargo_held"
		&"unload": return phase == &"at_delivery"
	return false

func run_action(owner: Node, action: StringName, delta: float, worker: PrototypeConstructionWorkerDrone, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, dock: PrototypeDroneStorageDock, stage: MainConstructionStagingC5BI2B, item: ItemDefinition, amount: int) -> bool:
	if not can_action(action, delta) or owner != get_parent().get_node_or_null("OrdinaryConstructionAuthority") or not _live(worker) or worker != get_parent().get_node_or_null("LogisticsDrone") or not _live(site) or site.job != job or generation == null or not _live(dock) or not _live(stage):
		return false
	if not bool(owner.call("i2b_take_logistics_permit", self, action)):
		return false
	_active = action
	_delta = delta
	var ok: bool = false
	if action == &"launch":
		_owner_ref = weakref(owner)
		_drone_ref = weakref(worker)
		_site_ref = weakref(site)
		_stage_ref = weakref(stage)
		_dock_ref = weakref(dock)
		_job = job
		_generation = generation
		_item = item
		_amount = amount
		_flight_token = RefCounted.new()
		_expected_transform = worker.global_transform
		_pickup_target = dock.global_position
		_delivery_target = site.global_position + Vector3.UP * 2.0
		_staging_permit = true
		var bound := stage.bind_original(self, site, job, generation, item, amount)
		if bound and not _staging_permit:
			_target = _pickup_target
			_drone_permit = true
			ok = worker.i2b_c_launch(self, _flight_token, site, job, _target)
			if ok:
				phase = &"pickup_outbound"
	else:
		if _owner_ref.get_ref() != owner or drone() != worker or _site_ref.get_ref() != site or _job != job or _generation != generation or _dock_ref.get_ref() != dock or staging() != stage or _item != item or _amount != amount:
			_active = &""
			return false
		_drone_permit = true
		match action:
			&"step":
				_last_step_frame = Engine.get_physics_frames()
				_target = _pickup_target if phase == &"pickup_outbound" else _delivery_target
				var next := _expected_transform.origin.move_toward(_target, SPEED * delta)
				ok = worker.i2b_c_step(self, _flight_token, _target, delta)
				if ok:
					_expected_transform.origin = next
					if next.distance_to(_target) <= EPS:
						phase = &"at_pickup" if phase == &"pickup_outbound" else &"at_delivery"
			&"collect":
				_target = _pickup_target
				_transfer_open = true
				ok = worker.i2b_c_collect(self, _flight_token, _target, item, amount)
				if ok and not _transfer_open:
					phase = &"cargo_held"
			&"begin_delivery":
				_target = _delivery_target
				ok = worker.i2b_c_begin_delivery(self, _flight_token, _target)
				if ok:
					phase = &"delivery_outbound"
			&"unload":
				_target = _delivery_target
				_transfer_open = true
				ok = worker.i2b_c_unload(self, _flight_token, _target, item, amount)
				if ok and not _transfer_open:
					phase = &"staged_hold"
	var consumed := not _drone_permit and not _staging_permit and not _transfer_open
	_active = &""
	_drone_permit = false
	_staging_permit = false
	_transfer_open = false
	return ok and consumed

func i2b_take_drone_permit(worker: PrototypeConstructionWorkerDrone, token: RefCounted, action: StringName, target: Vector3, delta: float) -> bool:
	if not exact_context() or not _drone_permit or _active != action or not _live(worker) or worker != drone() or token == null or token != _flight_token or not target.is_equal_approx(_target) or delta != _delta:
		return false
	_drone_permit = false
	return true

func i2b_take_staging_permit(stage: Node, action: StringName, item: ItemDefinition, amount: int) -> bool:
	if not exact_context() or not _staging_permit or not _live(stage) or stage != staging() or item != _item or amount != _amount or not ((action == &"bind" and _active == &"launch") or (action == &"unload" and _active == &"unload" and not _drone_permit)):
		return false
	_staging_permit = false
	return true

func pickup_authorized() -> bool:
	return exact_context() and _active == &"collect" and not _drone_permit and not _transfer_open and phase == &"at_pickup" and _live(drone()) and drone().global_position.distance_to(_pickup_target) <= EPS and drone().cargo_amount() == 0

func i2b_debit_at_pickup(worker: PrototypeConstructionWorkerDrone, token: RefCounted, item: ItemDefinition, amount: int) -> bool:
	if not exact_context() or _active != &"collect" or _drone_permit or not _transfer_open or worker != drone() or token != _flight_token or item != _item or amount != _amount or worker.global_position.distance_to(_pickup_target) > EPS:
		return false
	_transfer_open = false
	var owner := _owner_ref.get_ref() as Node
	return _live(owner) and bool(owner.call("i2b_c_debit", self))

func i2b_credit_at_delivery(worker: PrototypeConstructionWorkerDrone, token: RefCounted, item: ItemDefinition, amount: int) -> int:
	if not exact_context() or _active != &"unload" or _drone_permit or not _transfer_open or worker != drone() or token != _flight_token or item != _item or amount != _amount or worker.global_position.distance_to(_delivery_target) > EPS or worker.cargo_item() != item or worker.cargo_amount() != amount:
		return 0
	_transfer_open = false
	_staging_permit = true
	var accepted := staging().receive_original(self, _site_ref.get_ref() as ConstructionSite, _job, _generation, item, amount)
	# Never hide an actual accepted quantity from the drone. Outer custody
	# proof detects any unexpected partial or inconsistent transfer.
	_staging_permit = false
	return accepted

func valid_custody(owner: Node, worker: PrototypeConstructionWorkerDrone, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, dock: PrototypeDroneStorageDock, stage: MainConstructionStagingC5BI2B, item: ItemDefinition, amount: int, helper: MainConstructionReservationsC5BI2B) -> bool:
	if not exact_context() or _active != &"" or _drone_permit or _staging_permit or _transfer_open or _flight_token == null or not _live(worker) or not _live(site) or not _live(dock) or not _live(stage) or not _live(helper) or _owner_ref == null or _owner_ref.get_ref() != owner or drone() != worker or _site_ref.get_ref() != site or site.job != job or _job != job or _generation != generation or _dock_ref.get_ref() != dock or staging() != stage or _item != item or _amount != amount:
		return false
	if not worker.i2b_c_matches(self, _flight_token, site, job) or not worker.global_transform.is_equal_approx(_expected_transform) or not dock.global_position.is_equal_approx(_pickup_target) or not stage.matches_original(self, site, job, generation, item, amount) or not helper.valid_ledger() or not stage.marker().global_position.is_equal_approx(_delivery_target):
		return false
	if worker.is_processing() or worker.is_physics_processing() or worker.grants_worker_readiness():
		return false
	var expected_state: int = PrototypeConstructionWorkerDrone.FlightState.IDLE
	match phase:
		&"pickup_outbound": expected_state = PrototypeConstructionWorkerDrone.FlightState.PICKUP_OUTBOUND
		&"at_pickup": expected_state = PrototypeConstructionWorkerDrone.FlightState.AT_PICKUP
		&"cargo_held": expected_state = PrototypeConstructionWorkerDrone.FlightState.CARGO_HELD
		&"delivery_outbound": expected_state = PrototypeConstructionWorkerDrone.FlightState.DELIVERY_OUTBOUND
		&"at_delivery": expected_state = PrototypeConstructionWorkerDrone.FlightState.AT_DELIVERY
		&"staged_hold": expected_state = PrototypeConstructionWorkerDrone.FlightState.DELIVERED
		_: return false
	if worker.get_flight_state() != expected_state:
		return false
	var unpicked := phase in [&"pickup_outbound", &"at_pickup"]
	var delivered := phase == &"staged_hold"
	if unpicked:
		if worker._cargo_site != null or worker._cargo_job != null or worker._cargo_definition != null or not helper.matches_claim(site, job, generation, item, amount):
			return false
	else:
		if worker._cargo_site == null or worker._cargo_site.get_ref() != site or worker._cargo_job != job or worker._cargo_definition != site.target_definition or not helper.matches_picked(site, job, generation, item, amount):
			return false
	var cargo := 0 if unpicked or delivered else amount
	var staged := amount if delivered else 0
	return worker.cargo_amount() == cargo and worker.cargo_item() == (item if cargo > 0 else null) and stage.physical_amount() == staged and helper.stock().get_total_amount() + cargo + staged + helper._withdrawn == 15

func snapshot() -> Dictionary:
	var worker := drone()
	var stage := staging()
	return {"phase": phase, "cargo": worker.cargo_amount() if _live(worker) else (-1 if _flight_token != null else 0), "staged": stage.physical_amount() if _live(stage) else (-1 if _flight_token != null else 0), "position": worker.global_position if _live(worker) else Vector3.ZERO, "launched": _flight_token != null}
