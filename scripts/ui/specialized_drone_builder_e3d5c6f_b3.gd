extends Node
class_name SpecializedDroneBuilderE3d5c6fB3

## Stage B3: exact-scoped second physical drone, ONE inherited simulation tick.
## The original coordinator/scheduler controls all worker readiness; original
## job advances once per explicit step. No free cargo/charge/power.
@export var enable_b3_builder: bool = false
const EXACT_SCOPE := "res://scenes/core/playable_specialized_drones_e3d5c6f.tscn"
const TICK_OWNER := &"e3d5c6f_single_tick_owner"
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const INGOT := preload("res://data/items/test_ingot.tres")

var site: ConstructionSite
var original_job: ConstructionJob
var power_pole: PrototypePowerStructure
var source: InventoryComponent
var receipt_id: int = 0
var escrow_id: int = 0
var completed_building: Node3D
var phase: StringName = &"disabled"
var tick_count: int = 0
var progress_ticks: int = 0

func _ready() -> void:
	set_process(false)
	set_physics_process(false)

func _live(node: Variant) -> bool:
	return is_instance_valid(node) and node is Node and node.is_inside_tree() and not node.is_queued_for_deletion()

func _scope() -> Node3D:
	return get_parent() as Node3D

func _refs() -> Dictionary:
	var scope := _scope()
	if not _live(scope) or scope.scene_file_path != EXACT_SCOPE:
		return {}
	return {
		"b1": scope.get_node_or_null("SingleTickController") as PlayableSpecializedDronesE3d5c6f,
		"b2": scope.get_node_or_null("B2LogisticsController") as SpecializedDroneLogisticsE3d5c6fB2,
		"contracts": scope.get_node_or_null("RoleContracts") as SpecializedDroneRoleContractsE3d5c6f,
		"builder": scope.get_node_or_null("ConstructionDrone") as PrototypeConstructionWorkerDrone,
		"logistics": scope.get_node_or_null("LogisticsDrone") as PrototypeConstructionWorkerDrone,
		"queue": scope.get_node_or_null("PriorityQueue") as BlueprintConstructionPriorityQueue,
		"registry": scope.get_node_or_null("StagingRegistry") as BlueprintConstructionSiteStagingRegistry,
		"escrow": scope.get_node_or_null("MaterialEscrow") as BlueprintConstructionMaterialEscrow,
		"scheduler": scope.get_node_or_null("WorkerScheduler") as BlueprintConstructionSlotScheduler,
		"coordinator": scope.get_node_or_null("ReadinessCoordinator") as BlueprintConstructionReadinessCoordinator,
		"power": scope.get_node_or_null("PowerAllocator") as PrototypeConstructionPowerAllocator,
		"network": scope.get_node_or_null("PowerNetwork") as ConstructionPowerCoverageNetwork
	}

func _core() -> bool:
	var scope := _scope()
	if not enable_b3_builder or not _live(self) or not _live(scope) or scope.scene_file_path != EXACT_SCOPE or scope.get_node_or_null("B3BuilderController") != self:
		return false
	if is_processing() or is_physics_processing() or original_job == null or receipt_id <= 0 or escrow_id <= 0:
		return false
	var x := _refs()
	if x.is_empty():
		return false
	for node: Variant in x.values():
		if not _live(node):
			return false
	var b1: PlayableSpecializedDronesE3d5c6f = x["b1"]
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = x["b2"]
	var builder: PrototypeConstructionWorkerDrone = x["builder"]
	var logistics: PrototypeConstructionWorkerDrone = x["logistics"]
	var scheduler: BlueprintConstructionSlotScheduler = x["scheduler"]
	var coordinator: BlueprintConstructionReadinessCoordinator = x["coordinator"]
	var escrow: BlueprintConstructionMaterialEscrow = x["escrow"]
	if b1.enable_b1_controller or b2.phase != &"delivered" or builder == logistics or not _live(source):
		return false
	if not _live(power_pole) or power_pole.get_parent() != scope or not _live(power_pole.get_power_node()):
		return false
	if not coordinator.matches_tick_services(scheduler, escrow) or not scheduler.enable_isolated_drone_presence or not scheduler.uses_priority_queue(x["queue"]):
		return false
	if b2.receipt_id != receipt_id or b2.source != source:
		return false
	# The site is queue_free()'d after successful building activation;
	# never dereference an invalid original site during physical return.
	if phase not in [&"return", &"complete"] and (not _live(b2.site) or original_job != b2.site.job):
		return false
	if logistics.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.DOCKED or logistics.cargo_amount() != 0:
		return false
	if phase not in [&"return", &"complete"]:
		if not _live(site) or site.job != original_job or site.get_parent() != scope:
			return false
		if phase in [&"ready", &"flight", &"work"] and original_job.state not in [ConstructionJob.State.QUEUED, ConstructionJob.State.CONSTRUCTING, ConstructionJob.State.PAUSED]:
			return false
	return true

func _on_building_completed(building: Node3D) -> void:
	if is_instance_valid(building) and not is_instance_valid(completed_building):
		completed_building = building

# Configure only after the original logistics drone has returned and B2's
# exact receipt remains valid. Original power network and coordinator are
# configured once, without creating a second escrow or worker-slot service.
func configure_b3(pole: PrototypePowerStructure) -> bool:
	if enable_c4a_blackout:
		return false
	if not enable_b3_builder or phase != &"disabled":
		return false
	var x := _refs()
	if x.is_empty():
		return false
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = x["b2"]
	var contracts: SpecializedDroneRoleContractsE3d5c6f = x["contracts"]
	var builder: PrototypeConstructionWorkerDrone = x["builder"]
	var escrow: BlueprintConstructionMaterialEscrow = x["escrow"]
	if not _live(b2) or not b2.b2_completed() or not _live(contracts) or not contracts.receipt_valid(b2.receipt_id):
		return false
	if not _live(builder) or builder.enable_isolated_drone or builder.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE or builder.cargo_amount() != 0:
		return false
	if not _live(pole) or pole.get_parent() != _scope() or pole.scene_file_path != "res://scenes/buildings/prototype_power_pole.tscn":
		return false
	site = b2.site
	original_job = site.job
	source = b2.source
	power_pole = pole
	receipt_id = b2.receipt_id
	escrow_id = escrow.reservation_for(site)
	if escrow_id <= 0 or escrow.held_materials(escrow_id) != {INGOT: 5} or source.get_amount(INGOT) != 10:
		return false
	var network: ConstructionPowerCoverageNetwork = x["network"]
	var power: PrototypeConstructionPowerAllocator = x["power"]
	var hub := _scope().get_node_or_null("MainHub") as PrototypePowerStructure
	if not _live(hub) or not _live(network) or not _live(power):
		return false
	if not network.register_node(hub.get_power_node()) or not network.register_node(pole.get_power_node()):
		return false
	if not network.link_nodes(hub.get_power_node(), pole.get_power_node()) or not power.configure(network):
		return false
	var coordinator: BlueprintConstructionReadinessCoordinator = x["coordinator"]
	var scheduler: BlueprintConstructionSlotScheduler = x["scheduler"]
	var queue: BlueprintConstructionPriorityQueue = x["queue"]
	var registry: BlueprintConstructionSiteStagingRegistry = x["registry"]
	if not coordinator.configure(queue, scheduler, escrow, power, source, 1):
		return false
	coordinator.enable_isolated_owned_staging = true
	if not coordinator.configure_owned_staging(registry):
		return false
	scheduler.enable_isolated_drone_presence = true
	if not coordinator.track_site(site, 7):
		return false
	if not site.building_completed.is_connected(_on_building_completed):
		site.building_completed.connect(_on_building_completed)
	phase = &"ready"
	return _core()

func start_builder() -> bool:
	if enable_c4a_blackout:
		return false
	if phase != &"ready" or not _core():
		return false
	var x := _refs()
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = x["b2"]
	var contracts: SpecializedDroneRoleContractsE3d5c6f = x["contracts"]
	var builder: PrototypeConstructionWorkerDrone = x["builder"]
	var scheduler: BlueprintConstructionSlotScheduler = x["scheduler"]
	var coordinator: BlueprintConstructionReadinessCoordinator = x["coordinator"]
	var escrow: BlueprintConstructionMaterialEscrow = x["escrow"]
	if not b2.b2_completed() or not contracts.receipt_valid(receipt_id) or not scheduler.is_tracking_site(site):
		return false
	if not coordinator.matches_tick_services(scheduler, escrow) or not coordinator.matches_owned_registry(x["registry"]):
		return false
	# Existing scheduler sees original real material escrow + power but no
	# worker binding; this preflight must NEVER start construction.
	if coordinator.reconcile() != 0 or original_job.state != ConstructionJob.State.QUEUED:
		return false
	if not b2.transfer_tick_owner_to_builder(self):
		return false
	builder.enable_isolated_drone = true
	builder.enable_isolated_battery = true
	if not builder.configure_battery(40.0, 40.0, 1.0, 4.0):
		return false
	if not builder.has_round_trip_energy(site, 2.0):
		return false
	if not contracts.claim_builder(receipt_id, builder):
		return false
	if not builder.assign_to_site(site, builder.global_position, 2.0, 2.0):
		return false
	phase = &"flight"
	return true

# Called explicitly by F6 or later exactly ONE scene adapter. B2 has
# relinquished the tick token. Always reconcile once before advancing the
# existing job, and never advance a job from a second site timer.
func step_builder(delta: float) -> bool:
	if enable_c4a_blackout:
		return false
	if not is_finite(delta) or delta <= 0.0 or delta > 18.0 or phase not in [&"flight", &"work", &"return"] or not _core():
		return false
	var scope := _scope()
	if not scope.has_meta(TICK_OWNER):
		return false
	var token := scope.get_meta(TICK_OWNER) as WeakRef
	if token == null or token.get_ref() != self:
		return false
	var x := _refs()
	var builder: PrototypeConstructionWorkerDrone = x["builder"]
	var scheduler: BlueprintConstructionSlotScheduler = x["scheduler"]
	var coordinator: BlueprintConstructionReadinessCoordinator = x["coordinator"]
	var escrow: BlueprintConstructionMaterialEscrow = x["escrow"]
	var contracts: SpecializedDroneRoleContractsE3d5c6f = x["contracts"]
	if phase == &"flight":
		if not contracts.builder_claim_valid(receipt_id, builder) or escrow.reservation_for(site) != escrow_id:
			return false
		coordinator.reconcile()
		if not builder.is_at_site():
			if not builder.advance_flight(delta):
				return false
		if builder.is_at_site():
			# Power can be absent while physically waiting. Do not bind a
			# worker until original service confirms allocation.
			var status := coordinator.get_status(site)
			if bool(status["materials_reserved"]) and bool(status["power_allocated"]):
				if not scheduler.bind_specialized_builder(site, builder, contracts, receipt_id, coordinator, escrow):
					return false
				if coordinator.reconcile() != 1 or original_job.state != ConstructionJob.State.CONSTRUCTING:
					return false
				phase = &"work"
	elif phase == &"work":
		if not builder.is_at_site() or escrow.reservation_for(site) != escrow_id or not scheduler.has_drone_binding(builder):
			return false
		coordinator.reconcile()
		if original_job.state == ConstructionJob.State.CONSTRUCTING:
			progress_ticks += 1
			original_job.advance(delta)
			if original_job.state == ConstructionJob.State.COMPLETE:
				if not is_instance_valid(completed_building) or escrow.has_reservation(escrow_id):
					return false
				# Completion queues the old site for deletion. Existing
				# flight logic detects the ended original job and returns
				# on subsequent bounded steps, without a new timer.
				builder.advance_flight(0.001)
				phase = &"return"
		elif original_job.state != ConstructionJob.State.PAUSED:
			return false
	else: # return
		if original_job.state != ConstructionJob.State.COMPLETE or not is_instance_valid(completed_building):
			return false
		coordinator.reconcile()
		if builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.AT_SITE:
			builder.advance_flight(0.001)
		elif builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING:
			if not builder.advance_flight(delta):
				return false
		else:
			return false
		if builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED:
			phase = &"complete"
	tick_count += 1
	return true

func b3_completed() -> bool:
	if phase != &"complete" or not _core():
		return false
	var x := _refs()
	var builder: PrototypeConstructionWorkerDrone = x["builder"]
	var logistics: PrototypeConstructionWorkerDrone = x["logistics"]
	var scheduler: BlueprintConstructionSlotScheduler = x["scheduler"]
	var escrow: BlueprintConstructionMaterialEscrow = x["escrow"]
	if not is_instance_valid(completed_building) or completed_building.is_queued_for_deletion():
		return false
	var runtime := completed_building.get_node_or_null("BuildingRuntime") as BuildingRuntime
	return is_instance_valid(runtime) and runtime.building_definition == PRESS and original_job.state == ConstructionJob.State.COMPLETE and original_job.get_progress() >= 1.0 and original_job.get_remaining_seconds() <= 0.0 and escrow.held_count() == 0 and source.get_amount(INGOT) == 10 and builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED and logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED and builder.cargo_amount() == 0 and logistics.cargo_amount() == 0 and scheduler.get_active_count() == 0

# C4A is explicitly separate from the historical B3 success path.
@export var enable_c4a_blackout: bool = false
var _c4_charging: PrototypeDroneHubCharging
var _c4_home: Vector3
var _c4_logistics: PrototypeConstructionWorkerDrone
var _c4_builder: PrototypeConstructionWorkerDrone
var _c4_admitted: bool = false
var _c4_bound_once: bool = false
var _c4_refs: Dictionary = {}
var _c5p_handoff_action: StringName = &""
var c5p_handoff_diagnostic: StringName = &""
var c5p_handoff_committed: Array[StringName] = []
var c5p_handoff_quarantine: Dictionary = {}
var _c5p_handoff_hub: WeakRef
var _c5p_handoff_authority: WeakRef

func _c4_scope() -> bool:
	var scope := _scope()
	return enable_c4a_blackout and enable_b3_builder and _live(self) and _live(scope) and scope.scene_file_path == EXACT_SCOPE and scope.get_node_or_null("B3BuilderController") == self and not is_processing() and not is_physics_processing()

func _c4_owner() -> bool:
	if phase == &"c5p_handoff_quarantine":
		return false
	if not _c4_scope() or not _c4_admitted or not _scope().has_meta(TICK_OWNER):
		return false
	var token := _scope().get_meta(TICK_OWNER) as WeakRef
	if token == null or token.get_ref() != self:
		return false
	var x := _refs()
	for key: Variant in _c4_refs.keys():
		if not _live(_c4_refs[key]) or x.get(key) != _c4_refs[key]:
			return false
	if x["b1"].enable_b1_controller or x["b1"].is_processing() or x["b1"].is_physics_processing() or x["b2"].phase != &"c4_builder_owned":
		return false
	if not _live(_c4_charging) or _c4_charging != x["b2"]._c1_charging or _c4_charging.get_parent() != _scope() or (not _c5p_runtime_latched and (not _live(power_pole) or not _live(power_pole.get_power_node()))):
		return false
	if _c4_logistics.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.DOCKED or _c4_logistics.cargo_amount() != 0 or _c4_builder.cargo_amount() != 0 or _c4_builder.enable_isolated_cargo_pickup or _c4_builder.enable_isolated_cargo_delivery or not _live(source):
		return false
	if not x["coordinator"].matches_tick_services(x["scheduler"], x["escrow"]) or not x["coordinator"].matches_owned_registry(x["registry"]) or x["scheduler"].has_drone_binding(_c4_logistics):
		return false
	var chargers: int = 0
	for child: Node in _scope().get_children():
		if not _live(child):
			continue
		if child is PrototypeDroneHubCharging:
			chargers += 1
		if child is PrototypeDroneAutomaticDispatch or child is PrototypeConstructionDroneFleet or child is PrototypeConstructionDroneTickController:
			return false
		if child is SpecializedDroneBuilderE3d5c6fB3 and child != self:
			return false
	return chargers == 1

# New mode is latched by B2 before any logistics configuration.
func c5p_handoff_mode() -> bool:
	var scope := _scope()
	var b2 := scope.get_node_or_null("B2LogisticsController") as SpecializedDroneLogisticsE3d5c6fB2 if _live(scope) else null
	return _live(b2) and b2.c5p_handoff_mode()

func _c5p_handoff_power_ready(b2: SpecializedDroneLogisticsE3d5c6fB2) -> bool:
	if not _live(b2) or not b2.c5p_handoff_mode() or not _live(b2._c5p_power_authority) or _c5p_handoff_authority == null or _c5p_handoff_authority.get_ref() != b2._c5p_power_authority:
		return false
	if not _live(power_pole) or not _live(_c4_refs.get("network")) or not _live(_c4_refs.get("power")) or not b2._c5p_power_authority.matches_builder_topology(power_pole, _c4_refs.get("network"), _c4_refs.get("power")):
		return false
	var status: Dictionary = b2.c5p_power_snapshot()
	return bool(status.get("hub_powered", false)) and bool(status.get("site_covered", false)) and bool(status.get("actual_allocation_ready", false)) and int(status.get("required_units", 0)) == 7 and int(status.get("allocated_units", 0)) == 7

# Non-mutating physical/identity preflight; electrical availability is
# intentionally not required to configure an inert waiting builder.
func _c5p_handoff_base(b2: SpecializedDroneLogisticsE3d5c6fB2, x: Dictionary, pole: PrototypePowerStructure) -> StringName:
	if not _c4_scope() or not _live(b2) or not b2.c5p_handoff_mode() or x.is_empty():
		return &"invalid_authority"
	for service: Variant in x.values():
		if not _live(service) or service.get_parent() != _scope():
			return &"invalid_authority"
	if not b2._c3_owner() or b2.phase != &"c3_docked" or not b2._core() or not b2._c5p_c3_identity(x["logistics"]) or b2._c3_ticket != 0 or not _live(b2._c3_audit) or not b2._c3_audit._records.is_empty():
		return &"invalid_authority"
	if not x["coordinator"].matches_tick_services(x["scheduler"], x["escrow"]) or not x["coordinator"].matches_owned_registry(x["registry"]) or not x["scheduler"].uses_priority_queue(x["queue"]):
		return &"invalid_authority"
	if not _live(b2._c5p_power_authority) or not _live(pole) or pole.get_parent() != _scope():
		return &"invalid_authority"
	var status: Dictionary = b2.c5p_power_snapshot()
	if status.get("reason") == &"invalid_authority":
		return &"invalid_authority"
	if not b2._c5p_power_authority.matches_builder_topology(pole, x["network"], x["power"]):
		return &"topology_invalid"
	var id: int = b2.receipt_id
	if id <= 0 or id != b2.lease_id or not x["contracts"].receipt_valid(id) or not x["contracts"]._leases.has(id):
		return &"invalid_receipt"
	if x["contracts"]._leases[id].has("builder") or x["escrow"].reservation_for(b2.site) != b2._c3_escrow_id or x["escrow"].held_count() != 1 or x["escrow"].held_materials(b2._c3_escrow_id) != {INGOT: 5} or b2.buffer.get_total_amount() != 0 or b2.source.get_amount(INGOT) != 10 or b2._c1_job.state != ConstructionJob.State.QUEUED or b2._c1_job.get_progress() != 0.0:
		return &"invalid_receipt"
	if b2._c2_supplier.reservation_count() != 0 or b2._c1_returns.reservation_count() != 0 or x["scheduler"].get_active_count() != 0 or x["scheduler"].has_drone_binding(x["builder"]) or x["scheduler"].has_drone_binding(x["logistics"]):
		return &"invalid_authority"
	var logistics: PrototypeConstructionWorkerDrone = x["logistics"]
	var builder: PrototypeConstructionWorkerDrone = x["builder"]
	var dock: PrototypeDroneHubCharging = b2._c1_charging
	if not _live(dock) or not dock.c5p_dock_only() or dock.enable_isolated_charging or dock.enable_specialized_c4_builder_dock:
		return &"invalid_authority"
	var hub := dock._c5p_empty_physical_hub(logistics)
	if not _live(hub) or logistics.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.DOCKED or logistics._specialized_logistics_receipt != id or not logistics._specialized_return_finalized or not logistics._c5p_enrolled() or not logistics.global_position.is_equal_approx(b2._c1_home) or not logistics.global_position.is_equal_approx(hub.global_position + Vector3(-0.65, 2, 0)):
		return &"berth_invalid"
	if not builder.global_position.is_finite() or not builder.global_position.is_equal_approx(hub.global_position + Vector3(0.65, 2, 0)) or not b2.site.global_position.is_finite() or builder.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE:
		return &"berth_invalid"
	if builder.enable_isolated_drone or builder.enable_isolated_battery or builder.enable_isolated_finite_charging or builder.enable_isolated_cargo_pickup or builder.enable_isolated_cargo_delivery or builder.enable_isolated_cargo_reuse or builder._cargo_reuse_latched or builder._c5p_automated or builder._battery_configured or builder._charging_owner != null or builder._charging_token != null or builder._site_ref != null or builder._assignment_job != null or builder._cargo_job != null or builder._cargo_site != null or builder._pickup_token != null or builder._return_token != null or builder.cargo_amount() != 0 or builder.cargo_item() != null or builder._site_ended or builder._c4b_retired:
		return &"invalid_authority"
	if dock._entries.size() != 1 or dock._entries[0]["drone"].get_ref() != logistics or dock._entries[0]["token"] != logistics._charging_token:
		return &"invalid_authority"
	for child: Node in _scope().get_children():
		if _live(child) and child is SpecializedDroneBuilderE3d5c6fB3 and child != self:
			return &"invalid_authority"
	return &"ready"

func c5p_handoff_status() -> StringName:
	if phase != &"c4_ready" or _c4_admitted or not c5p_handoff_mode():
		return &"invalid_authority"
	var x := _refs()
	if not _live(_c4_refs.get("b2")) or not _live(power_pole):
		return &"invalid_authority"
	for key: Variant in _c4_refs.keys():
		if not _live(_c4_refs[key]) or x.get(key) != _c4_refs[key]:
			return &"invalid_authority"
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	var base := _c5p_handoff_base(b2, x, power_pole)
	if base != &"ready":
		return base
	if not _live(site) or site != b2.site or site.job != original_job or receipt_id != b2.receipt_id or escrow_id != b2._c3_escrow_id or source != b2.source or _c4_charging != b2._c1_charging or _c5p_handoff_hub == null or _c5p_handoff_hub.get_ref() != _scope().get_node_or_null("MainHub") or _c5p_handoff_authority == null or _c5p_handoff_authority.get_ref() != b2._c5p_power_authority or not _c4_builder.global_position.is_equal_approx(_c4_home):
		return &"invalid_authority"
	if not x["scheduler"].enable_isolated_drone_presence or x["scheduler"]._tracked.size() != 1 or x["scheduler"]._tracked[0]["ref"].get_ref() != site or x["coordinator"]._entries.size() != 1 or x["coordinator"]._entries[0]["ref"].get_ref() != site or int(x["coordinator"]._entries[0]["power_units"]) != 7:
		return &"invalid_authority"
	var status: Dictionary = b2.c5p_power_snapshot()
	if not status.get("hub_powered", false):
		return &"hub_offline"
	if not status.get("site_covered", false):
		return &"site_uncovered"
	if not _c5p_handoff_power_ready(b2):
		return &"allocation_wait" if status.get("forecast_available", false) else &"insufficient_supply"
	if x["power"]._requests.size() != 1 or x["power"]._requests[0]["site"].get_ref() != site or int(x["power"]._requests[0]["demand"]) != 7:
		return &"invalid_authority"
	return &"ready"

# Post-transfer proof deliberately does not call B2's inert-builder owner
# predicate, nor enrollment/route functions that could recurse via the dock.
func c5p_handoff_permitted(action: StringName, builder: PrototypeConstructionWorkerDrone) -> bool:
	if not c5p_handoff_mode() or _c5p_handoff_action != action or phase != &"c4_ready" or not _c4_owner() or builder != _c4_builder or not _live(site) or site.job != original_job:
		return false
	var expected: Array[StringName] = [&"transfer"]
	match action:
		&"configure":
			pass
		&"dock":
			expected.append(&"configure")
		&"claim":
			expected.append_array([&"configure", &"dock"])
		&"assign":
			expected.append_array([&"configure", &"dock", &"claim"])
		_:
			return false
	if c5p_handoff_committed != expected:
		return false
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	if not _c5p_handoff_power_ready(b2) or not _c4_refs["contracts"].receipt_valid(receipt_id) or b2.receipt_id != receipt_id or b2._c3_escrow_id != escrow_id or b2.site != site or b2._c3_ticket <= 0 or not _live(b2._c3_audit) or not b2._c3_audit._records.has(b2._c3_ticket):
		return false
	var p: Dictionary = b2._c3_audit._records[b2._c3_ticket]
	if _c5p_handoff_hub == null or not b2._c5p_staged_receiver_pinned() or b2.buffer.get_total_amount() != 0 or b2.source.get_amount(INGOT) != 10 or b2._c2_supplier.reservation_count() != 0 or b2._c1_returns.reservation_count() != 0 or _c4_refs["scheduler"].has_drone_binding(builder) or not _c4_refs["scheduler"].enable_isolated_drone_presence:
		return false
	if action in [&"claim", &"assign"] and (not builder._c5p_enrolled() or builder._charging_owner.get_ref() != _c4_charging or _c4_charging._entries.size() != 2):
		return false
	if action == &"assign" and not _c4_refs["contracts"].builder_claim_valid(receipt_id, builder):
		return false
	var hub := _c5p_handoff_hub.get_ref() as PrototypePowerStructure
	return _live(hub) and hub == _scope().get_node_or_null("MainHub") and p["original_job"] == original_job and p["original_site"].get_ref() == site and int(p["escrow_id"]) == escrow_id and not bool(p["cancel_seen"]) and builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and builder.global_position.is_equal_approx(_c4_home) and _c4_home.is_equal_approx(hub.global_position + Vector3(0.65, 2, 0)) and _c4_logistics.global_position.is_equal_approx(hub.global_position + Vector3(-0.65, 2, 0)) and _c4_refs["scheduler"].get_active_count() == 0 and original_job.get_progress() == 0.0

func _c5p_quarantine(reason: StringName) -> bool:
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs.get("b2")
	var token := _scope().get_meta(TICK_OWNER) as WeakRef
	c5p_handoff_quarantine = {"reason": reason, "receipt": receipt_id, "escrow": escrow_id, "ticket": b2._c3_ticket if _live(b2) else 0, "owner": token, "committed": c5p_handoff_committed.duplicate()}
	_c5p_handoff_action = &""
	c5p_handoff_diagnostic = reason
	phase = &"c5p_handoff_quarantine"
	return false

func _start_c5p_handoff() -> bool:
	if phase != &"c4_ready" or _c4_admitted or _c5p_handoff_action != &"":
		return false
	if not _live(_c4_refs.get("b2")):
		c5p_handoff_diagnostic = &"invalid_authority"
		return false
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	# Validate before reconciliation; waiting is allowed only for real power
	# conditions, not identity, material or berth failures.
	var before := c5p_handoff_status()
	if before not in [&"ready", &"allocation_wait", &"insufficient_supply", &"hub_offline", &"site_uncovered"]:
		c5p_handoff_diagnostic = before
		return false
	if _c4_refs["coordinator"].reconcile() != 0:
		c5p_handoff_diagnostic = &"unexpected_worker"
		return false
	c5p_handoff_diagnostic = c5p_handoff_status()
	if c5p_handoff_diagnostic != &"ready":
		return false
	_c5p_handoff_action = &"transfer"
	if not b2.c4_transfer_to_builder(self):
		_c5p_handoff_action = &""
		return false
	c5p_handoff_committed.append(&"transfer")
	_c4_admitted = true
	_c5p_handoff_action = &"configure"
	_c4_builder.enable_isolated_drone = true
	_c4_builder.enable_specialized_c4_parking = true
	if not _c4_builder.configure_c5p_automated(self):
		return _c5p_quarantine(&"configure_failed")
	c5p_handoff_committed.append(&"configure")
	_c5p_handoff_action = &"dock"
	_c4_charging.enable_specialized_c4_builder_dock = true
	if not _c4_charging.register_drone(_c4_builder):
		return _c5p_quarantine(&"dock_failed")
	c5p_handoff_committed.append(&"dock")
	_c5p_handoff_action = &"claim"
	if not _c4_refs["contracts"].claim_builder(receipt_id, _c4_builder):
		return _c5p_quarantine(&"claim_failed")
	c5p_handoff_committed.append(&"claim")
	_c5p_handoff_action = &"assign"
	if not c5p_handoff_permitted(&"assign", _c4_builder) or not _c4_builder.assign_to_site(site, _c4_home, 2.0, 2.0):
		return _c5p_quarantine(&"assignment_failed")
	c5p_handoff_committed.append(&"assign")
	if b2.c5p_construction_mode() and not original_job.latch_c5p_builder_guard(self):
		return _c5p_quarantine(&"job_guard_failed")
	if b2.c5p_construction_ticks() and not _c5p_pin_runtime(b2):
		return _c5p_quarantine(&"runtime_pin_failed")
	_c5p_handoff_action = &""
	c5p_handoff_diagnostic = &"admitted"
	phase = &"c4_flight"
	return true

# Only the exact completed powered admission may latch the original job.
# The existing 3B motion boundary remains closed in this foundation checkpoint.
func c5p_guard_latch_authorized(job: ConstructionJob) -> bool:
	if _c5p_handoff_action != &"assign" or phase != &"c4_ready" or not _c4_owner() or job != original_job or not _live(site) or site.job != job or site.is_processing():
		return false
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	if not b2.c5p_construction_mode() or c5p_handoff_committed != [&"transfer", &"configure", &"dock", &"claim", &"assign"]:
		return false
	return _c4_builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.OUTBOUND and _c4_builder.global_position.is_equal_approx(_c4_home) and _c4_refs["contracts"].c4_builder_authorized(receipt_id, _c4_builder, site, job, _c4_refs["escrow"]) and _live(b2._c5p_power_authority) and _c5p_handoff_authority.get_ref() == b2._c5p_power_authority and b2._c5p_power_authority.c5p_actual_work_power(b2, site, job)

func c4_admission_preflight(b2: SpecializedDroneLogisticsE3d5c6fB2) -> bool:
	if c5p_handoff_mode():
		return b2 == _c4_refs.get("b2") and c5p_handoff_status() == &"ready"
	if not _c4_scope() or phase != &"c4_ready" or _c4_admitted or not _live(b2) or b2 != _scope().get_node_or_null("B2LogisticsController") or not b2._c3_owner():
		return false
	return b2.phase == &"c3_docked" and b2.receipt_id == receipt_id and b2.site == site and site.job == original_job and _c4_refs["contracts"].receipt_valid(receipt_id) and _c4_refs["escrow"].reservation_for(site) == escrow_id and _c4_refs["coordinator"].get_status(site).get("power_allocated", false) and _c4_refs["scheduler"].get_active_count() == 0 and _c4_builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and (b2.c5p_automated_mode() or _c4_home.distance_to(site.global_position + Vector3.UP * 2.0) * 2.0 + 0.25 <= 40.0) and _c4_home.is_finite() and site.global_position.is_finite()

func c4_charging_authorized(charging: PrototypeDroneHubCharging, builder: PrototypeConstructionWorkerDrone) -> bool:
	if not _c4_scope() or charging != _c4_charging or builder != _c4_builder or not _live(charging) or not _live(builder) or builder != _scope().get_node_or_null("ConstructionDrone"):
		return false
	# Registration is performed after owner transfer, before assignment.
	if c5p_handoff_mode():
		return c5p_handoff_permitted(&"dock", builder)
	return _c4_owner()

func configure_c4a(pole: PrototypePowerStructure) -> bool:
	if not _c4_scope() or phase != &"disabled":
		return false
	var x := _refs()
	if x.is_empty():
		return false
	for node: Variant in x.values():
		if not _live(node):
			return false
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = x["b2"]
	if not b2._c3_owner() or b2.phase != &"c3_docked" or not b2._core() or not x["contracts"].receipt_valid(b2.receipt_id):
		return false
	if not _live(pole) or pole.get_parent() != _scope() or pole.scene_file_path != "res://scenes/buildings/prototype_power_pole.tscn" or not _live(pole.get_power_node()):
		return false
	var hub := _scope().get_node("MainHub") as PrototypePowerStructure
	var builder: PrototypeConstructionWorkerDrone = x["builder"]
	if not _live(hub) or not builder.global_position.is_equal_approx(hub.global_position + Vector3(0.65, 2, 0)) or builder.enable_isolated_drone or builder.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE:
		return false
	if b2.c5p_handoff_mode():
		c5p_handoff_diagnostic = _c5p_handoff_base(b2, x, pole)
		if c5p_handoff_diagnostic != &"ready" or not x["coordinator"]._entries.is_empty() or not x["scheduler"]._tracked.is_empty() or not x["power"]._requests.is_empty():
			return false
		if not b2.site.job.get_wait_reasons().has(&"power") or not b2.site.job.get_wait_reasons().has(&"materials") or not b2.site.job.get_wait_reasons().has(&"workers"):
			return false
		_c5p_handoff_hub = weakref(hub)
		_c5p_handoff_authority = weakref(b2._c5p_power_authority)
	site = b2.site
	original_job = site.job
	source = b2.source
	power_pole = pole
	receipt_id = b2.receipt_id
	escrow_id = x["escrow"].reservation_for(site)
	if escrow_id <= 0 or x["escrow"].held_materials(escrow_id) != {INGOT: 5}:
		return false
	_c4_refs = x
	_c4_builder = builder
	_c4_logistics = x["logistics"]
	_c4_home = builder.global_position
	_c4_charging = b2._c1_charging
	if not _live(_c4_charging):
		return false
	if b2.c5p_power_mode():
		if not _live(b2._c5p_power_authority) or not b2._c5p_power_authority.matches_builder_topology(pole, x["network"], x["power"]):
			return false
	elif not x["network"].register_node(pole.get_power_node()) or not x["network"].link_nodes(hub.get_power_node(), pole.get_power_node()):
		return false
	if not x["coordinator"].matches_tick_services(x["scheduler"], x["escrow"]) or not x["coordinator"].matches_owned_registry(x["registry"]):
		return false
	var previous_presence: bool = x["scheduler"].enable_isolated_drone_presence
	x["scheduler"].enable_isolated_drone_presence = true
	if not x["coordinator"].track_site(site, 7):
		if b2.c5p_handoff_mode():
			x["scheduler"].enable_isolated_drone_presence = previous_presence
			c5p_handoff_diagnostic = &"track_failed"
		return false
	site.building_completed.connect(_on_building_completed)
	phase = &"c4_ready"
	return true

func start_c4a() -> bool:
	if c5p_handoff_mode():
		return _start_c5p_handoff()
	if not _c4_scope() or phase != &"c4_ready":
		return false
	var x := _c4_refs
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = x["b2"]
	# B2's exact guards require an inert builder until transfer. Forecast
	# the configured 40-unit round trip without mutating builder beforehand.
	if not b2._c3_owner() or not x["contracts"].receipt_valid(receipt_id) or x["coordinator"].reconcile() != 0 or not x["coordinator"].get_status(site).get("power_allocated", false):
		return false
	var distance: float = _c4_home.distance_to(site.global_position + Vector3.UP * 2.0)
	if not is_finite(distance) or (not b2.c5p_automated_mode() and distance * 2.0 + 0.25 > 40.0):
		return false
	if not b2.c4_transfer_to_builder(self):
		return false
	_c4_admitted = true
	_c4_builder.enable_isolated_drone = true
	_c4_builder.enable_isolated_battery = not b2.c5p_automated_mode()
	_c4_builder.enable_isolated_finite_charging = not b2.c5p_automated_mode()
	_c4_builder.enable_specialized_c4_parking = true
	if not (_c4_builder.configure_c5p_automated(self) if b2.c5p_automated_mode() else _c4_builder.configure_battery(40.0, 40.0, 1.0, 4.0)):
		return false
	_c4_charging.enable_specialized_c4_builder_dock = true
	if not _c4_charging.register_drone(_c4_builder):
		return false
	if not x["contracts"].claim_builder(receipt_id, _c4_builder) or not _c4_builder.assign_to_site(site, _c4_home, 2.0, 2.0):
		return false
	phase = &"c4_flight"
	return true

func c4_flight_authorized(builder: PrototypeConstructionWorkerDrone, original_site: ConstructionSite) -> bool:
	if not _c4_owner() or builder != _c4_builder or not _live(original_site) or original_site != site or site.job != original_job:
		return false
	return _c4_refs["contracts"].c4_builder_authorized(receipt_id, builder, site, original_job, _c4_refs["escrow"])

func step_c4a(delta: float) -> StringName:
	if _c5p_runtime_latched:
		return _c5p_step(delta)
	if c5p_handoff_mode():
		return &"rejected" # B2c owns all nonterminal builder movement/work.
	if not _c4_owner() or not is_finite(delta) or delta <= 0.0 or delta > 1.0 or phase not in [&"c4_flight", &"c4_work", &"c4_parking", &"c4_parked", &"c4_complete_return"]:
		return &"rejected"
	var coordinator: BlueprintConstructionReadinessCoordinator = _c4_refs["coordinator"]
	var scheduler: BlueprintConstructionSlotScheduler = _c4_refs["scheduler"]
	var escrow: BlueprintConstructionMaterialEscrow = _c4_refs["escrow"]
	var builder := _c4_builder
	var flight := builder.get_flight_state()
	if phase == &"c4_complete_return":
		if original_job.state != ConstructionJob.State.COMPLETE or not _live(completed_building) or escrow.has_reservation(escrow_id):
			return &"rejected"
		coordinator.reconcile()
		if flight == PrototypeConstructionWorkerDrone.FlightState.AT_SITE:
			builder.advance_flight(0.001)
		elif flight == PrototypeConstructionWorkerDrone.FlightState.RETURNING:
			if not builder.advance_flight(delta):
				return &"energy_wait"
		elif flight != PrototypeConstructionWorkerDrone.FlightState.DOCKED:
			return &"rejected"
		tick_count += 1
		if builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED:
			phase = &"c4_complete"
			return &"complete"
		return &"complete_return"
	if not c4_flight_authorized(builder, site):
		return &"rejected"
	coordinator.reconcile()
	var status: Dictionary = coordinator.get_status(site)
	var powered: bool = bool(status.get("power_allocated", false))
	if not status.get("materials_reserved", false):
		return &"rejected"
	tick_count += 1
	if phase in [&"c4_flight", &"c4_work"] and not powered:
		if scheduler.get_active_count() != 0 or not builder.c4_begin_parking(self, site):
			return &"rejected"
		phase = &"c4_parked" if builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED else &"c4_parking"
		return &"parking_started"
	if phase == &"c4_parking":
		if not builder.advance_flight(delta):
			return &"energy_wait"
		if builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED:
			phase = &"c4_parked"
		return &"parking"
	if phase == &"c4_parked":
		if scheduler.get_active_count() != 0 or flight != PrototypeConstructionWorkerDrone.FlightState.DOCKED:
			return &"rejected"
		if not powered:
			return &"blackout_wait"
		if not builder.c4_can_resume(self, site):
			if builder.c5p_automated_mode():
				return &"dock_wait"
			_c4_charging.advance_charging(delta)
			return &"energy_wait"
		if not builder._finite_cargo_rearm_ready():
			if builder.c5p_automated_mode():
				return &"dock_wait"
			_c4_charging.advance_charging(delta)
			return &"charging"
		if not builder.c4_begin_resume(self, site):
			return &"rejected"
		phase = &"c4_flight"
		return &"resumed_flight"
	if phase == &"c4_flight":
		if not builder.is_at_site():
			if not builder.advance_flight(delta):
				# Existing flight energy forecast can safely retire a trip.
				if builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING:
					return &"rejected"
				return &"energy_wait"
		if builder.is_at_site():
			if not _c4_bound_once:
				if not scheduler.bind_specialized_builder(site, builder, _c4_refs["contracts"], receipt_id, coordinator, escrow):
					return &"rejected"
				_c4_bound_once = true
			coordinator.reconcile()
			if original_job.state != ConstructionJob.State.CONSTRUCTING or scheduler.get_active_count() != 1 or not builder.c4_finish_resume(self, site):
				return &"rejected"
			phase = &"c4_work"
			return &"admitted"
		return &"flight"
	if not builder.is_at_site() or not scheduler.has_drone_binding(builder) or scheduler.get_active_count() != 1 or original_job.state != ConstructionJob.State.CONSTRUCTING:
		return &"rejected"
	progress_ticks += 1
	original_job.advance(delta)
	if original_job.state == ConstructionJob.State.COMPLETE:
		if not _live(completed_building) or escrow.has_reservation(escrow_id):
			return &"rejected"
		builder.advance_flight(0.001)
		phase = &"c4_complete_return"
		return &"built"
	return &"work"

func c4_resume_power_authorized(builder: PrototypeConstructionWorkerDrone, original_site: ConstructionSite) -> bool:
	if _c5p_runtime_latched and (not c5p_runtime_permitted(&"resume", builder) or not _c5p_actual_power()):
		return false
	return phase == &"c4_parked" and c4_flight_authorized(builder, original_site) and _c4_refs["coordinator"].get_status(site).get("power_allocated", false) and _c4_refs["scheduler"].get_active_count() == 0

# Terminal path is separate from active C4A flight authorization.
@export var enable_c4b_terminal_cancel: bool = false
var _c4b_ticket: int = 0
var _c4b_progress: float = -1.0
var _c4b_cancelled: bool = false
var _c4b_handed_back: bool = false

func cancel_c4b(original_site: ConstructionSite, builder: PrototypeConstructionWorkerDrone, original_receipt: int) -> bool:
	if _c5p_runtime_latched:
		if _c5p_busy or not _c5p_live_identity():
			return false
		_c5p_busy = true
		_c5p_action = &"cancel"
		var ok := _cancel_c4b_impl(original_site, builder, original_receipt)
		_c5p_action = &""
		_c5p_busy = false
		return ok
	return _cancel_c4b_impl(original_site, builder, original_receipt)

func _cancel_c4b_impl(original_site: ConstructionSite, builder: PrototypeConstructionWorkerDrone, original_receipt: int) -> bool:
	if _c5p_runtime_latched and (not _c5p_busy or _c5p_action != &"cancel"):
		return false
	if c5p_handoff_mode() and not _c5p_runtime_latched and (phase != &"c4_flight" or not _live(builder) or not builder.global_position.is_equal_approx(_c4_home) or not _live(_c4_refs.get("b2")) or not _c5p_handoff_power_ready(_c4_refs.get("b2"))):
		return false # 3B verifies powered cancellation at the original berth only.
	if not enable_c4b_terminal_cancel or not _c4_owner() or _c4b_cancelled or phase not in [&"c4_flight", &"c4_work", &"c4_parking", &"c4_parked"]:
		return false
	if original_site != site or builder != _c4_builder or original_receipt != receipt_id or not c4_flight_authorized(builder, original_site):
		return false
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	var audit: PrototypeCancelledSiteCustodyAudit = b2._c3_audit
	if not _live(audit) or b2._c3_ticket <= 0 or not audit._records.has(b2._c3_ticket):
		return false
	var record: Dictionary = audit._records[b2._c3_ticket]
	if record["original_job"] != original_job or int(record["escrow_id"]) != escrow_id or bool(record["cancel_seen"]) or (record["original_site"] as WeakRef).get_ref() != site:
		return false
	_c4b_ticket = b2._c3_ticket
	_c4b_progress = original_job.get_progress()
	if not original_job.cancel():
		return false
	if not _c4_refs["contracts"].revoke(receipt_id):
		return false
	_c4b_cancelled = true
	phase = &"c4b_terminal"
	_c4_refs["coordinator"].reconcile()
	if not c4b_terminal_flight_authorized(builder, original_job):
		return false
	if _c5p_runtime_latched:
		_c5p_action = &"terminal_begin"
	return builder.c4b_begin_terminal_return(self, original_job)

func c4b_terminal_flight_authorized(builder: PrototypeConstructionWorkerDrone, job: ConstructionJob) -> bool:
	if not enable_c4b_terminal_cancel or not _c4_owner() or not _c4b_cancelled or _c4b_handed_back or phase != &"c4b_terminal" or builder != _c4_builder or job != original_job or job.state != ConstructionJob.State.CANCELLED or job.get_progress() != _c4b_progress or is_instance_valid(completed_building):
		return false
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	var scheduler: BlueprintConstructionSlotScheduler = _c4_refs["scheduler"]
	return _c4b_ticket > 0 and b2._c3_ticket == _c4b_ticket and scheduler.get_active_count() == 0 and not scheduler.has_drone_binding(builder) and not scheduler.has_drone_binding(_c4_logistics) and _c4_refs["contracts"].c4b_terminal_matches(receipt_id, job, builder, _c4_logistics, _c4_refs["escrow"], escrow_id)

func c4b_handback_authorized(b2: SpecializedDroneLogisticsE3d5c6fB2) -> bool:
	return b2 == _c4_refs.get("b2") and c4b_terminal_flight_authorized(_c4_builder, original_job) and _c4_builder.c4b_is_retired()

func c4b_retired_proof(b2: SpecializedDroneLogisticsE3d5c6fB2, builder: PrototypeConstructionWorkerDrone, ticket: int) -> bool:
	if not _c4_scope() or not enable_c4b_terminal_cancel or not _c4b_cancelled or not _c4b_handed_back or phase != &"c4b_retired" or b2 != _c4_refs.get("b2") or builder != _c4_builder or ticket != _c4b_ticket or not _live(builder):
		return false
	return builder.c4b_is_retired() and original_job.state == ConstructionJob.State.CANCELLED and original_job.get_progress() == _c4b_progress and _c4_refs["contracts"].c4b_terminal_matches(receipt_id, original_job, builder, _c4_logistics, _c4_refs["escrow"], escrow_id)

func step_c4b(delta: float) -> StringName:
	if _c5p_runtime_latched:
		if _c5p_busy or not _c5p_physical_identity():
			return &"rejected"
		_c5p_busy = true
		var result := _step_c4b_impl(delta)
		_c5p_action = &""
		_c5p_busy = false
		return result
	return _step_c4b_impl(delta)

func _step_c4b_impl(delta: float) -> StringName:
	if _c5p_runtime_latched and not _c5p_busy:
		return &"rejected"
	if not is_finite(delta) or delta <= 0.0 or delta > 1.0 or not c4b_terminal_flight_authorized(_c4_builder, original_job):
		return &"rejected"
	_c4_refs["coordinator"].reconcile()
	tick_count += 1
	if _c4_builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING:
		if _c5p_runtime_latched:
			_c5p_action = &"move"
		return &"terminal_return" if _c4_builder.advance_flight(delta) else &"energy_wait"
	if _c4_builder.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.DOCKED:
		return &"rejected"
	if _c5p_runtime_latched:
		_c5p_action = &"retire"
	if not _c4_builder.c4b_is_retired() and not _c4_builder.c4b_retire(self, original_job):
		return &"rejected"
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	if not b2.c4b_accept_handback(self):
		return &"rejected"
	_c4b_handed_back = true
	phase = &"c4b_retired"
	return &"handed_back"


# C5P-B2c: an exact, latched, explicit single-builder lifecycle. Keep the
# foundation and 3B-only fixtures closed; no continuous simulation driver.
var _c5p_runtime_latched: bool = false
var _c5p_busy: bool = false
var _c5p_action: StringName = &""
var _c5p_slot_pending: bool = false
var _c5p_work_pending: bool = false
var _c5p_work_delta: float = 0.0
var _c5p_runtime_pin: Dictionary = {}
var _c5p_built_proof: WeakRef
var c5p_runtime_diagnostic: StringName = &""

func _c5p_pin_runtime(b2: SpecializedDroneLogisticsE3d5c6fB2) -> bool:
	if _c5p_runtime_latched or not b2.c5p_construction_ticks() or not _c4_owner() or not _c4_builder._c5p_builder_runtime_latched or not _c4_builder._c5p_enrolled() or b2._c3_ticket <= 0 or not _live(b2._c3_audit) or not b2._c3_audit._records.has(b2._c3_ticket):
		return false
	var hub := _c5p_handoff_hub.get_ref() as PrototypePowerStructure
	if not _live(hub):
		return false
	_c5p_runtime_pin = {"hub": weakref(hub), "hub_transform": hub.global_transform, "health": weakref(hub.get_health()), "token": _c4_builder._charging_token, "site": weakref(site), "site_id": site.get_instance_id(), "job": original_job, "receipt": receipt_id, "escrow": escrow_id, "ticket": b2._c3_ticket, "audit": weakref(b2._c3_audit), "source": weakref(source)}
	_c5p_runtime_latched = true
	return true

# Pure physical identity. Do not call enrollment, route_feasible, the
# coordinator, or live-site electrical proof from this predicate.
func _c5p_physical_identity() -> bool:
	if not _c5p_runtime_latched or not _c4_owner() or _c5p_runtime_pin.is_empty():
		return false
	var p := _c5p_runtime_pin
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	var hub := p["hub"].get_ref() as PrototypePowerStructure
	if not b2.c5p_construction_ticks() or p["job"] != original_job or p["receipt"] != receipt_id or p["escrow"] != escrow_id or p["ticket"] != b2._c3_ticket or p["audit"].get_ref() != b2._c3_audit or p["source"].get_ref() != source:
		return false
	if not _live(hub) or hub != _scope().get_node_or_null("MainHub") or hub.get_parent() != _scope() or hub.global_transform != p["hub_transform"] or not _live(hub.get_health()) or hub.get_health() != p["health"].get_ref() or not hub.get_health().is_intact():
		return false
	if not _c4_charging.c5p_dock_only() or _c4_charging.enable_isolated_charging or _c4_charging._hub.get_ref() != hub or not _scope().has_meta(_c4_charging.SCOPE_KEY) or (_scope().get_meta(_c4_charging.SCOPE_KEY) as WeakRef).get_ref() != _c4_charging:
		return false
	var d := _c4_builder
	if not d._c5p_builder_runtime_latched or not d._c5p_automated or d._battery_configured or d.enable_isolated_battery or d.enable_isolated_finite_charging or d._charging_owner == null or d._charging_owner.get_ref() != _c4_charging or d._charging_token != p["token"] or p["token"] == null or not d.global_position.is_finite() or d._home != _c4_home or not _c4_home.is_equal_approx(hub.global_position + Vector3(0.65, 2, 0)) or d._speed != 2.0 or d._hover_height != 2.0 or d.cargo_amount() != 0 or d.cargo_item() != null or d._pickup_token != null or d._return_token != null:
		return false
	if not d.c4b_is_retired() and (d._assignment_job != original_job or d._site_ref == null or d._site_ref.get_ref() != p["site"].get_ref()):
		return false
	if not d._c5p_tick_owner_ready() or _c4_charging._entries.size() != 2:
		return false
	var found: int = 0
	for entry: Dictionary in _c4_charging._entries:
		if entry["drone"].get_ref() == d and entry["token"] == p["token"] and entry["berth"] == _c4_home:
			found += 1
	return found == 1

func c5p_physical_return_enrollment(dock: PrototypeDroneHubCharging, drone: PrototypeConstructionWorkerDrone, token: RefCounted) -> bool:
	return dock == _c4_charging and drone == _c4_builder and not _c5p_runtime_pin.is_empty() and token == _c5p_runtime_pin["token"] and (phase in [&"c4_parking", &"c4_parked", &"c4_complete_return", &"c4_complete", &"c4b_terminal"] or (_c5p_busy and _c5p_action == &"park")) and _c5p_physical_identity()

func _c5p_live_identity() -> bool:
	if not _c5p_physical_identity() or not _live(site) or site != _c5p_runtime_pin["site"].get_ref() or site.get_instance_id() != _c5p_runtime_pin["site_id"] or site.job != original_job or site.is_processing() or _c4_builder._site_ended:
		return false
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	var audit: PrototypeCancelledSiteCustodyAudit = b2._c3_audit
	if not _live(audit) or not audit._records.has(b2._c3_ticket) or not b2._c5p_staged_receiver_pinned() or b2.site != site or b2.receipt_id != receipt_id or b2._c3_escrow_id != escrow_id or b2.buffer.get_total_amount() != 0 or source.get_amount(INGOT) != 10:
		return false
	var record: Dictionary = audit._records[b2._c3_ticket]
	return record["original_job"] == original_job and record["original_site"].get_ref() == site and int(record["escrow_id"]) == escrow_id and not bool(record["cancel_seen"]) and original_job._c5p_builder_guard_latched and original_job._c5p_builder_guard_owner.get_ref() == self and _c4_refs["contracts"].c4_builder_authorized(receipt_id, _c4_builder, site, original_job, _c4_refs["escrow"]) and _c4_refs["escrow"].held_materials(escrow_id) == {INGOT: 5}

func _c5p_actual_power() -> bool:
	if not _c5p_live_identity():
		return false
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	return _live(b2._c5p_power_authority) and _c5p_handoff_authority != null and _c5p_handoff_authority.get_ref() == b2._c5p_power_authority and b2._c5p_power_authority.c5p_actual_work_power(b2, site, original_job)

func c5p_slot_eligible(scheduler: Node, original_site: ConstructionSite, drone: PrototypeConstructionWorkerDrone) -> bool:
	if scheduler != _c4_refs.get("scheduler") or original_site != site or drone != _c4_builder or not _c5p_actual_power() or not drone.is_at_site():
		return false
	return (phase == &"c4_work" and original_job.state == ConstructionJob.State.CONSTRUCTING) or (phase == &"c4_flight" and _c5p_busy and _c5p_action == &"reconcile")

func c5p_take_slot_grant(job: ConstructionJob, scheduler: Node) -> bool:
	if not _c5p_busy or _c5p_action != &"reconcile" or not _c5p_slot_pending or job != original_job or not c5p_slot_eligible(scheduler, site, _c4_builder) or not scheduler.has_drone_binding(_c4_builder):
		return false
	_c5p_slot_pending = false
	return true

func c5p_take_work_tick(job: ConstructionJob, delta: float) -> bool:
	if not _c5p_busy or _c5p_action != &"work" or not _c5p_work_pending or delta != _c5p_work_delta or job != original_job or phase != &"c4_work" or not _c5p_actual_power() or not _c4_builder.is_at_site():
		return false
	var scheduler: BlueprintConstructionSlotScheduler = _c4_refs["scheduler"]
	if not scheduler.has_drone_binding(_c4_builder) or scheduler.get_active_count() != 1 or not scheduler.get_active_sites().has(site):
		return false
	_c5p_work_pending = false
	return true

func c5p_runtime_permitted(action: StringName, drone: PrototypeConstructionWorkerDrone) -> bool:
	if not _c5p_runtime_latched or not _c5p_busy or _c5p_action != action or drone != _c4_builder or not _c5p_physical_identity():
		return false
	match action:
		&"move":
			if phase == &"c4_flight":
				return drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.OUTBOUND and _c5p_actual_power()
			if phase == &"c4_parking":
				return drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING and _c5p_live_identity()
			if phase == &"c4_complete_return":
				return drone._site_ended and _c5p_completed_proof()
			if phase == &"c4b_terminal":
				return c4b_terminal_flight_authorized(drone, original_job)
		&"park":
			return phase in [&"c4_flight", &"c4_work"] and _c5p_live_identity()
		&"resume":
			return phase == &"c4_parked" and _c5p_actual_power()
		&"bind", &"arrive":
			return phase == &"c4_flight" and _c5p_actual_power() and drone.is_at_site()
		&"terminal_begin", &"retire":
			return phase == &"c4b_terminal" and c4b_terminal_flight_authorized(drone, original_job)
	return false

func _c5p_revoke_work() -> void:
	if original_job != null:
		original_job.set_availability(false, false, false)
	var scheduler: BlueprintConstructionSlotScheduler = _c4_refs.get("scheduler")
	if _live(scheduler) and _live(site) and site.job == original_job:
		scheduler.update_requirements(site, false, false)
		scheduler.reconcile()

func _c5p_stop(reason: StringName) -> StringName:
	_c5p_revoke_work()
	c5p_runtime_diagnostic = reason
	phase = &"c5p_runtime_quarantine"
	return &"rejected"

func _c5p_power_reason() -> StringName:
	var b2: SpecializedDroneLogisticsE3d5c6fB2 = _c4_refs["b2"]
	if not _live(b2._c5p_power_authority) or _c5p_handoff_authority.get_ref() != b2._c5p_power_authority:
		return &"invalid_authority"
	var s: Dictionary = b2.c5p_power_snapshot()
	if s.get("reason") in [&"hub_offline", &"site_uncovered", &"insufficient_supply", &"invalid_authority"]:
		return s["reason"]
	if not b2._c5p_power_authority.matches_builder_topology(power_pole, _c4_refs["network"], _c4_refs["power"]):
		return &"site_uncovered"
	return &"allocation_wait"

func _c5p_step(delta: float) -> StringName:
	if _c5p_busy or not is_finite(delta) or delta <= 0.0 or delta > 1.0 or phase not in [&"c4_flight", &"c4_work", &"c4_parking", &"c4_parked", &"c4_complete_return"]:
		return &"rejected"
	_c5p_busy = true
	var result := _c5p_step_impl(delta)
	_c5p_action = &""
	_c5p_slot_pending = false
	_c5p_work_pending = false
	_c5p_work_delta = 0.0
	_c5p_busy = false
	return result

func _c5p_step_impl(delta: float) -> StringName:
	if not _c5p_busy or not _c5p_physical_identity():
		return _c5p_stop(&"physical_identity_invalid")
	var d := _c4_builder
	var scheduler: BlueprintConstructionSlotScheduler = _c4_refs["scheduler"]
	var coordinator: BlueprintConstructionReadinessCoordinator = _c4_refs["coordinator"]
	if phase == &"c4_complete_return":
		if not _c5p_completed_proof():
			return _c5p_stop(&"completion_proof_invalid")
		coordinator.reconcile()
		if not d._site_ended:
			return &"complete_return" # Wait for genuine original site deletion.
		if d.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING:
			_c5p_action = &"move"
			if not d.advance_flight(delta):
				return _c5p_stop(&"completion_return_invalid")
		tick_count += 1
		if d.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED and d.global_position.is_equal_approx(_c4_home):
			phase = &"c4_complete"
			c5p_runtime_diagnostic = &"complete"
			return &"complete"
		return &"complete_return"
	if not _c5p_live_identity():
		return _c5p_stop(&"custody_invalid")
	tick_count += 1
	var interrupted: bool = phase == &"c4_work" and original_job.state != ConstructionJob.State.CONSTRUCTING
	# The scheduler is the sole slot grant owner. A parked/outbound builder
	# cannot acquire a slot from a reconciliation with stale flags.
	_c5p_action = &"reconcile"
	_c5p_slot_pending = not interrupted and phase == &"c4_flight" and _c4_bound_once
	coordinator.reconcile()
	_c5p_slot_pending = false
	_c5p_action = &""
	var powered := _c5p_actual_power()
	if phase in [&"c4_flight", &"c4_work"] and (not powered or interrupted):
		_c5p_revoke_work()
		c5p_runtime_diagnostic = _c5p_power_reason() if not powered else &"worker_revoked"
		_c5p_action = &"park"
		if scheduler.get_active_count() != 0 or not d.c4_begin_parking(self, site):
			return _c5p_stop(&"parking_invalid")
		phase = &"c4_parked" if d.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED else &"c4_parking"
		return &"parking_started"
	if phase == &"c4_parking":
		_c5p_revoke_work()
		_c5p_action = &"move"
		if not d.advance_flight(delta):
			return _c5p_stop(&"parking_return_invalid")
		if d.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED:
			phase = &"c4_parked"
		return &"parking"
	if phase == &"c4_parked":
		if scheduler.get_active_count() != 0 or d.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.DOCKED or not d.global_position.is_equal_approx(_c4_home):
			return _c5p_stop(&"parked_identity_invalid")
		if not powered:
			c5p_runtime_diagnostic = _c5p_power_reason()
			return &"blackout_wait"
		_c5p_action = &"resume"
		if not d.c4_begin_resume(self, site):
			return _c5p_stop(&"resume_invalid")
		phase = &"c4_flight"
		c5p_runtime_diagnostic = &"resume"
		return &"resumed_flight"
	if phase == &"c4_flight":
		if not d.is_at_site():
			_c5p_action = &"move"
			if not d.advance_flight(delta):
				return _c5p_stop(&"outbound_invalid")
		if not d.is_at_site():
			return &"flight"
		if not _c5p_actual_power():
			return _c5p_stop(&"arrival_power_invalid")
		if not _c4_bound_once:
			_c5p_action = &"bind"
			if not scheduler.bind_specialized_builder(site, d, _c4_refs["contracts"], receipt_id, coordinator, _c4_refs["escrow"]):
				return _c5p_stop(&"bind_invalid")
			_c4_bound_once = true
		_c5p_action = &"reconcile"
		_c5p_slot_pending = true
		coordinator.reconcile()
		_c5p_slot_pending = false
		_c5p_action = &"arrive"
		if not _c5p_actual_power() or original_job.state != ConstructionJob.State.CONSTRUCTING or scheduler.get_active_count() != 1 or not d.c4_finish_resume(self, site):
			return _c5p_stop(&"slot_invalid")
		phase = &"c4_work"
		c5p_runtime_diagnostic = &"work"
		return &"admitted"
	if not _c5p_actual_power() or original_job.state != ConstructionJob.State.CONSTRUCTING or not d.is_at_site() or not scheduler.has_drone_binding(d) or scheduler.get_active_count() != 1:
		return _c5p_stop(&"work_invalid")
	_c5p_action = &"work"
	_c5p_work_pending = true
	_c5p_work_delta = delta
	if not original_job.c5p_advance_builder(self, delta):
		return _c5p_stop(&"advance_invalid")
	progress_ticks += 1
	if original_job.state == ConstructionJob.State.COMPLETE:
		if not is_instance_valid(site):
			return _c5p_stop(&"completion_site_invalid")
		if not _live(completed_building) or not site.is_completed() or site._completed_building != completed_building or _c4_refs["escrow"].has_reservation(escrow_id):
			return _c5p_stop(&"completion_commit_invalid")
		_c5p_built_proof = weakref(completed_building)
		if not _c5p_completed_proof():
			return _c5p_stop(&"completion_proof_invalid")
		phase = &"c4_complete_return"
		coordinator.reconcile()
		return &"built"
	if original_job.state != ConstructionJob.State.CONSTRUCTING:
		return _c5p_stop(&"unexpected_work_terminal")
	return &"work"

func _c5p_completed_proof() -> bool:
	if _c5p_built_proof == null or _c5p_built_proof.get_ref() != completed_building or not _live(completed_building) or completed_building.get_parent() != _scope() or original_job.state != ConstructionJob.State.COMPLETE or original_job.get_progress() < 1.0 or _c4_refs["escrow"].has_reservation(escrow_id) or source.get_amount(INGOT) != 10 or _c4_refs["b2"].buffer.get_total_amount() != 0 or _c4_builder.cargo_amount() != 0:
		return false
	var runtime := completed_building.get_node_or_null("BuildingRuntime") as BuildingRuntime
	return _live(runtime) and runtime.building_definition == PRESS
