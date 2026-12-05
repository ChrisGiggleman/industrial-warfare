extends Node3D
const SCOPE := preload("res://scenes/core/playable_specialized_drones_e3d5c6f.tscn")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const Flight = PrototypeConstructionWorkerDrone.FlightState

func _ready() -> void:
	call_deferred("_checks")

func _fixture(automated: bool = true, power_mode: bool = true, suspend_mode: bool = true, loaded_mode: bool = true) -> Dictionary:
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
	if loaded_mode and not (automated and power_mode and suspend_mode):
		assert(not b2.configure_b2(site, storage, staging, port, dock))
		assert(not b2.c5p_loaded_mode() and not logistics._c5p_loaded_latched)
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

func _setup(loaded_mode: bool = true) -> Dictionary:
	var x := _fixture(true, true, true, loaded_mode)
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
	assert(x.stock.get_amount(INGOT) + x.drone.cargo_amount() + x.buffer.get_amount(INGOT) == 15)
	assert(x.supplier.reservation_count() == 0 and x.escrow.held_count() == 0 and x.scheduler.get_active_count() == 0)

func _park_loaded(x: Dictionary) -> void:
	for i: int in range(30):
		if x.b2.phase == &"c5p_loaded_parked":
			break
		var before: Vector3 = x.drone.global_position
		assert(x.b2.step_c2(0.5) == &"loaded_return")
		assert(x.drone.global_position.distance_to(before) <= 1.00001)
	assert(x.b2.phase == &"c5p_loaded_parked" and x.drone.get_flight_state() == Flight.C5P_LOADED_PARKED)
	assert(x.drone.global_position.is_equal_approx(x.home) and x.drone.cargo_amount() == 5)
	assert(x.b2._c1_returns.reservation_count() == 0)
	_conserved(x)

func _arrival(x: Dictionary) -> void:
	for i: int in range(30):
		if x.b2.phase == &"c2_at_delivery":
			break
		assert(x.b2.step_c2(0.5) == &"delivery")
	assert(x.b2.phase == &"c2_at_delivery" and x.drone.get_flight_state() == Flight.AT_DELIVERY)

func _recover(x: Dictionary, section: String) -> void:
	for i: int in range(60):
		if x.b2.phase == &"c2_complete":
			break
		var phase_before: StringName = x.b2.phase
		var flight_before: int = x.drone.get_flight_state()
		var outcome: StringName = x.b2.step_c2(0.5)
		var accepted: bool = outcome in [&"recovery", &"recovery_wait", &"complete"]
		if not accepted:
			print("RECOVERY DEBUG section=", section, " tick=", i, " outcome=", outcome, " phase=", phase_before, " -> ", x.b2.phase, " flight=", flight_before, " -> ", x.drone.get_flight_state(), " diagnostic=", x.b2.c5p_loaded_diagnostic)
			print("RECOVERY DEBUG authorized=", x.b2._c2_authorized(), " terminal_identity=", x.b2._c5p_loaded_identity(x.drone, true), " revoked_lease=", x.contracts.c2_logistics_lease_matches(x.b2.lease_id, x.job, x.drone, true), " job_state=", x.job.state, " stock=", x.stock.get_amount(INGOT), " cargo=", x.drone.cargo_amount(), " return_claims=", x.b2._c1_returns.reservation_count(), " supplier_claims=", x.supplier.reservation_count())
		assert(accepted, "C5P-B2b-2 section %s recovery tick %d returned %s; see RECOVERY DEBUG in Output" % [section, i, outcome])
		_conserved(x)
	assert(x.b2.phase == &"c2_complete" and x.drone.get_flight_state() == Flight.IDLE)
	assert(x.stock.get_amount(INGOT) == 15 and x.drone.cargo_amount() == 0 and x.buffer.get_total_amount() == 0)
	assert(x.b2._c1_returns.reservation_count() == 0 and x.drone.global_position.is_equal_approx(x.home))
	assert(x.contracts.c2_logistics_lease_matches(x.b2.lease_id, x.job, x.drone, true))
	assert(not x.b2.c2_begin_delivery() and not x.b2.c3_unload())

func _checks() -> void:
	var x := _setup()
	_load(x)
	var lease: int = x.b2.lease_id
	var revision: int = x.stock.get_mutation_revision()
	assert(x.drone._delivery_buffer.get_ref() == x.buffer and x.drone._delivery_registry.get_ref() == x.scope.get_node("StagingRegistry"))
	assert(not x.drone.begin_delivery(x.site, x.scope.get_node("StagingRegistry"), x.escrow))
	assert(x.hub.set_generator_enabled(false))
	assert(not x.b2.c2_begin_delivery() and x.b2.phase == &"c5p_loaded_return")
	_park_loaded(x)
	assert(x.b2.step_c2(0.5) == &"loaded_wait" and x.b2.lease_id == lease)
	assert(x.stock.get_mutation_revision() == revision)
	print("PASS A: pickup pins receiver, outage retains original cargo and lease")
	assert(x.hub.set_generator_enabled(true))
	assert(x.b2.step_c2(0.5) == &"loaded_resume")
	assert(x.b2.step_c2(1.0) == &"delivery")
	assert(not x.drone.advance_delivery(0.1))
	assert(not x.drone.c5p_resume_loaded(x.b2))
	var before: Vector3 = x.drone.global_position
	x.hub.set_service_enabled(false)
	assert(x.b2.step_c2(0.1) == &"loaded_suspended" and x.drone.global_position == before)
	assert(not x.drone.c5p_step_loaded_return(x.b2, 0.5))
	assert(x.b2.step_c2(0.25) == &"loaded_return")
	assert(x.drone.global_position.distance_to(before) <= 0.50001)
	x.hub.set_service_enabled(true)
	assert(x.b2.phase == &"c5p_loaded_return" and not x.b2.c2_begin_delivery())
	_park_loaded(x)
	assert(x.b2.step_c2(0.1) == &"loaded_resume")
	print("PASS B: service outage and restore mid-return finish physical parking")
	_arrival(x)
	assert(x.hub.set_generator_enabled(false))
	assert(not x.drone.unload_delivery() and not x.b2.c3_unload())
	assert(x.buffer.get_total_amount() == 0)
	_park_loaded(x)
	print("PASS C: arrival outage cannot unload")
	assert(x.hub.set_generator_enabled(true))
	x.buffer.max_capacity = 4
	assert(x.b2.step_c2(0.5) == &"loaded_wait" and x.b2.c5p_loaded_diagnostic == &"receiver_wait")
	x.buffer.max_capacity = 5
	assert(x.b2.step_c2(0.5) == &"loaded_resume")
	_arrival(x)
	assert(x.b2.c3_unload() and x.b2.phase == &"c3_staged")
	assert(x.b2.lease_id == lease and x.contracts.lease_count() == 1)
	assert(x.stock.get_mutation_revision() == revision and x.buffer.get_amount(INGOT) == 5 and x.drone.cargo_amount() == 0)
	assert(not x.b2.c3_unload())
	_conserved(x)
	print("PASS D: capacity wait and repeated outages deliver same cargo once")
	x.scope.free()

	x = _setup()
	_load(x)
	assert(x.b2.c2_begin_delivery() and x.b2.step_c2(0.5) == &"delivery")
	assert(x.network.unlink_nodes(x.hub.get_power_node(), x.pole.get_power_node()))
	assert(x.b2.step_c2(0.5) == &"loaded_suspended")
	_park_loaded(x)
	assert(x.b2.step_c2(0.5) == &"loaded_wait")
	assert(x.network.link_nodes(x.hub.get_power_node(), x.pole.get_power_node()))
	x.hub.rated_generation = 6
	x.hub.refresh_power_state()
	assert(x.b2.step_c2(0.5) == &"loaded_wait" and x.b2.c5p_loaded_diagnostic == &"insufficient_supply")
	x.hub.rated_generation = 12
	x.hub.refresh_power_state()
	assert(x.b2.step_c2(0.5) == &"loaded_resume")
	print("PASS E: site coverage and finite generation gate delivery")
	x.scope.free()

	x = _setup()
	_load(x)
	assert(x.hub.set_generator_enabled(false) and x.b2.step_c2(0.1) == &"loaded_suspended")
	before = x.drone.global_position
	assert(x.b2.step_c2(0.0) == &"rejected" and x.b2.step_c2(2.0) == &"rejected")
	x.scope.set_meta("e3d5c6f_single_tick_owner", weakref(x.scope.get_node("B3BuilderController")))
	assert(x.b2.step_c2(0.5) == &"rejected" and x.drone.global_position == before)
	x.scope.set_meta("e3d5c6f_single_tick_owner", weakref(x.b2))
	x.hub.position += Vector3(1, 0, 0)
	assert(x.b2.step_c2(0.5) == &"rejected" and x.drone.global_position == before)
	x.hub.position -= Vector3(1, 0, 0)
	_park_loaded(x)
	print("PASS F: invalid delta, owner, moved hub and direct motion rejected")
	x.scope.free()

	x = _setup()
	_load(x)
	x.power.free()
	assert(x.b2.step_c2(0.5) == &"loaded_suspended")
	_park_loaded(x)
	assert(x.b2.step_c2(0.5) == &"loaded_wait" and x.b2.c5p_loaded_diagnostic == &"invalid_authority")
	print("PASS G: lost power authority permits loaded return, not resume")
	x.scope.free()

	x = _setup()
	_load(x)
	assert(x.hub.set_generator_enabled(false) and x.b2.step_c2(0.5) == &"loaded_suspended")
	_park_loaded(x)
	var original_port := x.port as BlueprintConstructionStagingInputPort
	x.b2._c3_port = null
	assert(x.hub.set_generator_enabled(true))
	assert(x.b2.step_c2(0.5) == &"rejected" and not x.drone._wait_for_recovery())
	assert(x.drone.cargo_amount() == 5 and x.stock.get_amount(INGOT) == 10)
	assert(not x.b2.cancel_c2(x.site, x.builder, x.b2.lease_id))
	x.b2._c3_port = original_port
	assert(x.b2.step_c2(0.5) == &"loaded_resume")
	print("PASS H: original receiver identity cannot be substituted")
	x.scope.free()

	x = _setup()
	_load(x)
	assert(x.hub.set_generator_enabled(false))
	assert(x.b2.cancel_c2(x.site, x.drone, x.b2.lease_id))
	assert(x.site.is_queued_for_deletion() and x.site.is_inside_tree())
	assert(x.b2.phase == &"c2_cancelled" and x.b2._c5p_loaded_identity(x.drone, true))
	assert(not x.b2._c5p_loaded_identity(x.drone))
	assert(not x.b2._c1_returns.advance_cancelled_recovery(x.drone, 0.5))
	_recover(x, "I")
	print("PASS I: immediate loaded cancellation recovers during outage")
	x.scope.free()

	x = _setup()
	_load(x)
	x.hub.set_service_enabled(false)
	assert(x.b2.step_c2(0.5) == &"loaded_suspended")
	before = x.drone.global_position
	assert(x.b2.cancel_c2(x.site, x.drone, x.b2.lease_id))
	assert(x.b2.step_c2(0.5) == &"recovery" and x.drone.global_position == before)
	_recover(x, "J")
	print("PASS J: cancellation redirects loaded return without extra hub trip")
	x.scope.free()

	x = _setup()
	_load(x)
	assert(x.hub.set_generator_enabled(false) and x.b2.step_c2(0.5) == &"loaded_suspended")
	_park_loaded(x)
	x.stock.max_capacity = 10
	assert(x.hub.set_generator_enabled(true))
	assert(x.b2.cancel_c2(x.site, x.drone, x.b2.lease_id))
	assert(x.hub.set_generator_enabled(false))
	assert(x.b2.step_c2(0.5) == &"recovery")
	assert(x.b2.step_c2(0.5) == &"recovery_wait")
	assert(x.drone.cargo_amount() == 5 and x.b2._c1_returns.reservation_count() == 0)
	x.stock.max_capacity = 20
	_recover(x, "K")
	print("PASS K: parked cancellation beats restoration, capacity wait preserves cargo")
	x.scope.free()

	x = _setup(false)
	_load(x)
	assert(not x.b2.c5p_loaded_mode() and not x.drone._c5p_loaded_latched)
	assert(x.hub.set_generator_enabled(false) and x.b2.c2_begin_delivery())
	assert(x.b2.step_c2(0.5) == &"delivery")
	x.scope.free()
	var main := (load("res://scenes/core/main.tscn") as PackedScene).instantiate()
	assert(main.get_node_or_null("B2LogisticsController") == null)
	main.free()
	print("PASS L: empty-only and Main opt-out unchanged")

	assert(_fixture(true, true, false, true).is_empty())
	assert(_fixture(true, false, false, true).is_empty())
	assert(_fixture(false, false, false, true).is_empty())
	print("PASS M: missing prerequisite flags reject configuration before mutation")

	x = _setup()
	_load(x)
	assert(x.b2.c2_begin_delivery() and x.b2.step_c2(0.5) == &"delivery")
	assert(x.hub.set_generator_enabled(false) and x.b2.step_c2(0.5) == &"loaded_suspended")
	before = x.drone.global_position
	var health := x.hub.get_health() as BuildingHealthComponent
	assert(health.take_damage(health.current_health) > 0 and not health.is_intact())
	x.hub.refresh_power_state()
	assert(x.b2.step_c2(0.5) == &"rejected" and x.drone.global_position == before)
	assert(x.drone.cargo_amount() == 5 and x.b2._c1_returns.reservation_count() == 0)
	_conserved(x)
	print("PASS N: destroyed hub blocks loaded motion without cargo loss")
	x.scope.free()

	x = _setup()
	_load(x)
	assert(x.b2.c2_begin_delivery())
	_arrival(x)
	assert(x.hub.set_generator_enabled(false))
	assert(x.b2.cancel_c2(x.site, x.drone, x.b2.lease_id))
	assert(not x.b2.c3_unload())
	_recover(x, "O")
	print("PASS O: cancellation at arrival recovers cargo without staging")
	x.scope.free()

	print("E3d5c6f C5P-B2b-2: 15/15 printed sections passed")
