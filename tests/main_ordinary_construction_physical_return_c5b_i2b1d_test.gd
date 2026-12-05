extends Node3D

const WORLD := preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2b.tscn")
const MAIN := preload("res://scenes/core/main.tscn")
const I2A := preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2.tscn")
const I1 := preload("res://scenes/core/playable_main_construction_foundation_c5b_i1.tscn")
const AUTHORITY := preload("res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd")
const INTERACTION := preload("res://scripts/ui/main_ordinary_construction_interaction_c5b_i2b.gd")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const BELT := preload("res://data/buildings/conveyor_belt.tres")
const PLACE := Transform3D(Basis.IDENTITY, Vector3(-4.5, 0, 0.5))
const OTHER := Transform3D(Basis(Vector3.UP, PI / 2.0), Vector3(-5.5, 0, 0.5))
const CORNER_OUT := Transform3D(Basis.IDENTITY, Vector3(-6.5, 0, 0.5))
const INGOT := preload("res://data/items/test_ingot.tres")
var hub: PrototypePowerStructure
var stock: InventoryComponent
var dock: PrototypeDroneStorageDock
var reservations: MainConstructionReservationsC5BI2B
var logistics: MainConstructionLogisticsC5BI2B
var staging: MainConstructionStagingC5BI2B
var drone: PrototypeConstructionWorkerDrone
var builder: PrototypeConstructionWorkerDrone
var world: Node3D
var authority: MainOrdinaryConstructionAuthorityC5BI2B
var wi: MainOrdinaryConstructionInteractionC5BI2B
var passed: int = 0

func _ready() -> void:
	call_deferred("_checks")

func _frames(count: int = 3) -> void:
	for i: int in range(count):
		await get_tree().physics_frame
		await get_tree().process_frame

func _clear() -> void:
	if is_instance_valid(wi):
		wi._destroy_placement_ghost()
	if is_instance_valid(world):
		world.free()
	world = null
	wi = null
	authority = null
	hub = null
	stock = null
	dock = null
	reservations = null
	logistics = null
	staging = null
	drone = null
	builder = null
	await _frames(3)

func _prepare(c_mode: bool = true, b_only: bool = false) -> void:
	world = WORLD.instantiate() as Node3D
	authority = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	wi = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B
	hub = world.get_node("MainHub") as PrototypePowerStructure
	stock = hub.get_node("InventoryComponent") as InventoryComponent
	drone = world.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	builder = world.get_node("ConstructionDrone") as PrototypeConstructionWorkerDrone
	if c_mode or b_only:
		authority.enable_reservation_verification = true
		authority.enable_physical_logistics_verification = c_mode
		authority.enable_physical_return_verification = c_mode
		reservations = MainConstructionReservationsC5BI2B.new()
		reservations.name = "ReservationVerification"
		reservations.enable_reservation_verification = true
		world.add_child(reservations)
		dock = PrototypeDroneStorageDock.new()
		dock.name = "ReservationPickupDock"
		dock.position = Vector3(0, 2, 0)
		dock.enable_isolated_dock = true
		dock.allow_returns = c_mode
		hub.add_child(dock)
	if c_mode:
		logistics = MainConstructionLogisticsC5BI2B.new()
		logistics.name = "PhysicalLogisticsVerification"
		logistics.enable_physical_logistics_verification = true
		world.add_child(logistics)
		staging = MainConstructionStagingC5BI2B.new()
		staging.name = "PhysicalStagingVerification"
		staging.enable_physical_logistics_verification = true
		world.add_child(staging)

func _attach() -> void:
	add_child(world)
	await _frames(5)

func _fresh() -> void:
	await _clear()
	_prepare()
	await _attach()

func _mode(definition: BuildingDefinition, planning: bool) -> void:
	# Direct geometry seam for isolated test, not synthetic mouse proof.
	# Manual F6 checks actual inherited input/ghost/cursor in current_scene.
	wi.placement_mode_active = true
	wi.demolition_mode_active = false
	wi.selected_building_index = wi.buildable_definitions.find(definition)
	if wi.blueprint_mode_active != planning:
		assert(wi._toggle_blueprint_mode())

func _leave() -> void:
	wi.placement_mode_active = false
	wi.blueprint_mode_active = false
	wi._destroy_placement_ghost()

func _sites() -> Array[Node]:
	return world.find_children("*", "ConstructionSite", true, false)

func _press_count() -> int:
	var count := 0
	for node: Node in world.get_children():
		if node.scene_file_path == PRESS.building_scene.resource_path and not node.is_in_group("construction_preview"):
			count += 1
	return count

func _pass(label: String, description: String) -> void:
	passed += 1
	print("PASS ", label, ": ", description)

func _plan(placement: Transform3D = PLACE) -> ConstructionSite:
	_mode(PRESS, true)
	var site := wi._create_blueprint_site(PRESS, placement)
	assert(is_instance_valid(site))
	_leave()
	return site

func _assert_unclaimed(job: ConstructionJob, expected: int) -> void:
	assert(job.state == expected and job.get_progress() == 0.0)
	assert(is_equal_approx(job.get_remaining_seconds(), PRESS.construction_seconds))
	assert(job._lifecycle.state == ConstructionLifecycle.State.PLANNED)
	assert(not job._power_available and not job._materials_available and not job._workers_available)
	assert(is_equal_approx(job._lifecycle.work_multiplier, 1.0))

func _queue() -> ConstructionSite:
	var site := _plan()
	await _frames(4)
	assert(authority.reserve_and_queue_c_for_verification(site, self), str(authority.preflight_snapshot()))
	_assert_unclaimed(site.job, ConstructionJob.State.QUEUED)
	return site

func _action(site: ConstructionSite, action: StringName, delta: float = 0.0) -> bool:
	return authority.physical_action_for_verification(site, self, action, delta)

func _balance(physical: int, reserved: int, cargo: int, staged: int, revision: int) -> void:
	assert(reservations.valid_ledger() and stock.get_total_amount() == physical and stock.get_amount(INGOT) == physical and stock.get_reserved_amount(INGOT) == reserved and stock.get_mutation_revision() == revision)
	assert(drone.cargo_amount() == cargo and drone.cargo_item() == (INGOT if cargo > 0 else null) and staging.physical_amount() == staged)
	assert(physical + cargo + staged == 15 and stock._drone_return_claims.is_empty())
	assert(builder.cargo_amount() == 0 and builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and builder.global_position.is_equal_approx(Vector3(-3.85, 2, 3.5)) and not builder.grants_worker_readiness())

func _fly(site: ConstructionSite, target_phase: StringName) -> void:
	for i: int in range(80):
		if logistics.phase == target_phase:
			return
		await _frames(1)
		var prior := drone.global_position
		assert(_action(site, &"step", 0.1), str(authority.preflight_snapshot()))
		assert(prior.distance_to(drone.global_position) <= 0.20001)
	assert(false, "bounded flight did not arrive")

func _loaded(site: ConstructionSite) -> void:
	assert(_action(site, &"launch"), str(authority.preflight_snapshot()))
	await _fly(site, &"at_pickup")
	assert(_action(site, &"collect"), str(authority.preflight_snapshot()))
	_balance(10, 0, 5, 0, 2)

func _delivered(site: ConstructionSite) -> void:
	await _loaded(site)
	assert(_action(site, &"begin_delivery"))
	await _fly(site, &"at_delivery")
	assert(_action(site, &"unload"), str(authority.preflight_snapshot()))
	_balance(10, 0, 0, 5, 2)


func _checks() -> void:
	var bare := AUTHORITY.new() as MainOrdinaryConstructionAuthorityC5BI2B
	assert(not bare.enable_physical_return_verification)
	bare.free()
	_prepare(false)
	await _attach()
	assert(authority.preflight_snapshot().can_plan and not authority.enable_physical_return_verification)
	authority.enable_physical_return_verification = true
	assert(not authority.preflight_snapshot().ready)
	await _clear()
	_prepare()
	authority.enable_physical_return_verification = false
	await _attach()
	assert(not authority.preflight_snapshot().ready and stock.get_total_amount() == 0)
	await _clear()
	var holder := Node3D.new()
	add_child(holder)
	_prepare()
	holder.add_child(world)
	await _frames(5)
	assert(not authority.preflight_snapshot().ready and stock.get_total_amount() == 0)
	await _clear()
	holder.free()
	await _fresh()
	assert(authority.preflight_snapshot().can_plan and authority._d_context())
	assert(drone._i2b_c_scope_latched and builder._i2b_c_scope_latched and not builder._i2b_c_logistics_latched)
	_pass("A", "Exact D fixture, default-off, wrong and late scope denial")
	var site: ConstructionSite = await _queue()
	_balance(15, 5, 0, 0, 1)
	assert(dock.allow_returns and stock.enable_isolated_drone_return_claims and reservations.read_bill(PRESS).amount == 5)
	assert(authority._b_geometry(site) and authority._b_live_admission(site) and site.job.i2b_guard_matches(authority, authority._guard_token))
	assert(not authority.physical_action_for_verification(site, wi, &"launch"))
	assert(not drone.i2b_c_launch(logistics, RefCounted.new(), site, site.job, dock.global_position))
	_pass("B", "Original real stock, bill, support, identity and role")
	await _delivered(site)
	assert(_action(site, &"home"))
	await _fly(site, &"parked")
	_balance(10, 0, 0, 5, 2)
	assert(drone.global_position.is_equal_approx(Vector3(-5.15, 2, 3.5)))
	assert(staging.inventory().get_mutation_revision() == 1)
	_pass("C", "Delivered material remains staged during physical home return")
	await _fresh()
	site = await _queue()
	var original_claim := reservations._claim_token
	assert(_action(site, &"launch"))
	await _frames(1)
	assert(_action(site, &"step", 0.1))
	assert(_action(site, &"abort_empty"))
	assert(not stock.has_drone_stock_claim(original_claim, INGOT, 5) and logistics._d_released_token == original_claim)
	assert(logistics._d_release_receipt.is_read_only() and logistics._d_release_receipt.flight_token == logistics._flight_token and logistics._d_release_receipt.revision == 1)
	await _fly(site, &"parked")
	_balance(15, 0, 0, 0, 1)
	await _fresh()
	site = await _queue()
	assert(_action(site, &"launch"))
	await _fly(site, &"at_pickup")
	assert(_action(site, &"abort_empty"))
	await _fly(site, &"parked")
	_balance(15, 0, 0, 0, 1)
	_pass("D", "Pre-pickup release outbound and at dock")
	assert(not _action(site, &"abort_empty") and not _action(site, &"collect") and not site.job.cancel())
	assert(not wi._cancel_blueprint_site(site) and not authority.cancel_planned_site(site, wi))
	_pass("E", "Duplicate abort, late pickup and player cancellation rejected")
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"abort_loaded"))
	assert(drone.cargo_amount() == 5 and logistics.phase == &"return_loaded")
	await _fly(site, &"at_return_dock")
	assert(_action(site, &"deposit"))
	_balance(15, 0, 0, 0, 3)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"begin_delivery"))
	await _frames(1)
	assert(_action(site, &"step", 0.1))
	assert(_action(site, &"abort_loaded"))
	await _fly(site, &"at_return_dock")
	assert(_action(site, &"deposit"))
	_balance(15, 0, 0, 0, 3)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"begin_delivery"))
	await _fly(site, &"at_delivery")
	assert(_action(site, &"abort_loaded"))
	assert(drone.cargo_amount() == 5 and staging.physical_amount() == 0)
	_pass("F", "Loaded abort at pickup, during flight and at delivery arrival")
	var first_return := reservations._d_return_token
	assert(stock.get_reserved_return_space() == 5 and stock.get_total_amount() == 10 and stock.has_drone_return_claim(first_return, INGOT, 5))
	assert(not _action(site, &"retry") and not _action(site, &"unload"))
	assert(_action(site, &"release_return"))
	assert(logistics.phase == &"capacity_wait" and drone.cargo_amount() == 5 and stock.get_reserved_return_space() == 0 and stock.get_mutation_revision() == 2)
	assert(not _action(site, &"release_return"))
	assert(_action(site, &"retry"))
	assert(reservations._d_return_token != first_return and not stock.has_drone_return_claim(first_return, INGOT, 5) and stock.get_reserved_return_space() == 5)
	_pass("G", "Exact incoming reservation, no-credit release and fresh retry")
	assert(not _action(site, &"deposit"))
	await _frames(1)
	var loaded_position := drone.global_position
	assert(_action(site, &"step", 0.1))
	assert(loaded_position.distance_to(drone.global_position) > 0.0 and loaded_position.distance_to(drone.global_position) <= 0.20001 and drone.cargo_amount() == 5)
	await _fly(site, &"at_return_dock")
	assert(drone.global_position.distance_to(dock.global_position) <= 0.00001)
	_pass("H", "Bounded loaded return and early deposit rejection")
	assert(not drone.i2b_d_deposit(logistics, RefCounted.new(), dock.global_position, INGOT, 5))
	assert(not drone.i2b_d_deposit(logistics, logistics._flight_token, dock.global_position, null, 5))
	assert(not drone.i2b_d_deposit(logistics, logistics._flight_token, dock.global_position, INGOT, 4))
	assert(not drone.i2b_d_deposit(logistics, logistics._flight_token, dock.global_position, INGOT, 5))
	assert(not authority.i2b_d_inventory(logistics, &"d_deposit"))
	var receipt := reservations._picked_receipt.duplicate()
	var return_token := reservations._d_return_token
	assert(_action(site, &"deposit"), str(authority.preflight_snapshot()))
	_balance(15, 0, 0, 0, 3)
	assert(reservations._picked_receipt == receipt and reservations._picked_receipt.is_read_only() and reservations._d_return_receipt.is_read_only())
	assert(reservations._d_return_receipt.amount == 5 and reservations._d_return_receipt.credit_revision == 3 and reservations._d_return_receipt.return_token == return_token and reservations._d_return_receipt.flight_token == logistics._flight_token)
	assert(not stock.has_drone_return_claim(return_token, INGOT, 5))
	_pass("I", "Actual return deposit, immutable original and separate return receipt")
	assert(_action(site, &"home"))
	await _fly(site, &"parked")
	assert(not _action(site, &"launch") and not _action(site, &"deposit") and not _action(site, &"home"))
	assert(not authority.reserve_and_queue_c_for_verification(site, self))
	_pass("J", "Empty home and terminal lock")
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"d_aux_add"))
	assert(stock.get_total_amount() == 36 and stock.get_available_space() == 4 and reservations._d_aux_balance == 26)
	assert(_action(site, &"abort_loaded") and logistics.phase == &"capacity_wait")
	assert(_action(site, &"retry") and logistics.phase == &"capacity_wait")
	assert(drone.cargo_amount() == 5 and stock.get_reserved_return_space() == 0)
	var waiting_position := drone.global_position
	await _frames(3)
	assert(not _action(site, &"step", 0.1) and drone.global_position == waiting_position)
	assert(_action(site, &"d_aux_remove"))
	assert(_action(site, &"retry") and stock.get_available_space() == 0)
	assert(stock.add_item(INGOT, 1) == 0 and reservations._d_aux_balance == 25)
	await _fly(site, &"at_return_dock")
	assert(_action(site, &"deposit"))
	assert(stock.get_total_amount() == 40 and drone.cargo_amount() == 0 and reservations.valid_ledger() and stock.get_mutation_revision() == 5)
	_pass("K", "Real capacity waiting, accounted retry and competing intake denial")
	assert(not drone.i2b_d_deposit(logistics, RefCounted.new(), dock.global_position, INGOT, 5))
	assert(not builder.i2b_d_begin(logistics, logistics._flight_token, &"home", dock.global_position))
	assert(not drone.i2b_d_begin(logistics, logistics._flight_token, &"home", Vector3.ZERO))
	assert(not reservations.d_deposit(authority, INGOT, 5))
	assert(not reservations.d_release_return(authority, INGOT, 5))
	assert(not authority.i2b_d_inventory(logistics, &"d_deposit"))
	_pass("L", "Invalid role, token, target and unarmed return rejected")
	assert(_action(site, &"home"))
	await _frames(1)
	var before := drone.global_position
	assert(not _action(site, &"step", NAN) and not _action(site, &"step", 0.2) and not _action(site, &"step", 0.0))
	assert(_action(site, &"step", 0.1))
	assert(before.distance_to(drone.global_position) <= 0.20001)
	assert(not _action(site, &"step", 0.1))
	before = drone.global_position
	await _frames(4)
	assert(drone.global_position == before)
	await _fly(site, &"parked")
	_pass("M", "Bounded explicit return, no independent tick")
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"abort_loaded"))
	assert(hub.set_generator_enabled(false))
	assert(not _action(site, &"step", 0.1))
	assert(hub.set_generator_enabled(true))
	assert(not _action(site, &"step", 0.1) and drone.cargo_amount() == 5 and stock.get_reserved_return_space() == 5)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"abort_loaded"))
	dock.available = false
	assert(not _action(site, &"step", 0.1) and drone.cargo_amount() == 5)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"abort_loaded"))
	dock.position.x += 0.1
	assert(not _action(site, &"deposit") and drone.cargo_amount() == 5)
	_pass("N", "Observed power, dock and geometry failure holds cargo and claim")
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"abort_loaded"))
	site.queue_free()
	await _frames(5)
	assert(authority.preflight_snapshot().reason == &"quarantined" and drone.cargo_amount() == 5)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"abort_loaded"))
	authority.free()
	authority = null
	assert(not drone.i2b_d_step(logistics, logistics._flight_token, dock.global_position, 0.1) and not drone.advance_flight(0.1) and drone.cargo_amount() == 5)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"abort_loaded"))
	drone.free()
	drone = null
	assert(not _action(site, &"step", 0.1) and logistics.snapshot().cargo == -1)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"abort_loaded"))
	var original_stock := stock
	hub.remove_child(original_stock)
	assert(not _action(site, &"step", 0.1) and drone.cargo_amount() == 5 and reservations.snapshot().physical == -1)
	original_stock.free()
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"abort_loaded"))
	assert(stock.add_item(INGOT, 1) == 1)
	assert(not _action(site, &"step", 0.1) and authority.preflight_snapshot().reason == &"quarantined" and drone.cargo_amount() == 5 and stock.get_total_amount() == 11)
	_pass("O", "Identity loss and unaccounted inventory mutation retain surviving evidence")
	await _fresh()
	site = await _queue()
	await _delivered(site)
	assert(_action(site, &"home"))
	await _fly(site, &"parked")
	_assert_unclaimed(site.job, ConstructionJob.State.QUEUED)
	assert(not site.job.authorize() and not site.job.cancel() and not drone.advance_flight(0.1))
	assert(authority.preflight_snapshot().allocation_requests == 0 and _press_count() == 0 and not builder.grants_worker_readiness())
	builder.enable_isolated_drone = true
	assert(not builder.assign_to_site(site, builder.global_position, 2.0, 2.0))
	builder.enable_isolated_drone = false
	assert(not logistics.is_processing() and not drone.is_processing() and not drone.is_physics_processing())
	var legacy := ConstructionJob.new()
	assert(legacy.configure(1.0) and legacy.authorize() and legacy.set_availability(true, true, true))
	_pass("P", "Builder inert, no work, allocation, rearm or legacy bypass")
	assert(passed == 16)
	print("I2B1-D PHYSICAL RETURN SMOKE: ", passed, "/16 labeled sections passed")
	await _clear()
