extends Node3D
const SCOPE := preload("res://scenes/core/playable_specialized_drones_e3d5c6f.tscn")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const Flight = PrototypeConstructionWorkerDrone.FlightState

func _ready() -> void:
	call_deferred("_checks")

func _fixture(automated: bool = true, power_mode: bool = true, suspend_mode: bool = true, loaded_mode: bool = true, staged_mode: bool = true, handoff_mode: bool = true) -> Dictionary:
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
	if (loaded_mode and not (automated and power_mode and suspend_mode)) or (staged_mode and not (loaded_mode and automated and power_mode and suspend_mode)) or (handoff_mode and not staged_mode):
		assert(not b2.configure_b2(site, storage, staging, port, dock))
		assert(not b2.c5p_loaded_mode() and not b2.c5p_staged_mode() and not b2.c5p_handoff_mode() and not logistics._c5p_loaded_latched)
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

func _setup(handoff_mode: bool = true) -> Dictionary:
	var x := _fixture(true, true, true, true, true, handoff_mode)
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
	assert(x.job.get_progress() == 0.0)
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

func _delivered_docked(handoff: bool = true) -> Dictionary:
	var x := _setup(handoff)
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

func _checks() -> void:
	print("START C5P-B2b-3B: 11 labeled sections")
	assert(_fixture(true, true, true, true, false, true).is_empty())
	assert(_fixture(true, true, false, false, true, true).is_empty())
	var x := _delivered_docked(false)
	assert(not x.b2.c5p_handoff_mode())
	x.b2.enable_c5p_powered_handoff = true
	assert(not x.b2.c5p_handoff_mode())
	assert(x.b3.configure_c4a(x.pole) and not x.b3.start_c4a())
	_waiting(x)
	x.scope.free()
	var main := (load("res://scenes/core/main.tscn") as PackedScene).instantiate()
	assert(main.get_node_or_null("B2LogisticsController") == null)
	main.free()
	print("PASS A: prerequisites, latched 3A-only closed handoff and Main opt-out")

	x = _delivered_docked()
	assert(x.b2.c5p_handoff_mode())
	x.b2.enable_c5p_powered_handoff = false
	assert(x.b2.c5p_handoff_mode())
	_configure(x)
	assert(not x.b2.c4_transfer_to_builder(x.b3))
	assert(not x.contracts.claim_builder(x.b2.receipt_id, x.builder))
	assert(not x.builder.configure_c5p_automated(x.b3))
	assert(not x.b2._c1_charging.register_drone(x.builder))
	assert(not x.builder._bind_c5p_dock(x.b2._c1_charging, RefCounted.new(), x.right))
	assert(not x.builder.assign_to_site(x.site, x.right, 2.0, 2.0))
	assert(not x.builder.advance_flight(0.1))
	assert(not x.b2._c3_audit.capture_site(x.site, x.staging, x.port))
	_waiting(x)
	print("PASS B: direct admission bypasses denied and new mode remains latched")
	x.scope.free()

	x = _delivered_docked()
	assert(x.network.unlink_nodes(x.hub.get_power_node(), x.pole.get_power_node()))
	assert(not x.b3.configure_c4a(x.pole) and x.b3.phase == &"disabled")
	assert(x.coordinator._entries.is_empty() and x.power._requests.is_empty())
	_waiting(x)
	assert(x.network.link_nodes(x.hub.get_power_node(), x.pole.get_power_node()))
	assert(x.b2.c5p_power_snapshot().forecast_available and not x.b2.c5p_power_snapshot().actual_allocation_ready)
	_configure(x)
	assert(x.b3.c5p_handoff_status() == &"allocation_wait" and not x.b3.c4_admission_preflight(x.b2))
	assert(not x.b2.c4_transfer_to_builder(x.b3) and not x.b3.configure_c4a(x.pole))
	_waiting(x)
	print("PASS C: topology retry, inert demand registration and forecast-only preflight denial")
	x.scope.free()

	x = _delivered_docked()
	assert(x.hub.set_generator_enabled(false))
	_configure(x)
	for i: int in range(3):
		_deny(x, &"hub_offline")
	assert(x.hub.set_generator_enabled(true))
	x.hub.set_service_enabled(false)
	for i: int in range(3):
		_deny(x, &"hub_offline")
	x.hub.set_service_enabled(true)
	_admit(x)
	print("PASS D: generator and service blackout wait; restored power admits once")
	x.scope.free()

	x = _delivered_docked()
	_configure(x)
	assert(x.network.unlink_nodes(x.hub.get_power_node(), x.pole.get_power_node()))
	_deny(x, &"topology_invalid")
	assert(x.network.link_nodes(x.hub.get_power_node(), x.pole.get_power_node()))
	x.hub.rated_generation = 6
	x.hub.refresh_power_state()
	_deny(x, &"insufficient_supply")
	x.hub.rated_generation = 12
	x.hub.refresh_power_state()
	_admit(x)
	print("PASS E: disconnected grid and inadequate generation deny launch")
	x.scope.free()

	x = _delivered_docked()
	_configure(x)
	var receipt: int = x.b3.receipt_id
	x.b3.receipt_id = receipt + 1
	assert(not x.b3.start_c4a())
	x.b3.receipt_id = receipt
	var escrow_id: int = x.b3.escrow_id
	x.b3.escrow_id = escrow_id + 1
	assert(not x.b3.start_c4a())
	x.b3.escrow_id = escrow_id
	x.builder.position += Vector3.RIGHT
	assert(not x.b3.start_c4a())
	x.builder.position -= Vector3.RIGHT
	x.drone.position += Vector3.RIGHT
	assert(not x.b3.start_c4a())
	x.drone.position -= Vector3.RIGHT
	_waiting(x)
	var duplicate := SpecializedDronePowerAuthorizationC5PB2A.new()
	x.scope.add_child(duplicate)
	_deny(x, &"invalid_authority")
	duplicate.free()
	_admit(x)
	print("PASS F: wrong receipt, escrow, berths and duplicate authority fail closed")
	x.scope.free()

	x = _delivered_docked()
	_configure(x)
	assert(x.coordinator.reconcile() == 0)
	assert(x.b2.c5p_power_snapshot().actual_allocation_ready and x.power.get_allocated_units(x.site) == 7)
	assert(x.power._requests.size() == 1)
	x.power._requests[0]["demand"] = 6
	_deny(x, &"invalid_authority")
	x.power._requests[0]["demand"] = 7
	assert(x.hub.set_generator_enabled(false))
	assert(not x.b2.c5p_power_snapshot().actual_allocation_ready)
	_deny(x, &"hub_offline")
	assert(x.hub.set_generator_enabled(true))
	_admit(x)
	print("PASS G: mismatched demand and stale readiness cannot substitute for fresh actual power")
	x.scope.free()

	x = _delivered_docked()
	_configure(x)
	_admit(x)
	var ticket: int = x.b2._c3_ticket
	var before: Vector3 = x.builder.global_position
	assert(not x.b3.start_c4a() and not x.b2.c4_transfer_to_builder(x.b3))
	assert(not x.contracts.claim_builder(x.b2.receipt_id, x.builder) and not x.b2._c1_charging.register_drone(x.builder))
	assert(not x.builder.assign_to_site(x.site, x.right, 2.0, 2.0) and not x.builder.advance_flight(0.5))
	assert(x.b3.step_c4a(0.5) == &"rejected" and not x.builder.c4_begin_parking(x.b3, x.site))
	assert(not x.scheduler.bind_site_drone(x.site, x.builder))
	assert(x.builder.global_position == before and x.builder.get_flight_state() == Flight.OUTBOUND)
	assert(x.b2._c3_ticket == ticket and x.b2._c3_audit._records.size() == 1 and x.b2._c1_charging._entries.size() == 2 and x.scheduler.get_active_count() == 0 and x.job.get_progress() == 0.0)
	print("PASS H: one successful admission, replay denied and B2c movement/work blocked")
	x.scope.free()

	x = _delivered_docked()
	_configure(x)
	assert(x.hub.set_generator_enabled(false))
	_deny(x, &"hub_offline")
	assert(x.hub.set_generator_enabled(true))
	var original: WeakRef = weakref(x.site)
	_cancel_c3(x)
	assert(not x.b3.start_c4a())
	await _deleted(original)
	await _finish_c3(x)
	print("PASS I: pre-transfer cancellation wins over restoration; freed-site physical recovery")
	x.scope.free()

	x = _delivered_docked()
	_configure(x)
	_admit(x)
	ticket = x.b2._c3_ticket
	original = weakref(x.site)
	assert(x.b3.cancel_c4b(x.site, x.builder, x.b2.receipt_id))
	assert(x.job.state == ConstructionJob.State.CANCELLED and x.builder.get_flight_state() == Flight.DOCKED)
	await _deleted(original)
	assert(x.b3.step_c4b(0.1) == &"handed_back")
	assert(x.b3.phase == &"c4b_retired" and x.builder.c4b_is_retired() and x.b2.phase == &"c3_cancelled" and x.b2._c3_ticket == ticket)
	assert(x.b3.step_c4b(0.1) == &"rejected" and not x.b2.c4b_accept_handback(x.b3))
	await _finish_c3(x)
	assert(x.b2._c3_ticket == ticket and x.b2._c3_audit._records.size() == 1)
	print("PASS J: powered at-berth terminal retirement, single handback and freed-site physical recovery")
	x.scope.free()

	x = _delivered_docked()
	_configure(x)
	var health := x.hub.get_health() as BuildingHealthComponent
	assert(health.take_damage(health.current_health) > 0)
	x.hub.refresh_power_state()
	assert(not x.b3.start_c4a())
	assert(x.b2.phase == &"c3_docked" and x.b2._c3_ticket == 0 and x.escrow.held_count() == 1 and x.stock.get_amount(INGOT) == 10 and x.builder.get_flight_state() == Flight.IDLE)
	assert((x.scope.get_meta("e3d5c6f_single_tick_owner") as WeakRef).get_ref() == x.b2 and x.scheduler.get_active_count() == 0 and x.job.get_progress() == 0.0)
	print("PASS K: destroyed hub denies admission without changing custody")
	x.scope.free()

	print("E3d5c6f C5P-B2b-3B: 11/11 labeled sections passed")
