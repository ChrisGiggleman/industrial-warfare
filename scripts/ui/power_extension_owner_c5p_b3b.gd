extends Node
class_name PowerExtensionOwnerC5PB3B

const SCOPE := "res://scenes/core/isolated_power_extension_c5p_b3.tscn"
const POLE := preload("res://data/buildings/prototype_power_pole.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const SPEED: float = 2.0
const BILL: int = 2

@export var enable_extension_logistics: bool = false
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
	if job != null:
		job.set_availability(false, false, false)
	return &"rejected"

func step(delta: float) -> StringName:
	if _busy or not is_finite(delta) or delta <= 0.0 or delta > 1.0 or phase not in [&"reserved", &"outbound", &"at_site", &"returning", &"delivered_docked"]:
		return &"rejected"
	_busy = true
	var result: StringName = _step_impl(delta)
	_busy = false
	return result

func _step_impl(delta: float) -> StringName:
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
