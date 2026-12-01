extends Node
class_name PowerExtensionOwnerC5PB3B

const SCOPE := "res://scenes/core/isolated_power_extension_c5p_b3.tscn"
const POLE := preload("res://data/buildings/prototype_power_pole.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const SPEED: float = 2.0
const BILL: int = 2

@export var enable_extension_logistics: bool = false
@export var enable_extension_construction: bool = false
var _construction_latched: bool = false
var _builder: PowerExtensionLogisticsDroneC5PB3B
var _escrow: PowerExtensionEscrowC5PB3B
var _scheduler: PowerExtensionSlotSchedulerC5PB3B
var _builder_home: Vector3
var _builder_expected: Vector3
var _receipt: RefCounted
var _permit: bool = false
var _work_delta: float = 0.0
var completed_pole: PrototypePowerStructure
var _latched: bool = false
var _busy: bool = false
var _action: StringName = &""
var phase: StringName = &"idle"
var diagnostic: StringName = &""
var site: ConstructionSite
var job: GuardedPowerExtensionJobC5PB3B
var _policy: BoundedPowerExtensionPolicyC5PB3A
var _network: ConstructionPowerCoverageNetwork
var _hub: PrototypePowerStructure
var _stock: InventoryComponent
var _buffer: InventoryComponent
var _drone: PowerExtensionLogisticsDroneC5PB3B
var _placement: Transform3D
var _ticket: RefCounted
var _stock_token: RefCounted
var _home: Vector3
var _hover: Vector3
var _expected_position: Vector3
var _initial_stock: int
var _stock_revision: int
var _buffer_revision: int
var _site_id: int

func _live(value: Variant) -> bool:
	return is_instance_valid(value) and value is Node and value.is_inside_tree() and not value.is_queued_for_deletion()

func _scope() -> Node3D:
	return get_parent() as Node3D

func configure_logistics() -> bool:
	var scope := _scope()
	if _latched or not enable_extension_logistics or not _live(scope) or scope.scene_file_path != SCOPE or scope.get_node_or_null("ExtensionOwner") != self or not _live(self):
		return false
	var policy := scope.get_node_or_null("ExtensionPolicy") as BoundedPowerExtensionPolicyC5PB3A
	var hub := scope.get_node_or_null("MainHub") as PrototypePowerStructure
	var network := scope.get_node_or_null("PowerNetwork") as ConstructionPowerCoverageNetwork
	var drone := scope.get_node_or_null("ExtensionLogisticsDrone") as PowerExtensionLogisticsDroneC5PB3B
	var buffer := scope.get_node_or_null("ExtensionStagedBuffer") as InventoryComponent
	if not _live(policy) or not policy.is_latched() or not policy._root_valid(self) or not _live(hub) or not _live(network) or not _live(drone) or not _live(buffer) or buffer.get_total_amount() != 0 or buffer.max_capacity != BILL or drone.cargo_amount() != 0:
		return false
	var stock := hub.get_node_or_null("InventoryComponent") as InventoryComponent
	if not _live(stock) or stock.get_reserved_amount(INGOT) != 0 or stock.get_total_amount() != stock.get_amount(INGOT):
		return false
	if enable_extension_construction:
		var builder := scope.get_node_or_null("ExtensionBuilderDrone") as PowerExtensionLogisticsDroneC5PB3B
		var escrow := scope.get_node_or_null("ExtensionEscrow") as PowerExtensionEscrowC5PB3B
		var scheduler := scope.get_node_or_null("ExtensionSlotScheduler") as PowerExtensionSlotSchedulerC5PB3B
		if not _live(builder) or builder == drone or builder.cargo_amount() != 0 or not _live(escrow) or escrow.held_amount() != 0 or escrow.committed_amount() != 0 or not _live(scheduler) or scheduler._job != null:
			return false
		_builder = builder
		_escrow = escrow
		_scheduler = scheduler
		_builder_home = hub.global_position + Vector3(0.65, 2.0, 0.0)
		_builder.global_position = _builder_home
		_builder_expected = _builder_home
		_construction_latched = true
	_policy = policy
	_hub = hub
	_network = network
	_stock = stock
	_buffer = buffer
	_drone = drone
	_home = hub.global_position + Vector3(-0.65, 2.0, 0.0)
	_drone.global_position = _home
	_expected_position = _home
	_stock.enable_isolated_drone_claims = true
	_latched = true
	return true

func _identity() -> bool:
	var scope := _scope()
	return _latched and _live(scope) and scope.scene_file_path == SCOPE and scope.get_node_or_null("ExtensionOwner") == self and _live(_policy) and scope.get_node_or_null("ExtensionPolicy") == _policy and _live(_network) and scope.get_node_or_null("PowerNetwork") == _network and _live(_hub) and scope.get_node_or_null("MainHub") == _hub and _policy._root_valid(self) and _live(_stock) and _hub.get_node_or_null("InventoryComponent") == _stock and _live(_buffer) and scope.get_node_or_null("ExtensionStagedBuffer") == _buffer and _live(_drone) and scope.get_node_or_null("ExtensionLogisticsDrone") == _drone and _drone.global_position.is_finite() and _drone.global_position.is_equal_approx(_expected_position) and _home.is_equal_approx(_hub.global_position + Vector3(-0.65, 2.0, 0.0))

func job_configure_permitted(candidate: ConstructionJob) -> bool:
	return _busy and _action == &"configure_job" and candidate == job and _identity() and _policy.revalidate(self, _ticket, POLE, _placement)

func placement_bind_permitted(policy: Node, ticket: RefCounted, candidate: ConstructionSite) -> bool:
	return _busy and _action == &"bind_site" and policy == _policy and ticket == _ticket and candidate == site and _identity()

func job_authorize_permitted(candidate: ConstructionJob) -> bool:
	return _busy and _action == &"authorize_job" and candidate == job and _identity() and _policy.revalidate_owned_site(self, _ticket, site)

func begin(placement: Transform3D) -> bool:
	if _busy or phase != &"idle" or not _identity() or _stock.get_unreserved_amount(INGOT) < BILL or _buffer.get_total_amount() != 0:
		return false
	_busy = true
	var accepted: bool = _begin_impl(placement)
	_action = &""
	_busy = false
	return accepted

func _begin_impl(placement: Transform3D) -> bool:
	_ticket = _policy.admit(self, POLE, placement)
	if _ticket == null:
		return false
	_placement = placement
	_hover = placement.origin + Vector3.UP * 2.0
	_initial_stock = _stock.get_amount(INGOT)
	_stock_revision = _stock.get_mutation_revision()
	_buffer_revision = _buffer.get_mutation_revision()
	_stock_token = RefCounted.new()
	if not _stock.reserve_drone_stock(_stock_token, INGOT, BILL):
		phase = &"quarantine"
		return false
	job = GuardedPowerExtensionJobC5PB3B.new()
	_action = &"configure_job"
	if not job.configure_extension(self):
		phase = &"quarantine"
		return false
	site = ConstructionSite.new()
	if not site.setup(POLE, POLE.construction_seconds):
		phase = &"quarantine"
		return false
	site.job = job
	site.transform = _scope().global_transform.affine_inverse() * placement
	_scope().add_child(site)
	site.set_process(false)
	_site_id = site.get_instance_id()
	_action = &"bind_site"
	if not _policy.bind_owned_site(self, _ticket, site):
		phase = &"quarantine"
		return false
	_action = &"authorize_job"
	if not job.authorize_extension(self):
		phase = &"quarantine"
		return false
	phase = &"reserved"
	return true

func _custody_valid() -> bool:
	if not _identity() or not _live(site) or site.get_instance_id() != _site_id or site.job != job or job.state != ConstructionJob.State.QUEUED or job.get_progress() != 0.0 or job._requires_power or not job._requires_materials or not job._requires_workers or not _policy.revalidate_owned_site(self, _ticket, site):
		return false
	if _stock.get_mutation_revision() != _stock_revision or _buffer.get_mutation_revision() != _buffer_revision or _buffer.max_capacity != BILL or _stock.get_total_amount() != _stock.get_amount(INGOT):
		return false
	var reserved: bool = phase == &"reserved"
	var loaded: bool = phase in [&"outbound", &"at_site"]
	var staged: bool = phase in [&"returning", &"delivered_docked"]
	if not reserved and not loaded and not staged:
		return false
	return _stock.get_amount(INGOT) == (_initial_stock if reserved else _initial_stock - BILL) and _stock.get_reserved_amount(INGOT) == (BILL if reserved else 0) and _stock.has_drone_stock_claim(_stock_token, INGOT, BILL) == reserved and _drone.cargo_amount() == (BILL if loaded else 0) and _buffer.get_total_amount() == (BILL if staged else 0) and _buffer.get_amount(INGOT) == (BILL if staged else 0)

func _quarantine(reason: StringName) -> StringName:
	diagnostic = reason
	phase = &"quarantine"
	if _construction_latched and _live(_scheduler):
		_scheduler.revoke()
	if job != null:
		job.set_availability(false, false, false)
	return &"rejected"

func step(delta: float) -> StringName:
	if _busy or not is_finite(delta) or delta <= 0.0 or delta > 1.0 or phase not in [&"reserved", &"outbound", &"at_site", &"returning", &"delivered_docked", &"builder_outbound", &"builder_at_site", &"building"]:
		return &"rejected"
	_busy = true
	var result: StringName = _step_impl(delta)
	_action = &""
	_permit = false
	_work_delta = 0.0
	_busy = false
	return result

func _step_impl(delta: float) -> StringName:
	if _construction_latched and phase in [&"delivered_docked", &"builder_outbound", &"builder_at_site", &"building"]:
		return _construction_step(delta)
	if not _busy or not _custody_valid():
		return _quarantine(&"identity_or_custody_invalid")
	match phase:
		&"reserved":
			if not _drone.global_position.is_equal_approx(_home) or not _stock.consume_drone_stock_claim(_stock_token, INGOT, BILL):
				return _quarantine(&"pickup_invalid")
			_drone._cargo = BILL
			_stock_revision = _stock.get_mutation_revision()
			phase = &"outbound"
			return &"picked_up"
		&"outbound":
			_expected_position = _drone.global_position.move_toward(_hover, SPEED * delta)
			_drone.global_position = _expected_position
			if _expected_position == _hover:
				phase = &"at_site"
			return &"flight"
		&"at_site":
			if _drone.global_position != _hover or _buffer.get_available_space() < BILL:
				return _quarantine(&"unload_invalid")
			if _buffer.add_item(INGOT, BILL) != BILL:
				return _quarantine(&"partial_unload")
			_drone._cargo = 0
			_buffer_revision = _buffer.get_mutation_revision()
			phase = &"returning"
			return &"delivered"
		&"returning":
			_expected_position = _drone.global_position.move_toward(_home, SPEED * delta)
			_drone.global_position = _expected_position
			if _expected_position == _home:
				phase = &"delivered_docked"
			return &"return"
		&"delivered_docked":
			return &"await_builder"
	return &"rejected"

# Before pickup the reservation can be safely released with no physical
# refund. Loaded/staged terminal recovery is a later checkpoint.
func cancel_before_pickup() -> bool:
	if _busy or phase != &"reserved" or not _custody_valid():
		return false
	_busy = true
	var released: bool = _stock.release_drone_stock(_stock_token)
	var cancelled: bool = released and job.cancel()
	phase = &"cancelled" if cancelled else &"quarantine"
	_busy = false
	return cancelled

func construction_latched() -> bool:
	return _construction_latched

func _builder_identity() -> bool:
	if not _construction_latched or not _identity():
		return false
	var scope := _scope()
	return _live(_builder) and _builder != _drone and scope.get_node_or_null("ExtensionBuilderDrone") == _builder and _builder.cargo_amount() == 0 and _builder.global_position.is_finite() and _builder.global_position.is_equal_approx(_builder_expected) and _builder_home.is_equal_approx(_hub.global_position + Vector3(0.65, 2.0, 0.0)) and _live(_escrow) and scope.get_node_or_null("ExtensionEscrow") == _escrow and _live(_scheduler) and scope.get_node_or_null("ExtensionSlotScheduler") == _scheduler and _drone.global_position == _home and _drone.cargo_amount() == 0

func _sealed_identity() -> bool:
	if not _builder_identity() or not _live(site) or site.get_instance_id() != _site_id or site.job != job or job.state not in [ConstructionJob.State.QUEUED, ConstructionJob.State.CONSTRUCTING] or not _policy.revalidate_owned_site(self, _ticket, site):
		return false
	return not job._requires_power and job._requires_materials and job._requires_workers and _stock.get_amount(INGOT) == _initial_stock - BILL and _stock.get_total_amount() == _initial_stock - BILL and _stock.get_mutation_revision() == _stock_revision and _stock.get_reserved_amount(INGOT) == 0 and not _stock.has_drone_stock_claim(_stock_token, INGOT, BILL) and _buffer.get_total_amount() == 0 and _buffer.max_capacity == BILL and _buffer.get_mutation_revision() == _buffer_revision and _escrow.matches(self, _receipt, site, job, _buffer)

func take_escrow_seal(service: Node, candidate: ConstructionSite, buffer: InventoryComponent) -> bool:
	if not _busy or _action != &"seal" or not _permit or phase != &"delivered_docked" or service != _escrow or candidate != site or buffer != _buffer or not _builder_identity() or not _custody_valid() or _builder.global_position != _builder_home:
		return false
	_permit = false
	return true

func slot_admission_permitted(service: Node, candidate: ConstructionJob, builder: Node3D) -> bool:
	return _busy and _action == &"grant" and _permit and phase == &"builder_at_site" and service == _scheduler and candidate == job and builder == _builder and _sealed_identity() and _builder.global_position == _hover and job.state == ConstructionJob.State.QUEUED

func take_extension_slot(candidate: ConstructionJob, service: Node) -> bool:
	if not slot_admission_permitted(service, candidate, _builder) or not _scheduler._grant_in_progress or not _scheduler.matches(self, job, _builder):
		return false
	_permit = false
	return true

func take_extension_work(candidate: ConstructionJob, delta: float) -> bool:
	if not _busy or _action != &"work" or not _permit or delta != _work_delta or candidate != job or phase != &"building" or not _sealed_identity() or _builder.global_position != _hover or job.state != ConstructionJob.State.CONSTRUCTING or _scheduler.active_count() != 1 or not _scheduler.matches(self, job, _builder):
		return false
	_permit = false
	return true

# Completion proof is independent of the original site being queued for
# deletion. The exact real activated pole must exist before consumption.
func _completion_proof(built: Node3D) -> bool:
	if not _builder_identity() or not is_instance_valid(site) or site.get_instance_id() != _site_id or site.job != job or job.state != ConstructionJob.State.COMPLETE or job.get_progress() != 1.0 or not site.is_completed() or site._completed_building != built or not _live(built) or not built is PrototypePowerStructure or built.get_parent() != _scope() or built.scene_file_path != POLE.building_scene.resource_path or not built.global_transform.is_equal_approx(_placement):
		return false
	var pole := built as PrototypePowerStructure
	return pole.rated_generation == 0 and _live(pole.get_power_node()) and _live(pole.get_health()) and pole.get_health().is_intact() and not _network._registered(pole.get_power_node()) and _policy._anchor_valid(self, _ticket, POLE, _placement) and _stock.get_amount(INGOT) == _initial_stock - BILL and _stock.get_mutation_revision() == _stock_revision and _buffer.get_total_amount() == 0 and _buffer.get_mutation_revision() == _buffer_revision and _builder.global_position == _hover

func take_escrow_commit(service: Node, receipt: RefCounted, built: Node3D) -> bool:
	if not _busy or _action != &"commit" or not _permit or phase != &"building" or service != _escrow or receipt != _receipt or not _completion_proof(built) or not _escrow.matches(self, _receipt, site, job, _buffer):
		return false
	_permit = false
	return true

func _construction_step(delta: float) -> StringName:
	if not _busy:
		return &"rejected"
	if phase == &"delivered_docked":
		if not _builder_identity() or not _custody_valid() or _builder.global_position != _builder_home or _scheduler._job != null:
			return _quarantine(&"handoff_invalid")
		_action = &"seal"
		_permit = true
		_receipt = _escrow.seal(self, site, _buffer)
		_permit = false
		if _receipt == null:
			return _quarantine(&"escrow_seal_failed")
		_buffer_revision = _buffer.get_mutation_revision()
		phase = &"builder_outbound"
		return &"builder_handoff"
	if not _sealed_identity():
		return _quarantine(&"builder_identity_or_custody_invalid")
	match phase:
		&"builder_outbound":
			if job.state != ConstructionJob.State.QUEUED or _scheduler.active_count() != 0:
				return _quarantine(&"premature_slot")
			_builder_expected = _builder.global_position.move_toward(_hover, SPEED * delta)
			_builder.global_position = _builder_expected
			if _builder_expected == _hover:
				phase = &"builder_at_site"
			return &"builder_flight"
		&"builder_at_site":
			_action = &"grant"
			_permit = true
			var granted: bool = _scheduler.grant(self, job, _builder)
			_permit = false
			if not granted or not _sealed_identity() or _scheduler.active_count() != 1:
				return _quarantine(&"slot_grant_failed")
			phase = &"building"
			return &"worker_admitted"
		&"building":
			_action = &"work"
			_permit = true
			_work_delta = delta
			if not job.advance_extension(self, delta):
				return _quarantine(&"work_invalid")
			_permit = false
			if job.state == ConstructionJob.State.COMPLETE:
				var built: Node3D = site._completed_building if is_instance_valid(site) else null
				_action = &"commit"
				_permit = true
				if not _escrow.commit(self, _receipt, built):
					return _quarantine(&"completion_commit_invalid")
				_permit = false
				completed_pole = built as PrototypePowerStructure
				_scheduler.revoke()
				phase = &"built_pending_link"
				return &"built"
			if job.state != ConstructionJob.State.CONSTRUCTING or not _sealed_identity() or _scheduler.active_count() != 1:
				return _quarantine(&"work_interrupted")
			return &"work"
	return &"rejected"

# Controlled cancellation wins before the next work tick. The exact sealed
# bill is retained until B3-C implements physical terminal recovery.
func cancel_builder() -> bool:
	if _busy or phase not in [&"builder_outbound", &"builder_at_site", &"building"] or not _sealed_identity():
		return false
	_busy = true
	_scheduler.revoke()
	var cancelled: bool = job.cancel()
	phase = &"cancelled_pending_recovery" if cancelled else &"quarantine"
	_busy = false
	return cancelled
