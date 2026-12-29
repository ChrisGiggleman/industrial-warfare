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
var _d_home: Vector3
var _d_outcome: StringName = &""
var _d_released_token: RefCounted
var _d_release_receipt: Dictionary = {}
var _a_handoff_receipt: Dictionary = {}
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

func mixed_step(owner: Node, helper: MainConstructionReservationsC5BI2B, cancel: bool, delta: float) -> bool:
	if not exact_context() or owner != get_parent().get_node_or_null("OrdinaryConstructionAuthority") or helper != _d_helper() or helper.mixed == null:
		return false
	return helper.mixed.step(owner, helper, self, cancel, delta)

func can_action(action: StringName, delta: float) -> bool:
	if not exact_context() or _active != &"" or not _a_handoff_receipt.is_empty():
		return false
	if action == &"step":
		return (phase in [&"pickup_outbound", &"delivery_outbound"] or (d_context() and phase in [&"return_loaded", &"return_home"])) and is_finite(delta) and delta > 0.0 and delta <= MAX_DELTA and Engine.get_physics_frames() != _last_step_frame
	if delta != 0.0:
		return false
	if d_context():
		if not _live(_d_helper()):
			return false
		match action:
			&"home": return phase in [&"staged_hold", &"returned_hold"]
			&"abort_empty": return phase in [&"pickup_outbound", &"at_pickup"]
			&"abort_loaded": return phase in [&"cargo_held", &"delivery_outbound", &"at_delivery"]
			&"retry": return phase == &"capacity_wait"
			&"release_return": return phase in [&"return_loaded", &"at_return_dock"]
			&"deposit": return phase == &"at_return_dock"
			&"d_aux_add": return phase == &"cargo_held" and not _d_helper()._d_aux_added and _d_helper()._expected_stock == 10
			&"d_aux_remove": return phase == &"capacity_wait" and _d_helper()._d_aux_added and not _d_helper()._d_aux_removed and _d_helper()._expected_stock == 36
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
		_d_home = worker.global_position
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
				if _d_helper().freight.matches(site, generation):
					_staging_permit = true
					ok = _d_helper().adopt(self, site, generation)
					if ok:
						worker._cargo_site = weakref(site)
						worker._cargo_job = job
						worker._cargo_definition = site.target_definition
						worker._state = PrototypeConstructionWorkerDrone.FlightState.DOCKED
						_d_outcome = &"delivered"
						phase = &"parked"
	else:
		if _owner_ref.get_ref() != owner or drone() != worker or _site_ref.get_ref() != site or _job != job or _generation != generation or _dock_ref.get_ref() != dock or staging() != stage or _item != item or _amount != amount:
			_active = &""
			return false
		if d_context() and (action in [&"home", &"abort_empty", &"abort_loaded", &"retry", &"release_return", &"deposit", &"d_aux_add", &"d_aux_remove"] or (action == &"step" and phase in [&"return_loaded", &"return_home"])):
			ok = _d_action(owner, worker, action, delta)
			var d_consumed := not _drone_permit and not _staging_permit and not _transfer_open
			_active = &""
			_drone_permit = false
			_transfer_open = false
			return ok and d_consumed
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
	if not exact_context() or not _staging_permit or not _live(stage) or stage != staging() or item != _item or amount != _amount or not ((action == &"bind" and _active == &"launch") or (action == &"unload" and _active in [&"unload", &"launch"] and not _drone_permit)):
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
	var stage_ok := stage.matches_original(self, site, job, generation, item, amount)
	if not _a_handoff_receipt.is_empty():
		stage_ok = i2b_a_handoff_matches(owner, _a_handoff_receipt.token, _a_handoff_receipt.escrow) and stage.i2b_a_matches_sealed(owner, _a_handoff_receipt.token)
	if not worker.i2b_c_matches(self, _flight_token, site, job) or (not helper.freight.flying(worker) and not worker.global_transform.is_equal_approx(_expected_transform)) or not dock.global_position.is_equal_approx(_pickup_target) or not stage_ok or not helper.valid_ledger() or not stage.marker().global_position.is_equal_approx(_delivery_target):
		return false
	if worker.is_processing() or worker.is_physics_processing() or worker.grants_worker_readiness():
		return false
	if d_context() and phase in [&"return_home", &"parked", &"capacity_wait", &"return_loaded", &"at_return_dock", &"returned_hold"]:
		return _d_valid(worker, site, job, generation, item, amount, helper, stage)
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
	if d_context() and not unpicked and (not helper._picked_receipt.is_read_only() or helper._picked_receipt.get("flight_token") != _flight_token):
		return false
	var cargo := 0 if unpicked or delivered else amount
	var staged := amount if delivered else 0
	return worker.cargo_amount() == cargo and worker.cargo_item() == (item if cargo > 0 else null) and stage.physical_amount() == staged and helper.construction_stock() + cargo + staged + helper._withdrawn == helper._i2c_base_stock + (helper._d_aux_balance if d_context() else 0)

func snapshot() -> Dictionary:
	var worker := drone()
	var stage := staging()
	var result := {"phase": phase, "cargo": worker.cargo_amount() if _live(worker) else (-1 if _flight_token != null else 0), "staged": stage.physical_amount() if _live(stage) else (-1 if _flight_token != null else 0), "position": worker.global_position if _live(worker) else Vector3.ZERO, "launched": _flight_token != null}
	if d_context():
		result["return_outcome"] = _d_outcome
		result["return_home"] = _d_home
		result["return_claimed"] = d_has_return_claim() if _live(_d_helper()) else false
	return result

func d_context() -> bool:
	if not exact_context():
		return false
	return bool(get_parent().get_node("OrdinaryConstructionAuthority").call("_d_context"))

func _d_helper() -> MainConstructionReservationsC5BI2B:
	return get_parent().get_node_or_null("ReservationVerification") as MainConstructionReservationsC5BI2B

func d_has_return_claim() -> bool:
	return d_context() and _live(_d_helper()) and _d_helper()._d_return_token != null

func d_inventory_authorized(action: StringName) -> bool:
	if not d_context() or _drone_permit or _owner_ref == null or not _live(drone()):
		return false
	match action:
		&"release": return _active == &"abort_empty" and phase in [&"pickup_outbound", &"at_pickup"] and drone().cargo_amount() == 0
		&"d_reserve": return _active in [&"abort_loaded", &"retry"] and drone().cargo_item() == _item and drone().cargo_amount() == _amount
		&"d_release": return _active == &"release_return" and phase in [&"return_loaded", &"at_return_dock"] and drone().cargo_item() == _item and drone().cargo_amount() == _amount
		&"d_deposit": return _active == &"deposit" and phase == &"at_return_dock" and not _transfer_open and drone().global_position.distance_to(_pickup_target) <= EPS and drone().cargo_item() == _item and drone().cargo_amount() == _amount
		&"d_aux_add", &"d_aux_remove": return _active == action and drone().cargo_amount() == _amount
	return false

func _d_action(owner: Node, worker: PrototypeConstructionWorkerDrone, action: StringName, delta: float) -> bool:
	if action in [&"d_aux_add", &"d_aux_remove"]:
		return bool(owner.call("i2b_d_inventory", self, action))
	if action == &"abort_empty":
		_d_released_token = _d_helper()._claim_token
		if _d_released_token == null or not bool(owner.call("i2b_d_inventory", self, &"release")):
			return false
		_d_release_receipt = {"flight_token": _flight_token, "stock_token": _d_released_token, "job": _job, "generation": _generation, "item": _item, "amount": _amount, "source": weakref(_d_helper().stock()), "dock": _dock_ref, "revision": _d_helper().construction_revision()}
		_d_release_receipt.make_read_only()
		_d_outcome = &"empty_abort"
	elif action == &"home":
		_d_outcome = &"delivered" if phase == &"staged_hold" else &"loaded_abort"
	elif action in [&"abort_loaded", &"retry"]:
		_d_outcome = &"loaded_abort"
		if _d_helper().stock().get_available_space() >= _amount:
			if not bool(owner.call("i2b_d_inventory", self, &"d_reserve")):
				return false
	elif action == &"release_return":
		if not bool(owner.call("i2b_d_inventory", self, &"d_release")):
			return false
	if action in [&"home", &"abort_empty", &"abort_loaded", &"retry", &"release_return"]:
		_target = _d_home if action in [&"home", &"abort_empty"] else _pickup_target
		_drone_permit = true
		if not worker.i2b_d_begin(self, _flight_token, action, _target):
			return false
		phase = &"return_home" if action in [&"home", &"abort_empty"] else (&"return_loaded" if d_has_return_claim() else &"capacity_wait")
		return true
	if action == &"step":
		_last_step_frame = Engine.get_physics_frames()
		_target = _pickup_target if phase == &"return_loaded" else _d_home
		var next := _expected_transform.origin.move_toward(_target, SPEED * delta)
		_drone_permit = true
		if not worker.i2b_d_step(self, _flight_token, _target, delta):
			return false
		_expected_transform.origin = next
		if next.distance_to(_target) <= EPS:
			phase = &"at_return_dock" if phase == &"return_loaded" else &"parked"
		return true
	if action == &"deposit":
		_target = _pickup_target
		_drone_permit = true
		_transfer_open = true
		if not worker.i2b_d_deposit(self, _flight_token, _target, _item, _amount) or _transfer_open:
			return false
		phase = &"returned_hold"
		return true
	return false

func d_credit_return(worker: PrototypeConstructionWorkerDrone, token: RefCounted, item: ItemDefinition, amount: int) -> bool:
	if not d_context() or _active != &"deposit" or _drone_permit or not _transfer_open or worker != drone() or token != _flight_token or item != _item or amount != _amount or worker.global_position.distance_to(_pickup_target) > EPS:
		return false
	_transfer_open = false
	return bool(_owner_ref.get_ref().call("i2b_d_inventory", self, &"d_deposit"))

func _d_valid(worker: PrototypeConstructionWorkerDrone, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int, helper: MainConstructionReservationsC5BI2B, stage: MainConstructionStagingC5BI2B) -> bool:
	var expected: int
	match phase:
		&"return_home": expected = PrototypeConstructionWorkerDrone.FlightState.RECOVERY_HOME
		&"parked": expected = PrototypeConstructionWorkerDrone.FlightState.DOCKED
		&"capacity_wait": expected = PrototypeConstructionWorkerDrone.FlightState.RECOVERY_WAIT
		&"return_loaded": expected = PrototypeConstructionWorkerDrone.FlightState.RECOVERY_OUTBOUND
		&"at_return_dock": expected = PrototypeConstructionWorkerDrone.FlightState.AT_RECOVERY
		&"returned_hold": expected = PrototypeConstructionWorkerDrone.FlightState.DELIVERED
		_: return false
	var loaded := phase in [&"capacity_wait", &"return_loaded", &"at_return_dock"]
	var cargo := amount if loaded else 0
	var held := amount if not _a_handoff_receipt.is_empty() and phase == &"parked" and _d_outcome == &"delivered" else 0
	var staged := amount - held if _d_outcome == &"delivered" else 0
	var independent := held > 0 and helper.freight.flying(worker)
	if (not independent and (worker.get_flight_state() != expected or worker.cargo_amount() != cargo or worker.cargo_item() != (item if loaded else null))) or helper.has_claim() or stage.physical_amount() != staged:
		return false
	if (helper._d_return_token != null) != (phase in [&"return_loaded", &"at_return_dock"]):
		return false
	if _d_outcome == &"empty_abort":
		if _d_released_token == null or _d_release_receipt.is_empty() or not _d_release_receipt.is_read_only() or _d_release_receipt.stock_token != _d_released_token or _d_release_receipt.flight_token != _flight_token or _d_release_receipt.job != job or _d_release_receipt.generation != generation or _d_release_receipt.item != item or _d_release_receipt.amount != amount or _d_release_receipt.source.get_ref() != helper.stock() or _d_release_receipt.dock.get_ref() != _dock_ref.get_ref() or _d_release_receipt.revision != helper.construction_revision() or helper._picked_amount != 0 or worker._cargo_site != null or worker._cargo_job != null or worker._cargo_definition != null:
			return false
	elif _d_outcome in [&"delivered", &"loaded_abort"]:
		if not helper.matches_picked(site, job, generation, item, amount) or not helper._picked_receipt.is_read_only() or helper._picked_receipt.get("flight_token") != _flight_token or worker._cargo_site == null or worker._cargo_site.get_ref() != site or worker._cargo_job != job or worker._cargo_definition != site.target_definition:
			return false
		if _d_outcome == &"loaded_abort" and not loaded:
			var receipt := helper._d_return_receipt
			if helper._d_returned != amount or receipt.is_empty() or not receipt.is_read_only() or receipt.flight_token != _flight_token or receipt.pickup_token != helper._picked_receipt.stock_token or receipt.return_token == null or receipt.job != job or receipt.generation != generation or receipt.source.get_ref() != helper.stock() or receipt.dock.get_ref() != _dock_ref.get_ref() or receipt.item != item or receipt.amount != amount or receipt.credit_revision != helper.construction_revision():
				return false
		elif helper._d_returned != 0:
			return false
	else:
		return false
	return helper.construction_stock() + cargo + staged + held + helper._withdrawn == helper._i2c_base_stock + helper._d_aux_balance

# A may seal only the original successful delivered-and-parked mission.
# The old D custody validation remains authoritative before the debit.
func i2b_a_delivered_parked_proof(owner: Node) -> bool:
	if not exact_context() or not _live(owner) or owner != get_parent().get_node_or_null("OrdinaryConstructionAuthority") or not owner.has_method("_a_context") or not bool(owner.call("_a_context")) or _job == null or not _job.i2b_a_guarded() or phase != &"parked" or _d_outcome != &"delivered" or not _a_handoff_receipt.is_empty():
		return false
	var helper := _d_helper()
	var worker := drone()
	if not _live(helper) or not _live(worker) or not worker.global_position.is_equal_approx(_d_home) or worker.cargo_amount() != 0 or helper.has_claim() or d_has_return_claim() or helper._withdrawn != 0 or helper._d_aux_balance != 0 or helper.construction_stock() != helper._i2c_base_stock - int(owner.call("u1a_active_amount")):
		return false
	return valid_custody(owner, worker, _site_ref.get_ref() as ConstructionSite, _job, _generation, _dock_ref.get_ref() as PrototypeDroneStorageDock, staging(), _item, _amount, helper)

func i2b_a_accept_handoff(owner: Node, token: RefCounted, receipt: Dictionary) -> bool:
	if not exact_context() or not _live(owner) or owner != get_parent().get_node_or_null("OrdinaryConstructionAuthority") or not owner.has_method("_a_context") or not bool(owner.call("_a_context")) or token == null or _job == null or not _job.i2b_a_guarded() or phase != &"parked" or _d_outcome != &"delivered" or _active != &"" or not _a_handoff_receipt.is_empty() or receipt.is_empty() or not receipt.is_read_only():
		return false
	var stage := staging()
	var helper := _d_helper()
	var worker := drone()
	if not _live(stage) or not _live(helper) or not _live(worker) or not _live(_site_ref.get_ref()) or not _live(_dock_ref.get_ref()) or not stage.i2b_a_matches_sealed(owner, token) or not helper.valid_ledger() or not helper.matches_picked(_site_ref.get_ref() as ConstructionSite, _job, _generation, _item, _amount) or worker.cargo_amount() != 0 or not worker.global_transform.is_equal_approx(_expected_transform) or helper.has_claim() or d_has_return_claim():
		return false
	if receipt.get("token") != token or receipt.get("job") != _job or receipt.get("generation") != _generation or receipt.get("item") != _item or receipt.get("amount") != _amount or receipt.get("pickup") != helper._picked_receipt or receipt.get("debit") != stage._a_debit_receipt:
		return false
	if not owner.has_method("i2b_a_take_escrow_permit") or not bool(owner.call("i2b_a_take_escrow_permit", self, token, &"handoff")):
		return false
	_a_handoff_receipt = {"token": token, "job": _job, "generation": _generation, "flight_token": _flight_token, "escrow": receipt}
	_a_handoff_receipt.make_read_only()
	return true

func i2b_a_handoff_matches(owner: Node, token: RefCounted, receipt: Dictionary) -> bool:
	return exact_context() and _live(owner) and owner == get_parent().get_node_or_null("OrdinaryConstructionAuthority") and owner.has_method("_a_context") and bool(owner.call("_a_context")) and token != null and phase == &"parked" and _d_outcome == &"delivered" and _active == &"" and not _a_handoff_receipt.is_empty() and _a_handoff_receipt.is_read_only() and _a_handoff_receipt.token == token and _a_handoff_receipt.job == _job and _a_handoff_receipt.generation == _generation and _a_handoff_receipt.flight_token == _flight_token and _a_handoff_receipt.escrow == receipt

func i2c_rearm(owner: Node, generation: RefCounted, receipt: Dictionary) -> bool:
	if not exact_context() or _active != &"" or _drone_permit or _staging_permit or _transfer_open or _generation != generation or _flight_token != receipt.flight or _job != receipt.job or not bool(owner.call("i2c_take_rearm", self, generation, receipt, &"logistics")):
		return false
	_owner_ref = null
	_drone_ref = null
	_site_ref = null
	_stage_ref = null
	_dock_ref = null
	_job = null
	_generation = null
	_flight_token = null
	_item = null
	_amount = 0
	_d_outcome = &""
	_d_released_token = null
	_d_release_receipt = {}
	_a_handoff_receipt = {}
	phase = &"idle"
	return true
