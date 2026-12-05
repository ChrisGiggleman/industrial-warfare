extends Node3D
const SCOPE := preload("res://scenes/core/playable_specialized_drones_e3d5c6f.tscn")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const Flight = PrototypeConstructionWorkerDrone.FlightState

func _ready() -> void:
	call_deferred("_checks")

func _fixture(automated: bool = true, power_mode: bool = true, suspend_mode: bool = true, loaded_mode: bool = true, staged_mode: bool = true, handoff_mode: bool = true, construction_mode: bool = false, ticks_mode: bool = false) -> Dictionary:
	var scope := SCOPE.instantiate() as Node3D
	add_child(scope)
	var b1 := scope.get_node("SingleTickController") as PlayableSpecializedDronesE3d5c6f
	var b2 := scope.get_node("B2LogisticsController") as SpecializedDroneLogisticsE3d5c6fB2
	var logistics := scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var builder := scope.get_node("ConstructionDrone") as PrototypeConstructionWorkerDrone
	var contracts := scope.get_node("RoleContracts") as SpecializedDroneRoleContractsE3d5c6f
	var queue := scope.get_node("PriorityQueue") as BlueprintConstructionPriorityQueue
	var registry := scope.get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry
	var escrow := scope.get_node("MaterialEscrow") as BlueprintConstructionMaterialEscrow
	var scheduler := scope.get_node("WorkerScheduler") as BlueprintConstructionSlotScheduler
	var site := ConstructionSite.new()
	assert(site.setup_with_definition_job(PRESS))
	scope.add_child(site)
	site.position = Vector3(10, 0, 0)
	site.set_process(false)
	assert(site.job.state == ConstructionJob.State.PLANNED)
	b1.enable_b1_controller = false
	b2.enable_b2_logistics = true
	b2.enable_c5p_automated_lifecycle = automated
	b2.enable_c5p_building_power = power_mode
	b2.enable_c5p_empty_suspension = suspend_mode
	b2.enable_c5p_loaded_suspension = loaded_mode
	b2.enable_c5p_staged_custody = staged_mode
	b2.enable_c5p_powered_handoff = handoff_mode
	b2.enable_c5p_construction_power = construction_mode
	b2.enable_c5p_construction_ticks = ticks_mode

	var storage := STORAGE.building_scene.instantiate() as Node3D
	scope.add_child(storage)
	storage.position = Vector3(5, 0, 0)
	storage.add_to_group("player_built")
	storage.add_to_group("logistics_storage")
	(storage.get_node("BuildingRuntime") as BuildingRuntime).initialize(STORAGE)
	var stock := storage.get_node("InventoryComponent") as InventoryComponent
	stock.enable_isolated_drone_claims = true
	stock.max_capacity = 20
	assert(stock.add_item(INGOT, 15) == 15)
	var dock := PrototypeDroneStorageDock.new()
	storage.add_child(dock)
	dock.position = Vector3.UP * 2.0
	dock.enable_isolated_dock = true
	registry.enable_isolated_site_registry = true
	var staging := BlueprintConstructionMaterialStaging.new()
	scope.add_child(staging)
	staging.enable_isolated_staging = true
	assert(staging.configure(stock, PRESS, 5))
	var port := BlueprintConstructionStagingInputPort.new()
	var anchor := Node3D.new()
	scope.add_child(anchor)
	anchor.global_position = site.global_position + Vector3.UP * 2.0
	anchor.add_child(port)
	port.enable_isolated_input = true
	port.show_port_label = false
	assert(port.bind_staging(staging))
	assert(site.job.authorize() and queue.register_queued_site(site))
	assert(registry.claim_site(site, staging, port))
	if (loaded_mode and not (automated and power_mode and suspend_mode)) or (staged_mode and not (loaded_mode and automated and power_mode and suspend_mode)) or (handoff_mode and not staged_mode) or (construction_mode and not handoff_mode) or (ticks_mode and not construction_mode):
		assert(not b2.configure_b2(site, storage, staging, port, dock))
		assert(not b2.c5p_loaded_mode() and not b2.c5p_staged_mode() and not b2.c5p_handoff_mode() and not b2.c5p_construction_mode() and not logistics._c5p_loaded_latched)
		assert(not scope.get_node("SupplierReservations").enable_isolated_reservations)
		assert(stock.get_amount(INGOT) == 15 and b2.lease_id == 0)
		scope.free()
		return {}
	assert(b2.configure_b2(site, storage, staging, port, dock))
	assert(not builder.enable_isolated_drone and not builder.enable_isolated_cargo_pickup)
	assert(b2.phase == &"ready" and stock.get_amount(INGOT) == 15)

	return {"scope": scope, "b2": b2, "site": site, "job": site.job, "stock": stock, "drone": logistics, "builder": builder, "supplier": scope.get_node("SupplierReservations"), "hub": scope.get_node("MainHub"), "home": logistics.global_position, "buffer": staging.get_staged_inventory(), "escrow": escrow, "scheduler": scheduler, "dock": dock, "storage": storage, "contracts": contracts, "staging": staging, "port": port}


func _enable(x: Dictionary) -> void:
	x.b2.enable_c1_pre_pickup_cancel = true
	assert(x.b2.configure_c1())
	x.b2.enable_c2_loaded_cancel = true
	assert(x.b2.configure_c2())
	x.b2.enable_c3_staging_recovery = true
	assert(x.b2.configure_c3(x.staging, x.port))

func _load(x: Dictionary) -> void:
	assert(x.b2.c1_reserve() and x.b2.c1_launch())
	for i: int in range(10):
		if x.b2.phase == &"c1_at_pickup":
			break
		assert(x.b2.step_c1(1.0))
	assert(x.drone.get_flight_state() == Flight.AT_PICKUP)
	assert(x.stock.get_amount(INGOT) == 15)
	assert(x.b2.c2_collect())
	assert(x.stock.get_amount(INGOT) == 10 and x.drone.cargo_amount() == 5 and x.drone.cargo_item() == INGOT)
	assert(x.supplier.reservation_count() == 0 and x.stock.get_reserved_amount(INGOT) == 0)


func _deliver(x: Dictionary) -> void:
	_load(x)
	assert(x.b2.c2_begin_delivery())
	for i: int in range(10):
		if x.b2.phase == &"c2_at_delivery":
			break
		assert(x.b2.step_c2(1.0) == &"delivery")
	assert(x.b2.c3_unload())
	assert(x.stock.get_amount(INGOT) == 10 and x.buffer.get_amount(INGOT) == 5)
	assert(x.drone.cargo_amount() == 0 and x.escrow.held_count() == 0)


const POLE := preload("res://scenes/buildings/prototype_power_pole.tscn")

const HUB := preload("res://scenes/buildings/prototype_main_hub.tscn")

func _setup(handoff_mode: bool = true, construction_mode: bool = false, ticks_mode: bool = false) -> Dictionary:
	var x := _fixture(true, true, true, true, true, handoff_mode, construction_mode, ticks_mode)
	_enable(x)
	var pole := POLE.instantiate() as PrototypePowerStructure
	x.scope.add_child(pole)
	pole.position = Vector3(8, 0, 0)
	x.pole = pole
	x.network = x.scope.get_node("PowerNetwork")
	x.power = x.scope.get_node("PowerAllocator")
	assert(x.b2.configure_c5p_power(pole))
	x.b3 = x.scope.get_node("B3BuilderController")
	x.b3.enable_b3_builder = true
	x.b3.enable_c4a_blackout = true
	x.b3.enable_c4b_terminal_cancel = true
	x.coordinator = x.scope.get_node("ReadinessCoordinator")
	x.right = x.builder.global_position
	return x

func _conserved(x: Dictionary) -> void:
	var held: int = int(x.escrow.held_materials(x.b2._c3_escrow_id).get(INGOT, 0))
	assert(x.stock.get_amount(INGOT) + x.drone.cargo_amount() + x.buffer.get_amount(INGOT) + held == 15)
	assert(x.supplier.reservation_count() == 0 and x.scheduler.get_active_count() == 0 and x.builder.cargo_amount() == 0)
	assert(not x.builder.enable_isolated_drone and (x.builder.get_flight_state() == Flight.IDLE or x.builder.c4b_is_retired()))
	assert(x.job.get_progress() == x.get("cancel_progress", 0.0))
	assert((x.scope.get_meta("e3d5c6f_single_tick_owner") as WeakRef).get_ref() == x.b2)

func _dock(x: Dictionary) -> void:
	for i: int in range(100):
		if x.b2.phase == &"c3_docked":
			break
		var before: Vector3 = x.drone.global_position
		assert(x.b2.step_c3(0.1) == &"empty_return")
		assert(x.drone.global_position.distance_to(before) <= 0.20002)
		_conserved(x)
	assert(x.b2.phase == &"c3_docked" and x.drone.get_flight_state() == Flight.DOCKED)
	assert(x.drone.global_position.is_equal_approx(x.home))

func _cancel_c3(x: Dictionary) -> void:
	assert(x.b2.cancel_c3(x.site, x.drone, x.b2.lease_id))
	assert(x.site.is_queued_for_deletion() and x.job.state == ConstructionJob.State.CANCELLED)
	assert(x.b2.phase == &"c3_cancelled" and x.b2._c3_ticket > 0)
	assert(x.contracts.c3_logistics_lease_matches(x.b2.lease_id, x.job, x.drone, true))

# The original object must really be gone, not just queued for deletion.
func _deleted(ref: WeakRef) -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	assert(ref.get_ref() == null)

func _finish_c3(x: Dictionary) -> void:
	for i: int in range(400):
		if x.b2.phase == &"c3_complete":
			break
		var action: StringName = x.b2.step_c3(0.1)
		assert(action not in [&"rejected", &"blocked", &"source_quarantined", &"destination_wait", &"energy_wait", &"dock_wait", &"escrow_wait"], "C3 recovery: %s, phase %s, state %s" % [action, x.b2.phase, x.drone.get_flight_state()])
		_conserved(x)
		await get_tree().process_frame
	assert(x.b2.phase == &"c3_complete" and x.drone.get_flight_state() == Flight.IDLE)
	assert(x.stock.get_amount(INGOT) == 15 and x.buffer.get_total_amount() == 0 and x.drone.cargo_amount() == 0)
	assert(x.escrow.held_count() == 0 and x.stock.get_reserved_return_space() == 0)
	assert(x.b2._c3_transport.recovered_amount(x.b2._c3_ticket) == 5)
	assert(x.drone.global_position.is_equal_approx(x.home))
	assert(x.b2.step_c3(0.1) == &"rejected" and not x.b2._c3_transport.begin(x.b2._c3_ticket))

func _delivered_docked(handoff: bool = true, construction_mode: bool = false, ticks_mode: bool = false) -> Dictionary:
	var x := _setup(handoff, construction_mode, ticks_mode)
	_deliver(x)
	assert(x.b2.c3_reserve_escrow() and x.b2.c3_begin_empty_return())
	_dock(x)
	_waiting(x)
	return x

func _waiting(x: Dictionary) -> void:
	_conserved(x)
	assert(x.b2.phase == &"c3_docked" and x.b2._c3_ticket == 0 and x.b2._c3_audit._records.is_empty())
	assert(x.contracts.receipt_valid(x.b2.receipt_id) and not x.contracts._leases[x.b2.lease_id].has("builder"))
	assert(x.stock.get_amount(INGOT) == 10 and x.buffer.get_total_amount() == 0 and x.escrow.held_count() == 1)
	assert(x.escrow.held_materials(x.b2._c3_escrow_id) == {INGOT: 5})
	assert(x.b2._c1_charging._entries.size() == 1 and x.builder._charging_owner == null and x.builder._charging_token == null)
	assert(not x.builder.c5p_automated_mode() and not x.builder._battery_configured and x.builder.global_position.is_equal_approx(x.right))
	assert(x.drone.get_flight_state() == Flight.DOCKED and x.drone.global_position.is_equal_approx(x.home))
	assert(x.job.state == ConstructionJob.State.QUEUED and not x.scheduler.has_drone_binding(x.builder))

func _deny(x: Dictionary, reason: StringName = &"") -> void:
	var rev: int = x.stock.get_mutation_revision()
	assert(not x.b3.start_c4a())
	if reason != &"":
		assert(x.b3.c5p_handoff_diagnostic == reason, "Expected %s, got %s" % [reason, x.b3.c5p_handoff_diagnostic])
	assert(x.stock.get_mutation_revision() == rev)
	_waiting(x)

func _configure(x: Dictionary) -> void:
	assert(x.b3.configure_c4a(x.pole), "configure: %s" % x.b3.c5p_handoff_diagnostic)
	assert(x.b3.phase == &"c4_ready" and x.coordinator._entries.size() == 1)
	assert(x.coordinator._entries[0]["power_units"] == 7 and x.scheduler.enable_isolated_drone_presence)
	_waiting(x)

func _admit(x: Dictionary) -> void:
	var rev: int = x.stock.get_mutation_revision()
	assert(x.b3.start_c4a(), "handoff: %s / %s" % [x.b3.c5p_handoff_diagnostic, x.b3.c5p_handoff_quarantine])
	assert(x.b3.phase == &"c4_flight" and x.b2.phase == &"c4_builder_owned")
	assert(x.b3.c5p_handoff_diagnostic == &"admitted" and x.b3.c5p_handoff_quarantine.is_empty())
	assert(x.b3.c5p_handoff_committed == [&"transfer", &"configure", &"dock", &"claim", &"assign"])
	assert((x.scope.get_meta("e3d5c6f_single_tick_owner") as WeakRef).get_ref() == x.b3)
	assert(x.b2.c5p_power_snapshot().actual_allocation_ready and x.power.get_allocated_units(x.site) == 7)
	assert(x.b2._c3_ticket > 0 and x.b2._c3_audit._records.size() == 1 and x.contracts.builder_claim_valid(x.b2.receipt_id, x.builder))
	assert(x.b2._c1_charging._entries.size() == 2 and x.builder._c5p_enrolled())
	assert(x.builder.get_flight_state() == Flight.OUTBOUND and x.builder.global_position.is_equal_approx(x.right))
	assert(x.builder.c5p_automated_mode() and not x.builder.enable_isolated_battery and not x.builder.enable_isolated_finite_charging)
	assert(x.builder.cargo_amount() == 0 and x.drone.get_flight_state() == Flight.DOCKED and x.drone.global_position.is_equal_approx(x.home))
	assert(x.job.get_progress() == 0.0 and x.job.state == ConstructionJob.State.QUEUED and x.scheduler.get_active_count() == 0 and not x.scheduler.has_drone_binding(x.builder))
	assert(x.stock.get_mutation_revision() == rev and x.stock.get_amount(INGOT) == 10 and x.buffer.get_total_amount() == 0 and x.escrow.held_materials(x.b2._c3_escrow_id) == {INGOT: 5})

func _runtime_fixture() -> Dictionary:
	var x := _delivered_docked(true, true, true)
	_configure(x)
	_admit(x)
	assert(x.b2.c5p_construction_ticks() and x.b3._c5p_runtime_latched)
	return x

func _preserved(x: Dictionary, progress: float) -> void:
	assert(is_equal_approx(x.job.get_progress(), progress))
	assert(x.stock.get_amount(INGOT) == 10 and x.buffer.get_total_amount() == 0 and x.builder.cargo_amount() == 0 and x.drone.cargo_amount() == 0)
	assert(x.escrow.held_materials(x.b2._c3_escrow_id) == {INGOT: 5})
	assert(x.b2._c3_ticket == x.b3._c5p_runtime_pin["ticket"] and x.b2.receipt_id == x.b3.receipt_id)
	assert(x.supplier.reservation_count() == 0)

func _tick(x: Dictionary, delta: float = 0.5) -> StringName:
	var before: Vector3 = x.builder.global_position
	var result: StringName = x.b3.step_c4a(delta)
	assert(result != &"rejected", "B2c action %s, phase %s, reason %s" % [result, x.b3.phase, x.b3.c5p_runtime_diagnostic])
	assert(x.builder.global_position.distance_to(before) <= 2.0 * delta + 0.00003)
	return result

func _arrive(x: Dictionary) -> void:
	for i: int in range(60):
		if x.b3.phase == &"c4_work":
			break
		_tick(x)
	assert(x.b3.phase == &"c4_work" and x.builder.is_at_site() and x.scheduler.get_active_count() == 1 and x.scheduler.has_drone_binding(x.builder))

func _park(x: Dictionary, progress: float) -> void:
	for i: int in range(80):
		if x.b3.phase == &"c4_parked":
			break
		assert(_tick(x, 0.25) == &"parking")
		_preserved(x, progress)
		assert(x.scheduler.get_active_count() == 0)
	assert(x.b3.phase == &"c4_parked" and x.builder.get_flight_state() == Flight.DOCKED and x.builder.global_position.is_equal_approx(x.right))

func _cancel_runtime(x: Dictionary) -> void:
	x.cancel_progress = x.job.get_progress()
	var old_site: WeakRef = weakref(x.site)
	assert(x.b3.cancel_c4b(x.site, x.builder, x.b2.receipt_id))
	assert(x.job.state == ConstructionJob.State.CANCELLED and x.scheduler.get_active_count() == 0 and not x.scheduler.has_drone_binding(x.builder))
	assert(not x.builder.advance_flight(0.1) and not x.builder.c4b_retire(x.b3, x.job))
	await _deleted(old_site)
	for i: int in range(80):
		if x.b3.phase == &"c4b_retired":
			break
		var before: Vector3 = x.builder.global_position
		var result: StringName = x.b3.step_c4b(0.5)
		assert(result in [&"terminal_return", &"handed_back"], "terminal %s" % result)
		assert(x.builder.global_position.distance_to(before) <= 1.00003)
	assert(x.b3.phase == &"c4b_retired" and x.builder.c4b_is_retired())
	assert(x.b3.step_c4b(0.1) == &"rejected")
	await _finish_c3(x)
	assert(is_equal_approx(x.job.get_progress(), x.cancel_progress) and not is_instance_valid(x.b3.completed_building))

func _checks() -> void:
	print("START C5P-B2c runtime: 10 labeled sections")
	assert(_fixture(true, true, true, true, true, true, false, true).is_empty())
	var x := _runtime_fixture()
	x.b2.enable_c5p_construction_ticks = false
	assert(x.b2.c5p_construction_ticks())
	assert(not x.builder.advance_flight(0.5))
	assert(not x.builder.c4_begin_parking(x.b3, x.site))
	assert(not x.job.set_availability(true, true, true))
	assert(not x.job.c5p_grant_builder_slot(x.scheduler))
	assert(not x.job.c5p_advance_builder(x.b3, 0.5))
	assert(x.b3.step_c4a(0.0) == &"rejected" and x.b3.step_c4a(1.1) == &"rejected")
	_preserved(x, 0.0)
	assert(x.builder.global_position.is_equal_approx(x.right))
	print("PASS A: execution latch, direct calls and invalid delta remain guarded")

	assert(_tick(x) == &"flight")
	_preserved(x, 0.0)
	_arrive(x)
	_preserved(x, 0.0)
	assert(_tick(x, 0.5) == &"work")
	var progress: float = x.job.get_progress()
	assert(is_equal_approx(progress, 0.5 / PRESS.construction_seconds))
	x.job.advance(0.5)
	assert(not x.job.c5p_advance_builder(x.b3, 0.5) and not x.job.set_availability(true, true, true))
	_preserved(x, progress)
	print("PASS B: bounded flight, physical admission and exactly one controlled work tick")

	x.hub.set_service_enabled(false)
	assert(x.scheduler.reconcile() == 0 and x.scheduler.get_active_count() == 0 and x.job.state == ConstructionJob.State.PAUSED)
	assert(_tick(x) == &"parking_started")
	_preserved(x, progress)
	assert(x.scheduler.has_drone_binding(x.builder))
	_park(x, progress)
	assert(_tick(x) == &"blackout_wait")
	_preserved(x, progress)
	x.hub.set_service_enabled(true)
	assert(_tick(x) == &"resumed_flight")
	_arrive(x)
	_preserved(x, progress)
	assert(_tick(x) == &"work" and x.job.get_progress() > progress)
	print("PASS C: active service blackout, slot release, same custody and binding, docked wait and resumed work")
	x.scope.free()

	x = _runtime_fixture()
	assert(x.hub.set_generator_enabled(false))
	assert(_tick(x) == &"parking_started" and x.b3.phase == &"c4_parked")
	assert(_tick(x) == &"blackout_wait")
	assert(x.hub.set_generator_enabled(true))
	assert(_tick(x) == &"resumed_flight")
	for i: int in range(3):
		assert(_tick(x) == &"flight")
	assert(x.hub.set_generator_enabled(false))
	assert(_tick(x) == &"parking_started" and x.b3.phase == &"c4_parking")
	assert(x.hub.set_generator_enabled(true))
	assert(_tick(x, 0.25) == &"parking" and x.b3.phase == &"c4_parking")
	assert(not x.builder.c4_begin_resume(x.b3, x.site))
	_park(x, 0.0)
	assert(_tick(x) == &"resumed_flight")
	_arrive(x)
	assert(x.job.get_progress() == 0.0 and x.scheduler.has_drone_binding(x.builder))
	print("PASS D: pre-departure and midflight outage; restoration must finish docking before first admission")

	assert(_tick(x) == &"work")
	progress = x.job.get_progress()
	assert(x.network.unlink_nodes(x.hub.get_power_node(), x.pole.get_power_node()))
	assert(_tick(x) == &"parking_started")
	_park(x, progress)
	assert(_tick(x) == &"blackout_wait")
	assert(x.network.link_nodes(x.hub.get_power_node(), x.pole.get_power_node()))
	x.hub.rated_generation = 6
	x.hub.refresh_power_state()
	assert(_tick(x) == &"blackout_wait")
	x.hub.rated_generation = 12
	x.hub.refresh_power_state()
	x.power._requests[0]["demand"] = 6
	assert(_tick(x) == &"blackout_wait")
	x.power._requests[0]["demand"] = 7
	assert(_tick(x) == &"resumed_flight")
	_arrive(x)
	_preserved(x, progress)
	print("PASS E: topology loss, insufficient generation, wrong demand and repeated resume preserve exact progress")
	x.scope.free()

	x = _runtime_fixture()
	_arrive(x)
	assert(_tick(x) == &"work")
	progress = x.job.get_progress()
	var before: Vector3 = x.builder.global_position
	x.hub.position += Vector3.RIGHT
	assert(x.b3.step_c4a(0.5) == &"rejected" and x.b3.phase == &"c5p_runtime_quarantine")
	assert(x.builder.global_position == before and x.scheduler.get_active_count() == 0 and x.job.state == ConstructionJob.State.PAUSED)
	_preserved(x, progress)
	x.scope.free()
	x = _runtime_fixture()
	assert(_tick(x) == &"flight")
	before = x.builder.global_position
	var token: RefCounted = x.builder._charging_token
	x.builder._charging_token = RefCounted.new()
	assert(x.b3.step_c4a(0.5) == &"rejected" and x.builder.global_position == before)
	x.builder._charging_token = token
	_preserved(x, 0.0)
	x.scope.free()
	print("PASS F: moved hub and wrong dock token fail closed without teleport or custody mutation")

	x = _runtime_fixture()
	_arrive(x)
	var old_site: WeakRef = weakref(x.site)
	for i: int in range(40):
		if x.b3.phase == &"c4_complete_return":
			break
		_tick(x, 1.0)
	assert(x.job.state == ConstructionJob.State.COMPLETE and x.b3.phase == &"c4_complete_return")
	assert(x.escrow.held_count() == 0 and x.stock.get_amount(INGOT) == 10 and is_instance_valid(x.b3.completed_building))
	assert(not x.escrow.commit_built(x.b3.escrow_id))
	x.hub.set_service_enabled(false)
	await _deleted(old_site)
	for i: int in range(40):
		if x.b3.phase == &"c4_complete":
			break
		_tick(x)
	assert(x.b3.phase == &"c4_complete" and x.builder.global_position.is_equal_approx(x.right) and x.builder.get_flight_state() == Flight.DOCKED)
	assert(x.scheduler.get_active_count() == 0 and not x.scheduler.has_drone_binding(x.builder) and x.stock.get_amount(INGOT) == 10 and x.escrow.held_count() == 0)
	assert(x.b3.step_c4a(0.5) == &"rejected")
	x.scope.free()
	print("PASS G: genuine completion, one escrow commit and physical service-off return after actual site deletion")

	x = _runtime_fixture()
	assert(_tick(x) == &"flight")
	x.hub.set_service_enabled(false)
	await _cancel_runtime(x)
	x.scope.free()
	print("PASS H: outbound service-off cancellation, actual freed-site handback and physical recovery")

	x = _runtime_fixture()
	_arrive(x)
	assert(_tick(x) == &"work")
	x.hub.set_service_enabled(false)
	await _cancel_runtime(x)
	x.scope.free()
	print("PASS I: constructing cancellation preserves elapsed work, revokes slot and restores original five ingots")

	x = _runtime_fixture()
	for i: int in range(3):
		_tick(x)
	x.hub.set_service_enabled(false)
	assert(_tick(x) == &"parking_started")
	await _cancel_runtime(x)
	x.scope.free()
	x = _runtime_fixture()
	assert(x.hub.set_generator_enabled(false))
	assert(_tick(x) == &"parking_started" and x.b3.phase == &"c4_parked")
	x.hub.set_service_enabled(false)
	await _cancel_runtime(x)
	x.scope.free()
	print("PASS J: parking and parked cancellation win over restoration and recover once")
	print("C5P-B2c RUNTIME PASSED: 10/10 labeled sections")
