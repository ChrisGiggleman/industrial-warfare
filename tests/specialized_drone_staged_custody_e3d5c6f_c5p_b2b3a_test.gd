extends Node3D
const SCOPE := preload("res://scenes/core/playable_specialized_drones_e3d5c6f.tscn")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const Flight = PrototypeConstructionWorkerDrone.FlightState

func _ready() -> void:
	call_deferred("_checks")

func _fixture(automated: bool = true, power_mode: bool = true, suspend_mode: bool = true, loaded_mode: bool = true, staged_mode: bool = true) -> Dictionary:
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
	if (loaded_mode and not (automated and power_mode and suspend_mode)) or (staged_mode and not (loaded_mode and automated and power_mode and suspend_mode)):
		assert(not b2.configure_b2(site, storage, staging, port, dock))
		assert(not b2.c5p_loaded_mode() and not b2.c5p_staged_mode() and not logistics._c5p_loaded_latched)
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

func _setup(staged_mode: bool = true) -> Dictionary:
	var x := _fixture(true, true, true, true, staged_mode)
	_enable(x)
	var pole := POLE.instantiate() as PrototypePowerStructure
	x.scope.add_child(pole)
	pole.position = Vector3(8, 0, 0)
	x.pole = pole
	x.network = x.scope.get_node("PowerNetwork")
	x.power = x.scope.get_node("PowerAllocator")
	assert(x.b2.configure_c5p_power(pole))
	return x

func _conserved(x: Dictionary) -> void:
	var held: int = int(x.escrow.held_materials(x.b2._c3_escrow_id).get(INGOT, 0))
	assert(x.stock.get_amount(INGOT) + x.drone.cargo_amount() + x.buffer.get_amount(INGOT) + held == 15)
	assert(x.supplier.reservation_count() == 0 and x.scheduler.get_active_count() == 0 and x.builder.cargo_amount() == 0)
	assert(not x.builder.enable_isolated_drone and x.builder.get_flight_state() == Flight.IDLE)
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

func _ready_recovery(x: Dictionary) -> void:
	for i: int in range(400):
		if x.drone.get_flight_state() == Flight.IDLE:
			break
		var action: StringName = x.b2.step_c3(0.1)
		assert(action not in [&"rejected", &"source_quarantined", &"blocked", &"energy_wait"], "C3 ready recovery: %s" % action)
		_conserved(x)
		await get_tree().process_frame
	assert(x.drone.get_flight_state() == Flight.IDLE)

func _finish_c3(x: Dictionary, trace: bool = false) -> void:
	var last_action: StringName = &""
	for i: int in range(400):
		if x.b2.phase == &"c3_complete":
			break
		if trace and i == 0:
			print("TRACE F recovery before first tick: phase=", x.b2.phase, " flight=", x.drone.get_flight_state(), " identity=", x.b2._c5p_c3_identity(x.drone))
		var action: StringName = x.b2.step_c3(0.1)
		if trace and (action != last_action or i % 10 == 0):
			print("TRACE F recovery tick=", i, " action=", action, " phase=", x.b2.phase, " flight=", x.drone.get_flight_state(), " position=", x.drone.global_position, " stock=", x.stock.get_amount(INGOT), " buffer=", x.buffer.get_total_amount(), " cargo=", x.drone.cargo_amount(), " escrow=", x.escrow.held_count())
		last_action = action
		assert(action not in [&"rejected", &"blocked", &"source_quarantined", &"destination_wait", &"energy_wait", &"dock_wait", &"escrow_wait"], "C3 recovery: %s, phase %s, state %s" % [action, x.b2.phase, x.drone.get_flight_state()])
		_conserved(x)
		await get_tree().process_frame
	assert(x.b2.phase == &"c3_complete" and x.drone.get_flight_state() == Flight.IDLE)
	assert(x.stock.get_amount(INGOT) == 15 and x.buffer.get_total_amount() == 0 and x.drone.cargo_amount() == 0)
	assert(x.escrow.held_count() == 0 and x.stock.get_reserved_return_space() == 0)
	assert(x.b2._c3_transport.recovered_amount(x.b2._c3_ticket) == 5)
	assert(x.drone.global_position.is_equal_approx(x.home))
	assert(x.b2.step_c3(0.1) == &"rejected" and not x.b2._c3_transport.begin(x.b2._c3_ticket))

func _finish_c2(x: Dictionary) -> void:
	for i: int in range(80):
		if x.b2.phase == &"c2_complete":
			break
		var action: StringName = x.b2.step_c2(0.5)
		assert(action in [&"recovery", &"recovery_wait", &"complete"], "C2 recovery: %s, diagnostic %s" % [action, x.b2.c5p_loaded_diagnostic])
		_conserved(x)
		await get_tree().process_frame
	assert(x.b2.phase == &"c2_complete" and x.drone.get_flight_state() == Flight.IDLE)
	assert(x.stock.get_amount(INGOT) == 15 and x.drone.cargo_amount() == 0 and x.buffer.get_total_amount() == 0)
	assert(x.b2._c1_returns.reservation_count() == 0 and x.drone.global_position.is_equal_approx(x.home))

func _checks() -> void:
	assert(_fixture(true, true, true, false, true).is_empty())
	assert(_fixture(true, true, false, false, true).is_empty())
	var x := _setup(false)
	assert(not x.b2.c5p_staged_mode())
	_deliver(x)
	assert(x.b2.c3_reserve_escrow())
	x.scope.free()
	var main := (load("res://scenes/core/main.tscn") as PackedScene).instantiate()
	assert(main.get_node_or_null("B2LogisticsController") == null)
	main.free()
	print("PASS A: prerequisite rejection, loaded-only legacy behavior and Main opt-out")

	x = _setup()
	_deliver(x)
	x.hub.set_service_enabled(false)
	assert(x.b2.c5p_staged_mode() and not x.b2.c5p_power_snapshot().forecast_available)
	assert(x.escrow.reserve(x.site, x.buffer, {INGOT: 5}) == 0)
	assert(x.contracts.seal_handoff(x.b2.lease_id, x.escrow) == 0)
	assert(x.b2._c3_audit.capture_site(x.site, x.staging, x.port) == 0)
	assert(not x.b2._c3_reserve_escrow_impl())
	assert(x.b2.c3_reserve_escrow())
	var receipt: int = x.b2.receipt_id
	var id: int = x.b2._c3_escrow_id
	assert(receipt == x.b2.lease_id and x.contracts.receipt_valid(receipt))
	assert(x.escrow.held_materials(id) == {INGOT: 5} and x.buffer.get_total_amount() == 0)
	assert(not x.b2.c3_reserve_escrow() and not x.escrow.recover_to(id))
	assert(x.b2._c3_escrow_id == id and x.b2.receipt_id == receipt)
	assert(not x.drone.begin_specialized_logistics_return(x.contracts, receipt, x.escrow))
	assert(x.b2.c3_begin_empty_return())
	var before: Vector3 = x.drone.global_position
	assert(not x.drone.advance_flight(0.1) and x.drone.global_position == before)
	assert(x.b2._step_c3_impl(0.1) == &"rejected")
	_dock(x)
	assert(x.contracts.receipt_valid(receipt) and x.escrow.held_materials(id) == {INGOT: 5})
	assert(not x.contracts.claim_builder(receipt, x.builder))
	assert(not x.b2.c4_transfer_to_builder(x.scope.get_node("B3BuilderController")))
	_conserved(x)
	print("PASS B: offline escrow once, physical empty docking and closed builder boundary")
	x.scope.free()

	x = _setup()
	_deliver(x)
	assert(x.hub.set_generator_enabled(false))
	var original: WeakRef = weakref(x.site)
	_cancel_c3(x)
	await _deleted(original)
	assert(x.b2._c3_audit.observe(x.b2._c3_ticket).status == &"ready_read_only")
	assert(not x.b2._c3_transport.begin(x.b2._c3_ticket))
	await _finish_c3(x)
	print("PASS C: unsealed staged cancellation survives actual site deletion")
	x.scope.free()

	x = _setup()
	_deliver(x)
	assert(x.b2.c3_reserve_escrow())
	x.hub.set_service_enabled(false)
	original = weakref(x.site)
	_cancel_c3(x)
	await _deleted(original)
	assert(x.buffer.get_amount(INGOT) == 5 and x.escrow.held_count() == 0)
	assert(not x.contracts.receipt_valid(x.b2.receipt_id))
	await _finish_c3(x)
	print("PASS D: escrow refunds original buffer after cancellation, then physical recovery")
	x.scope.free()

	x = _setup()
	_deliver(x)
	assert(x.b2.c3_reserve_escrow())
	x.buffer.max_capacity = 4
	original = weakref(x.site)
	_cancel_c3(x)
	await _deleted(original)
	assert(x.escrow.held_count() == 1 and x.buffer.get_total_amount() == 0)
	assert(not x.escrow.recover_to(x.b2._c3_escrow_id, x.stock))
	for i: int in range(120):
		if x.b2.step_c3(0.1) == &"escrow_wait":
			break
		_conserved(x)
		await get_tree().process_frame
	assert(x.b2.step_c3(0.1) == &"escrow_wait")
	x.buffer.max_capacity = 5
	assert(x.b2.step_c3(0.1) == &"escrow_settled")
	await _finish_c3(x)
	print("PASS E: blocked escrow retains exact bill and rejects alternate refund")
	print("TRACE F: before E fixture teardown")
	x.scope.free()
	print("TRACE F: E fixture freed; starting setup")

	x = _setup()
	print("TRACE F: setup complete")
	_deliver(x)
	print("TRACE F: delivered; stock=", x.stock.get_amount(INGOT), " buffer=", x.buffer.get_total_amount())
	assert(x.b2.c3_reserve_escrow() and x.b2.c3_begin_empty_return())
	print("TRACE F: escrow sealed; empty return started")
	assert(x.b2.step_c3(0.1) == &"empty_return")
	print("TRACE F: first return step complete; position=", x.drone.global_position)
	x.hub.set_service_enabled(false)
	print("TRACE F: hub service disabled")
	original = weakref(x.site)
	_cancel_c3(x)
	print("TRACE F: cancelled; phase=", x.b2.phase, " ticket=", x.b2._c3_ticket, " flight=", x.drone.get_flight_state())
	await _deleted(original)
	print("TRACE F: original site freed; starting terminal recovery")
	await _finish_c3(x, true)
	print("PASS F: cancellation during empty return survives deletion")
	x.scope.free()

	x = _setup()
	_deliver(x)
	assert(x.b2.c3_reserve_escrow() and x.b2.c3_begin_empty_return())
	_dock(x)
	original = weakref(x.site)
	assert(x.hub.set_generator_enabled(false) and x.hub.set_generator_enabled(true))
	_cancel_c3(x)
	await _deleted(original)
	await _finish_c3(x)
	print("PASS G: docked cancellation wins over restoration")
	x.scope.free()

	x = _setup()
	_deliver(x)
	x.hub.set_service_enabled(false)
	original = weakref(x.site)
	_cancel_c3(x)
	await _deleted(original)
	await _ready_recovery(x)
	x.stock.max_capacity = 10
	assert(x.b2.step_c3(0.1) == &"destination_wait")
	assert(x.stock.get_reserved_return_space() == 0 and x.buffer.get_amount(INGOT) == 5)
	x.stock.max_capacity = 20
	assert(x.b2.step_c3(0.1) == &"recovery_started")
	assert(x.stock.get_reserved_return_space() == 5)
	assert(x.b2._c3_transport.tick(0.1).action == &"blocked")
	for i: int in range(40):
		if x.drone.get_flight_state() == Flight.STAGED_AT_SITE:
			break
		assert(x.b2.step_c3(0.1) == &"site_flight")
		assert(x.buffer.get_amount(INGOT) == 5)
		await get_tree().process_frame
	assert(x.drone.global_position.is_equal_approx(x.port.global_position))
	assert(x.b2.step_c3(0.1) == &"collected")
	assert(x.drone.cargo_amount() == 5 and x.buffer.get_total_amount() == 0)
	assert(not x.drone._staged_begin_return(x.b2._c3_transport, RefCounted.new(), x.dock, INGOT, 5))
	assert(not x.drone._staged_begin_return(x.b2._c3_transport, x.b2._c3_transport._token, x.dock, INGOT, 5))
	x.dock.allow_returns = false
	assert(x.b2.step_c3(0.1) == &"destination_wait")
	assert(x.drone.cargo_amount() == 5 and x.stock.get_reserved_return_space() == 5)
	x.dock.allow_returns = true
	var revision: int = x.stock.get_mutation_revision()
	await _finish_c3(x)
	assert(x.stock.get_mutation_revision() == revision + 1)
	print("PASS H: capacity wait, guarded real pickup, loaded service-off recovery and exact deposit")
	x.scope.free()

	x = _setup()
	_load(x)
	assert(x.hub.set_generator_enabled(false))
	original = weakref(x.site)
	assert(x.b2.cancel_c2(x.site, x.drone, x.b2.lease_id))
	assert(x.b2._c5p_loaded_identity(x.drone, true))
	await _deleted(original)
	assert(x.b2._c5p_loaded_identity(x.drone, true))
	await _finish_c2(x)
	print("PASS I: original C2 cancellation proof survives freed site before first recovery tick")
	x.scope.free()

	x = _setup()
	_load(x)
	x.hub.set_service_enabled(false)
	assert(x.b2.step_c2(0.5) == &"loaded_suspended")
	for i: int in range(30):
		if x.b2.phase == &"c5p_loaded_parked":
			break
		assert(x.b2.step_c2(0.5) == &"loaded_return")
	assert(x.b2.phase == &"c5p_loaded_parked")
	original = weakref(x.site)
	assert(x.b2.cancel_c2(x.site, x.drone, x.b2.lease_id))
	await _deleted(original)
	await _finish_c2(x)
	print("PASS J: parked C2 cancellation survives deletion and service outage")
	x.scope.free()

	x = _setup()
	_load(x)
	original = weakref(x.site)
	x.site.queue_free()
	await _deleted(original)
	assert(x.job.state != ConstructionJob.State.CANCELLED and x.b2._c5p_terminal_proof.is_empty())
	before = x.drone.global_position
	assert(x.b2.step_c2(0.5) == &"rejected" and not x.drone._wait_for_recovery())
	assert(x.drone.global_position == before and x.drone.cargo_amount() == 5 and x.stock.get_amount(INGOT) == 10)
	print("PASS K: nonterminal site loss is not cancellation proof")
	x.scope.free()

	x = _setup()
	_deliver(x)
	original = weakref(x.site)
	_cancel_c3(x)
	await _deleted(original)
	await _ready_recovery(x)
	var hover: Vector3 = x.port.global_position
	x.port.global_position += Vector3.RIGHT
	assert(x.b2.step_c3(0.1) == &"rejected")
	assert(x.buffer.get_amount(INGOT) == 5)
	x.port.global_position = hover
	assert(x.b2.step_c3(0.1) == &"recovery_started")
	before = x.drone.global_position
	x.scope.set_meta("e3d5c6f_single_tick_owner", weakref(x.scope.get_node("B3BuilderController")))
	assert(x.b2.step_c3(0.1) == &"rejected")
	x.scope.set_meta("e3d5c6f_single_tick_owner", weakref(x.b2))
	x.hub.position += Vector3.RIGHT
	assert(x.b2.step_c3(0.1) == &"energy_wait" and x.drone.global_position == before)
	x.hub.position -= Vector3.RIGHT
	var health := x.hub.get_health() as BuildingHealthComponent
	assert(health.take_damage(health.current_health) > 0)
	x.hub.refresh_power_state()
	assert(x.b2.step_c3(0.1) == &"energy_wait" and x.drone.global_position == before)
	_conserved(x)
	print("PASS L: original receiver, wrong owner, moved and destroyed hub fail closed")
	x.scope.free()

	x = _setup()
	_deliver(x)
	assert(x.b2.c3_reserve_escrow() and x.b2.c3_begin_empty_return())
	_dock(x)
	var builder_controller := x.scope.get_node("B3BuilderController") as SpecializedDroneBuilderE3d5c6fB3
	builder_controller.enable_b3_builder = true
	builder_controller.enable_c4a_blackout = true
	assert(builder_controller.configure_c4a(x.pole))
	assert(not builder_controller.start_c4a() and x.b2.phase == &"c3_docked")
	x.hub.set_service_enabled(false)
	original = weakref(x.site)
	_cancel_c3(x)
	await _deleted(original)
	await _finish_c3(x)
	print("PASS M: configured inert builder cannot take custody; cancellation remains B2-owned")
	x.scope.free()

	print("E3d5c6f C5P-B2b-3A: 13/13 labeled sections passed")
