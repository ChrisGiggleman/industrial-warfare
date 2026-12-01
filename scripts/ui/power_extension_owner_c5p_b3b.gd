extends Node
class_name PowerExtensionOwnerC5PB3B

const SCOPE := "res://scenes/core/isolated_power_extension_c5p_b3.tscn"
const POLE := preload("res://data/buildings/prototype_power_pole.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const SPEED: float = 2.0
const BILL: int = 2

@export var enable_extension_logistics: bool = false
@export var enable_extension_construction: bool = false
@export var enable_extension_completion: bool = false
@export var enable_extension_recovery: bool = false
@export var enable_extension_sequential: bool = false
var _sequential_latched: bool = false
var _mission_history: Array[Dictionary] = []
var _reset_stage: StringName = &""
var _reset_phase: StringName = &""
var _recovery_latched: bool = false
var _cancel_site: WeakRef
var _cancel_job: ConstructionJob
var _cancel_kind: StringName = &""
var _cancel_progress: float = 0.0
var _cancel_hover: Vector3
var _cancel_collected: bool = false
var _cancel_deposited: bool = false
var _completion_latched: bool = false
var _completion_site: WeakRef
var _completed_node: WeakRef
var _completed_health: WeakRef
var _completed_body: WeakRef
var _completed_collision: WeakRef
var _completed_pole_ref: WeakRef
var _completed_node_transform: Transform3D
var _completed_node_range: float
var _completed_node_coverage: float
var _completion_registered: bool = false
var _completion_linked: bool = false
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
	if enable_extension_completion and not enable_extension_construction:
		return false
	if enable_extension_recovery and not enable_extension_completion:
		return false
	if enable_extension_sequential and not enable_extension_recovery:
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
		_completion_latched = enable_extension_completion
		_recovery_latched = enable_extension_recovery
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
	if enable_extension_sequential:
		_busy = true
		_action = &"sequential_configure"
		var latched: bool = _policy.latch_sequential(self)
		_action = &""
		_busy = false
		if not latched:
			phase = &"quarantine"
			return false
		_sequential_latched = true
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
	_action = &"admit"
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
	if cancelled and _sequential_latched:
		_cancel_site = weakref(site)
		_cancel_job = job
		_cancel_progress = job.get_progress()
		_cancel_kind = &"reserved"
		_cancel_hover = _hover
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
				if _completion_latched and not _pin_completion():
					return _quarantine(&"completion_pin_invalid")
				return &"built"
			if job.state != ConstructionJob.State.CONSTRUCTING or not _sealed_identity() or _scheduler.active_count() != 1:
				return _quarantine(&"work_interrupted")
			return &"work"
	return &"rejected"

# Controlled cancellation wins before the next work tick. The exact sealed
# bill is retained until B3-C implements physical terminal recovery.
func cancel_builder() -> bool:
	if _recovery_latched:
		if phase not in [&"builder_outbound", &"builder_at_site", &"building"]:
			return false
		return cancel_extension()
	if _busy or phase not in [&"builder_outbound", &"builder_at_site", &"building"] or not _sealed_identity():
		return false
	_busy = true
	_scheduler.revoke()
	var cancelled: bool = job.cancel()
	phase = &"cancelled_pending_recovery" if cancelled else &"quarantine"
	_busy = false
	return cancelled

func completion_latched() -> bool:
	return _completion_latched

func _pin_completion() -> bool:
	if not _busy or not _completion_latched or phase != &"built_pending_link" or _completed_pole_ref != null or not _completion_proof(completed_pole) or _escrow.committed_amount() != BILL or _escrow.held_amount() != 0:
		return false
	var node: ConstructionPowerNetworkNode = completed_pole.get_power_node()
	var health: BuildingHealthComponent = completed_pole.get_health()
	var body := completed_pole.get_node_or_null("BuildingBody") as StaticBody3D
	if not _live(body):
		return false
	var collision := body.get_node_or_null("CollisionShape3D") as CollisionShape3D
	if not _live(collision) or not collision.shape is BoxShape3D:
		return false
	_completion_site = weakref(site)
	_completed_pole_ref = weakref(completed_pole)
	_completed_node = weakref(node)
	_completed_health = weakref(health)
	_completed_body = weakref(body)
	_completed_collision = weakref(collision)
	_completed_node_transform = node.global_transform
	_completed_node_range = node.link_range
	_completed_node_coverage = node.coverage_radius
	return true

# Exact completed structure provenance remains valid after the blueprint is
# freed. No user-supplied replacement body, node, health or transform.
func _completed_physical_identity() -> bool:
	if not _completion_latched or _completed_pole_ref == null or not _builder_identity() or not _live(completed_pole) or _completed_pole_ref.get_ref() != completed_pole or completed_pole.get_parent() != _scope() or completed_pole.scene_file_path != POLE.building_scene.resource_path or completed_pole.global_transform != _placement or completed_pole.rated_generation != 0:
		return false
	var node := _completed_node.get_ref() as ConstructionPowerNetworkNode
	var health := _completed_health.get_ref() as BuildingHealthComponent
	var body := _completed_body.get_ref() as StaticBody3D
	var collision := _completed_collision.get_ref() as CollisionShape3D
	if not _live(node) or node != completed_pole.get_power_node() or node.get_parent() != completed_pole or node.is_source or node.source_online or node.global_transform != _completed_node_transform or node.link_range != _completed_node_range or node.coverage_radius != _completed_node_coverage or not is_finite(node.link_range) or node.link_range <= 0.0 or not is_finite(node.coverage_radius) or node.coverage_radius <= 0.0:
		return false
	if not _live(health) or health != completed_pole.get_health() or health.get_parent() != completed_pole or not health.is_intact():
		return false
	if not _live(body) or body != completed_pole.get_node_or_null("BuildingBody") or body.get_parent() != completed_pole or body.transform != Transform3D.IDENTITY or body.collision_layer != 6 or not _live(collision) or collision != body.get_node_or_null("CollisionShape3D") or collision.get_parent() != body or collision.disabled or not collision.shape is BoxShape3D:
		return false
	var box := collision.shape as BoxShape3D
	return box.size.is_equal_approx(Vector3(0.6, 1.8, 0.6)) and collision.position.is_equal_approx(Vector3(0, 0.9, 0)) and collision.basis == Basis.IDENTITY

func completion_geometry_permitted(policy: Node, ticket: RefCounted, pole: PrototypePowerStructure, body: StaticBody3D) -> bool:
	return _busy and _action == &"completion" and policy == _policy and ticket == _ticket and pole == completed_pole and _completed_physical_identity() and body == _completed_body.get_ref()

func _completion_custody() -> bool:
	return _completed_physical_identity() and job != null and job.state == ConstructionJob.State.COMPLETE and job.get_progress() == 1.0 and _escrow._job == job and _escrow._receipt == _receipt and _escrow._owner.get_ref() == self and _escrow.held_amount() == 0 and _escrow.committed_amount() == BILL and _scheduler._job == job and not _scheduler._active and _scheduler.active_count() == 0 and _stock.get_amount(INGOT) == _initial_stock - BILL and _stock.get_total_amount() == _initial_stock - BILL and _stock.get_reserved_amount(INGOT) == 0 and _stock.get_mutation_revision() == _stock_revision and _buffer.get_total_amount() == 0 and _buffer.get_mutation_revision() == _buffer_revision

func _completion_topology() -> bool:
	var node := _completed_node.get_ref() as ConstructionPowerNetworkNode
	var anchor := _policy._pin["node"].get_ref() as ConstructionPowerNetworkNode
	if not _live(node) or not _live(anchor) or not _policy._anchor_valid(self, _ticket, POLE, _placement):
		return false
	if _policy._distance(node.global_position, anchor.global_position) > minf(node.link_range, anchor.link_range) + _policy.LINK_EPSILON:
		return false
	var registrations: int = 0
	for entry: WeakRef in _network._nodes:
		if entry.get_ref() == node:
			registrations += 1
	if registrations != (1 if _completion_registered else 0):
		return false
	var incident: int = 0
	for edge: Dictionary in _network._edges:
		var left := edge["a"].get_ref() as ConstructionPowerNetworkNode
		var right := edge["b"].get_ref() as ConstructionPowerNetworkNode
		if left != node and right != node:
			continue
		if not ((left == node and right == anchor) or (right == node and left == anchor)):
			return false
		incident += 1
	return incident == (1 if _completion_linked else 0)

# B3-C1 is an explicit, bounded terminal lane, not an extension of the work
# timer. A disabled endpoint defers only its electrical edge; the original
# physical hub still authorizes empty return. No automatic retry or fake link.
func step_completion(delta: float) -> StringName:
	if _busy or not _completion_latched or not is_finite(delta) or delta <= 0.0 or delta > 1.0 or phase not in [&"built_pending_link", &"completion_returning", &"built_wait_link"]:
		return &"rejected"
	_busy = true
	_action = &"completion"
	var result: StringName = _step_completion_impl(delta)
	_action = &""
	_busy = false
	return result

func _step_completion_impl(delta: float) -> StringName:
	if not _busy or _action != &"completion" or not _completion_custody() or not _completion_topology():
		return _quarantine(&"terminal_completion_identity_invalid")
	if _completion_site.get_ref() != null:
		var old_site := _completion_site.get_ref() as ConstructionSite
		if not is_instance_valid(old_site) or not old_site.is_queued_for_deletion() or old_site.job != job or old_site._completed_building != completed_pole:
			return _quarantine(&"terminal_site_invalid")
		return &"site_exit_wait"
	var body := _completed_body.get_ref() as StaticBody3D
	if not _policy.revalidate_completed_pole(self, _ticket, completed_pole, body):
		return _quarantine(&"terminal_placement_invalid")
	var node := _completed_node.get_ref() as ConstructionPowerNetworkNode
	var anchor := _policy._pin["node"].get_ref() as ConstructionPowerNetworkNode
	if not _completion_registered:
		if not _network.register_node(node):
			return _quarantine(&"registration_failed")
		_completion_registered = true
	if not _completion_linked and anchor.operational and node.operational:
		if not _network.link_nodes(anchor, node):
			return _quarantine(&"link_failed")
		_completion_linked = true
	if not _completion_topology():
		return _quarantine(&"terminal_topology_invalid")
	if _builder.global_position != _builder_home:
		_builder_expected = _builder.global_position.move_toward(_builder_home, SPEED * delta)
		_builder.global_position = _builder_expected
	if _builder.global_position != _builder_home:
		phase = &"completion_returning"
		return &"builder_return"
	if not _completion_linked:
		phase = &"built_wait_link"
		return &"link_wait"
	if _sequential_latched and not _policy.archive_completed_relay(self, _ticket, completed_pole):
		return _quarantine(&"relay_archive_invalid")
	phase = &"completed_docked"
	return &"completed_docked"

func recovery_latched() -> bool:
	return _recovery_latched

# An explicit controller cancellation is the only terminal ticket issuer.
# Before pickup use the original stock-claim release; after pickup never
# credit stock until the original cargo physically reaches its original berth.
func cancel_extension() -> bool:
	if _busy or not _recovery_latched or _cancel_site != null:
		return false
	if phase == &"reserved":
		return cancel_before_pickup()
	var sealed: bool = phase in [&"builder_outbound", &"builder_at_site", &"building"]
	var loaded: bool = phase in [&"outbound", &"at_site"]
	var staged: bool = phase in [&"returning", &"delivered_docked"]
	if not sealed and not loaded and not staged:
		return false
	if sealed:
		if not _sealed_identity():
			return false
	else:
		if not _custody_valid() or not _recovery_worker_identity() or _builder.global_position != _builder_home or _escrow.held_amount() != 0 or _escrow.committed_amount() != 0 or _escrow._receipt != null or _scheduler._job != null:
			return false
	_busy = true
	_action = &"cancel"
	_cancel_site = weakref(site)
	_cancel_job = job
	_cancel_progress = job.get_progress()
	_cancel_hover = _hover
	_cancel_kind = &"sealed" if sealed else (&"loaded" if loaded else &"staged")
	_scheduler.revoke()
	var cancelled: bool = job.cancel()
	if not cancelled or job.state != ConstructionJob.State.CANCELLED or job.get_progress() != _cancel_progress or not site.is_queued_for_deletion():
		_quarantine(&"cancel_transaction_invalid")
		cancelled = false
	else:
		phase = &"cancel_wait_site"
	_action = &""
	_busy = false
	return cancelled

# Physical return does not require the old construction anchor or electrical
# service, but does require the original intact, registered physical hub,
# original scope, both exact drones, stock, buffer and terminal services.
func _recovery_worker_identity() -> bool:
	if not _recovery_latched or not _identity():
		return false
	var scope := _scope()
	return _live(_builder) and _builder != _drone and scope.get_node_or_null("ExtensionBuilderDrone") == _builder and _builder.cargo_amount() == 0 and _builder.global_position.is_finite() and _builder.global_position.is_equal_approx(_builder_expected) and _builder_home.is_equal_approx(_hub.global_position + Vector3(0.65, 2.0, 0.0)) and _live(_escrow) and scope.get_node_or_null("ExtensionEscrow") == _escrow and _live(_scheduler) and scope.get_node_or_null("ExtensionSlotScheduler") == _scheduler

func _recovery_custody() -> bool:
	if not _recovery_worker_identity() or _cancel_site == null or _cancel_job == null or job != _cancel_job or job.state != ConstructionJob.State.CANCELLED or job.get_progress() != _cancel_progress or _cancel_hover != _hover or not _cancel_hover.is_finite() or is_instance_valid(completed_pole) or _escrow.committed_amount() != 0 or _scheduler._active or _scheduler.active_count() != 0 or (_scheduler._job != null and _scheduler._job != job) or _stock.has_drone_stock_claim(_stock_token, INGOT, BILL) or _buffer.max_capacity != BILL or _buffer.get_mutation_revision() != _buffer_revision or _cancel_deposited:
		return false
	# Stock may legitimately fill or empty while a refund is pending. Identity
	# and the exact original cargo are pinned; destination capacity is live.
	if _cancel_kind == &"loaded" or _cancel_collected:
		return _drone.cargo_amount() == BILL and _buffer.get_total_amount() == 0 and _escrow.held_amount() == 0 and (_escrow.recovered_amount() == BILL if _cancel_kind == &"sealed" else _escrow.recovered_amount() == 0)
	if _cancel_kind == &"staged":
		return _drone.cargo_amount() == 0 and _buffer.get_total_amount() == BILL and _buffer.get_amount(INGOT) == BILL and _escrow.held_amount() == 0 and _escrow.recovered_amount() == 0
	if _cancel_kind == &"sealed":
		return _drone.cargo_amount() == 0 and _buffer.get_total_amount() == 0 and _escrow.matches_cancelled(self, _receipt, job, _buffer)
	return false

func take_cancelled_escrow(service: Node, receipt: RefCounted, candidate: ConstructionJob, buffer: InventoryComponent) -> bool:
	if not _busy or _action != &"collect_cancelled" or not _permit or phase != &"recovery_collect" or _cancel_kind != &"sealed" or _cancel_collected or service != _escrow or receipt != _receipt or candidate != job or buffer != _buffer or _cancel_site.get_ref() != null or not _recovery_custody() or _builder.global_position != _builder_home or _drone.global_position != _cancel_hover:
		return false
	_permit = false
	return true

func step_recovery(delta: float) -> StringName:
	if _busy or not _recovery_latched or not is_finite(delta) or delta <= 0.0 or delta > 1.0 or phase not in [&"cancel_wait_site", &"cancel_builder_return", &"cancel_logistics_return", &"recovery_outbound", &"recovery_collect", &"recovery_loaded_return", &"recovery_deposit"]:
		return &"rejected"
	_busy = true
	_action = &"recovery"
	var result: StringName = _step_recovery_impl(delta)
	_action = &""
	_permit = false
	_busy = false
	return result

func _step_recovery_impl(delta: float) -> StringName:
	if not _busy or _action != &"recovery" or not _recovery_custody():
		return _quarantine(&"cancel_recovery_identity_invalid")
	if _cancel_site.get_ref() != null:
		var original := _cancel_site.get_ref() as ConstructionSite
		if phase != &"cancel_wait_site" or not is_instance_valid(original) or not original.is_queued_for_deletion() or original.get_instance_id() != _site_id or original.job != job or original.is_completed():
			return _quarantine(&"cancel_site_invalid")
		return &"site_exit_wait"
	match phase:
		&"cancel_wait_site":
			if _builder.global_position != _builder_home:
				phase = &"cancel_builder_return"
			elif _cancel_kind == &"loaded":
				phase = &"recovery_loaded_return"
			elif _drone.global_position != _home:
				phase = &"cancel_logistics_return"
			else:
				phase = &"recovery_outbound"
			return &"recovery_started"
		&"cancel_builder_return":
			_builder_expected = _builder.global_position.move_toward(_builder_home, SPEED * delta)
			_builder.global_position = _builder_expected
			if _builder_expected == _builder_home:
				phase = &"recovery_outbound" if _drone.global_position == _home else &"cancel_logistics_return"
			return &"builder_return"
		&"cancel_logistics_return":
			_expected_position = _drone.global_position.move_toward(_home, SPEED * delta)
			_drone.global_position = _expected_position
			if _expected_position == _home:
				phase = &"recovery_outbound"
			return &"empty_return"
		&"recovery_outbound":
			if _builder.global_position != _builder_home or _drone.cargo_amount() != 0:
				return _quarantine(&"recovery_dispatch_invalid")
			_expected_position = _drone.global_position.move_toward(_cancel_hover, SPEED * delta)
			_drone.global_position = _expected_position
			if _expected_position == _cancel_hover:
				phase = &"recovery_collect"
			return &"recovery_flight"
		&"recovery_collect":
			if _drone.global_position != _cancel_hover or _builder.global_position != _builder_home or _cancel_collected or _drone.cargo_amount() != 0:
				return _quarantine(&"recovery_collect_invalid")
			if _cancel_kind == &"staged":
				if not _buffer.remove_item(INGOT, BILL):
					return _quarantine(&"staged_collect_failed")
				_buffer_revision = _buffer.get_mutation_revision()
			elif _cancel_kind == &"sealed":
				_action = &"collect_cancelled"
				_permit = true
				if not _escrow.collect_cancelled(self, _receipt, job, _buffer):
					return _quarantine(&"escrow_collect_failed")
				_permit = false
			else:
				return _quarantine(&"unexpected_recovery_kind")
			_drone._cargo = BILL
			_cancel_collected = true
			phase = &"recovery_loaded_return"
			return &"collected"
		&"recovery_loaded_return":
			if _builder.global_position != _builder_home or _drone.cargo_amount() != BILL:
				return _quarantine(&"loaded_return_invalid")
			_expected_position = _drone.global_position.move_toward(_home, SPEED * delta)
			_drone.global_position = _expected_position
			if _expected_position == _home:
				phase = &"recovery_deposit"
			return &"loaded_return"
		&"recovery_deposit":
			if _drone.global_position != _home or _builder.global_position != _builder_home or _drone.cargo_amount() != BILL or _cancel_deposited:
				return _quarantine(&"refund_berth_invalid")
			var space: int = _stock.get_available_space()
			if space >= 0 and space < BILL:
				return &"capacity_wait"
			var before: int = _stock.get_amount(INGOT)
			var accepted: int = _stock.add_item(INGOT, BILL)
			if accepted != BILL:
				# Preserve custody on unexpected partial acceptance, rolling
				# back only the amount just added. No asynchronous callbacks.
				if accepted > 0:
					if not _stock.remove_item(INGOT, accepted):
						_drone._cargo -= accepted
				return _quarantine(&"refund_partial")
			if _stock.get_amount(INGOT) != before + BILL:
				_drone._cargo = 0
				return _quarantine(&"refund_balance_invalid")
			_drone._cargo = 0
			_stock_revision = _stock.get_mutation_revision()
			_cancel_deposited = true
			phase = &"cancelled_docked"
			return &"recovered"
	return &"rejected"

func sequential_latched() -> bool:
	return _sequential_latched

func sequential_policy_latch_permitted(policy: Node) -> bool:
	return _busy and _action == &"sequential_configure" and enable_extension_sequential and _recovery_latched and _completion_latched and _construction_latched and not _sequential_latched and policy == _policy and phase == &"idle" and _identity()

func sequential_admission_permitted(policy: Node, definition: BuildingDefinition, placement: Transform3D) -> bool:
	return _sequential_latched and _busy and _action == &"admit" and phase == &"idle" and policy == _policy and definition == POLE and placement.is_finite() and _identity() and _ticket == null and job == null and _builder_identity() and _builder.global_position == _builder_home and _drone.global_position == _home and _buffer.get_total_amount() == 0 and _escrow._receipt == null and _scheduler._job == null

func sequential_archive_permitted(policy: Node, ticket: RefCounted, pole: PrototypePowerStructure) -> bool:
	return _sequential_latched and _busy and _action == &"completion" and phase in [&"built_pending_link", &"completion_returning", &"built_wait_link"] and policy == _policy and ticket == _ticket and pole == completed_pole and _completion_registered and _completion_linked and _completion_site != null and _completion_site.get_ref() == null and _builder.global_position == _builder_home and _completion_custody() and _completion_topology()

func completed_mission_count() -> int:
	return _mission_history.size() + (1 if phase in [&"completed_docked", &"cancelled_docked", &"cancelled"] else 0)

func historical_consumed_amount() -> int:
	var consumed: int = 0
	for record: Dictionary in _mission_history:
		consumed += int(record["consumed"])
	return consumed

# No reset until every physical/financial terminal obligation is settled.
# This proof is checked before any service is retired. The three services
# then consume exact staged reset permissions synchronously, without signals.
func _reset_ready(ticket: RefCounted, old_job: ConstructionJob) -> bool:
	if not _sequential_latched or ticket == null or ticket != _ticket or old_job == null or old_job != job or phase not in [&"completed_docked", &"cancelled_docked", &"cancelled"] or not _builder_identity() or _builder.global_position != _builder_home or _drone.global_position != _home or _buffer.get_total_amount() != 0 or _buffer.max_capacity != BILL or _escrow.held_amount() != 0 or _scheduler._active or _scheduler._grant_in_progress or _scheduler.active_count() != 0 or (_scheduler._job != null and (_scheduler._job != job or _scheduler._owner == null or _scheduler._owner.get_ref() != self)) or _stock.get_reserved_amount(INGOT) != 0 or _stock.has_drone_stock_claim(_stock_token, INGOT, BILL) or _policy._ticket != ticket or _policy._owned_job != job or _policy._owned_site == null or _policy._owned_site.get_ref() != null:
		return false
	if _escrow._receipt != null and (_escrow._owner.get_ref() != self or _escrow._job != job or _escrow._receipt != _receipt or not (_escrow._committed or _escrow._recovered)):
		return false
	if phase == &"completed_docked":
		return _completion_registered and _completion_linked and _completion_site != null and _completion_site.get_ref() == null and _completion_custody() and _completion_topology() and _policy._relay_provenance_valid(completed_pole, completed_pole.get_power_node())
	if _cancel_site == null or _cancel_site.get_ref() != null or _cancel_job != job or job.state != ConstructionJob.State.CANCELLED or job.get_progress() != _cancel_progress or is_instance_valid(completed_pole) or _escrow.committed_amount() != 0:
		return false
	if phase == &"cancelled":
		return _cancel_kind == &"reserved" and not _cancel_deposited and _escrow._receipt == null
	return _cancel_deposited and _cancel_kind in [&"loaded", &"staged", &"sealed"] and (_escrow.recovered_amount() == BILL if _cancel_kind == &"sealed" else _escrow._receipt == null)

func sequential_reset_permitted(service: Node, ticket: RefCounted, old_job: ConstructionJob) -> bool:
	if not _busy or _action != &"mission_reset" or not _permit or not _sequential_latched or phase != _reset_phase or ticket != _ticket or old_job != job or not _builder_identity():
		return false
	var expected: Node = null
	match _reset_stage:
		&"policy":
			expected = _policy
		&"escrow":
			expected = _escrow
		&"scheduler":
			expected = _scheduler
	if service != expected:
		return false
	_permit = false
	return true

func reset_for_next_mission(ticket: RefCounted, old_job: ConstructionJob) -> bool:
	if _busy or not _reset_ready(ticket, old_job):
		return false
	_busy = true
	_action = &"mission_reset"
	_reset_phase = phase
	var record: Dictionary = {"job": job, "ticket": _ticket, "receipt": _receipt, "outcome": phase, "consumed": _escrow.committed_amount(), "placement": _placement}
	_reset_stage = &"policy"
	_permit = true
	var retired: bool = _policy.reset_mission(self, ticket, old_job)
	if retired:
		_reset_stage = &"escrow"
		_permit = true
		retired = _escrow.reset_mission(self, ticket, old_job)
	if retired:
		_reset_stage = &"scheduler"
		_permit = true
		retired = _scheduler.reset_mission(self, ticket, old_job)
	_permit = false
	_reset_stage = &""
	_reset_phase = &""
	if retired:
		_mission_history.append(record)
		_clear_mission()
	else:
		_quarantine(&"mission_reset_failed")
	_action = &""
	_busy = false
	return retired

func _clear_mission() -> void:
	# Only the exact reset transaction can clear mission identities. Keep
	# all physical services, berth pins, latches and completed-relay proofs.
	if not _busy or _action != &"mission_reset":
		return
	site = null
	job = null
	_ticket = null
	_stock_token = null
	_receipt = null
	_site_id = 0
	_placement = Transform3D.IDENTITY
	_hover = Vector3.ZERO
	_initial_stock = 0
	_stock_revision = _stock.get_mutation_revision()
	_buffer_revision = _buffer.get_mutation_revision()
	_cancel_site = null
	_cancel_job = null
	_cancel_kind = &""
	_cancel_progress = 0.0
	_cancel_hover = Vector3.ZERO
	_cancel_collected = false
	_cancel_deposited = false
	_completion_site = null
	_completed_node = null
	_completed_health = null
	_completed_body = null
	_completed_collision = null
	_completed_pole_ref = null
	_completed_node_transform = Transform3D.IDENTITY
	_completed_node_range = 0.0
	_completed_node_coverage = 0.0
	_completion_registered = false
	_completion_linked = false
	completed_pole = null
	_work_delta = 0.0
	diagnostic = &""
	phase = &"idle"
