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
		reservations = MainConstructionReservationsC5BI2B.new()
		reservations.name = "ReservationVerification"
		reservations.enable_reservation_verification = true
		world.add_child(reservations)
		dock = PrototypeDroneStorageDock.new()
		dock.name = "ReservationPickupDock"
		dock.position = Vector3(0, 2, 0)
		dock.enable_isolated_dock = true
		dock.allow_returns = false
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
	var bare_logistics := MainConstructionLogisticsC5BI2B.new()
	var bare_stage := MainConstructionStagingC5BI2B.new()
	assert(not bare.enable_physical_logistics_verification and not bare_logistics.enable_physical_logistics_verification and not bare_stage.enable_physical_logistics_verification)
	bare.free()
	bare_logistics.free()
	bare_stage.free()
	for packed: PackedScene in [MAIN, I1, I2A]:
		var previous := packed.instantiate() as Node3D
		assert(previous.get_node_or_null("PhysicalLogisticsVerification") == null and previous.get_node_or_null("PhysicalStagingVerification") == null)
		previous.free()
	_prepare(false)
	await _attach()
	assert(authority.preflight_snapshot().can_plan and stock.get_total_amount() == 0 and not authority.preflight_snapshot().physical_mode)
	authority.enable_physical_logistics_verification = true
	assert(not authority.configure_foundation() and not authority.preflight_snapshot().ready)
	await _clear()
	_prepare(false, true)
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
	assert(authority.preflight_snapshot().can_plan and authority.preflight_snapshot().physical_mode)
	assert(drone._i2b_c_scope_latched and builder._i2b_c_scope_latched and not drone._i2b_c_logistics_latched and not builder._i2b_c_logistics_latched)
	var extra := MainConstructionLogisticsC5BI2B.new()
	world.add_child(extra)
	assert(not authority.preflight_snapshot().ready)
	extra.free()
	assert(authority.preflight_snapshot().can_plan)
	_pass("A", "Exact C fixture; default-off, wrong, late and duplicate services denied")

	var site: ConstructionSite = await _queue()
	assert(site.target_definition == PRESS and site.job.i2b_guard_matches(authority, authority._guard_token))
	assert(authority._b_geometry(site) and authority._b_live_admission(site) and dock.get_parent() == hub and stock.max_capacity == 40)
	assert(hub.has_meta(&"iw_prototype_starter_stock_seeded") and reservations.read_bill(PRESS).amount == 5)
	assert(not authority.reserve_and_queue_for_verification(site, wi) and not authority.authorize_unclaimed_for_verification(site, wi))
	_balance(15, 5, 0, 0, 1)
	_pass("B", "Actual hub, original guarded site, bill, support and real stock claim")

	var fake := RefCounted.new()
	assert(not drone.i2b_c_launch(logistics, fake, site, site.job, dock.global_position) and not builder.i2b_c_launch(logistics, fake, site, site.job, dock.global_position))
	assert(not authority.physical_action_for_verification(site, wi, &"launch"))
	builder.enable_isolated_drone = true
	assert(not builder.assign_to_site(site, builder.global_position, 2.0, 2.0))
	builder.enable_isolated_drone = false
	drone.enable_isolated_drone = true
	assert(not drone.assign_to_site(site, drone.global_position, 2.0, 2.0))
	drone.enable_isolated_drone = false
	builder.enable_isolated_battery = true
	assert(not builder.configure_battery(20.0, 10.0, 1.0, 1.0))
	builder.enable_isolated_battery = false
	assert(not logistics.run_action(authority, &"launch", 0.0, drone, site, site.job, authority._guard_token, dock, staging, INGOT, 5))
	_balance(15, 5, 0, 0, 1)
	_pass("C", "Original named logistics role and unarmed direct/legacy/builder actions denied")

	assert(staging.pristine(logistics) and staging.inventory() == null)
	assert(not staging.bind_original(logistics, site, site.job, authority._guard_token, INGOT, 5))
	assert(not _action(site, &"collect") and not _action(site, &"unload"))
	_pass("D", "Empty pristine staging; unarmed bind and transfer denied")

	assert(hub.set_generator_enabled(false))
	assert(not _action(site, &"launch"))
	assert(hub.set_generator_enabled(true))
	hub.set_service_enabled(false)
	assert(not _action(site, &"launch"))
	hub.set_service_enabled(true)
	dock.available = false
	assert(not _action(site, &"launch"))
	dock.available = true
	assert(drone.global_position.is_equal_approx(Vector3(-5.15, 2, 3.5)) and logistics.phase == &"idle")
	_balance(15, 5, 0, 0, 1)
	_pass("E", "Pre-launch real power/service/dock denial without movement or debit")

	assert(_action(site, &"launch"), str(authority.preflight_snapshot()))
	assert(staging.inventory().max_capacity == 5 and staging.marker().global_position.is_equal_approx(site.global_position + Vector3.UP * 2.0) and staging.inventory().get_mutation_revision() == 0 and staging.get_parent() == world and staging.inventory().get_parent() == staging)
	var start := drone.global_position
	await _frames(4)
	assert(drone.global_position == start)
	assert(not _action(site, &"step", 0.0) and not _action(site, &"step", -0.1) and not _action(site, &"step", 0.2) and not _action(site, &"step", NAN) and not _action(site, &"step", INF))
	assert(not _action(site, &"collect"))
	assert(_action(site, &"step", 0.1))
	assert(drone.global_position.distance_to(start) > 0.0 and drone.global_position.distance_to(start) <= 0.20001 and logistics.phase == &"pickup_outbound")
	var first_step := drone.global_position
	assert(not _action(site, &"step", 0.1) and drone.global_position == first_step)
	_balance(15, 5, 0, 0, 1)
	_pass("F", "Actual bounded empty flight, no independent tick, duplicate/invalid step and early pickup denied")

	await _fly(site, &"at_pickup")
	assert(drone.global_position.distance_to(dock.global_position) <= 0.00001)
	assert(not drone.i2b_c_collect(logistics, fake, dock.global_position, INGOT, 5))
	assert(not drone.i2b_c_collect(logistics, logistics._flight_token, dock.global_position, INGOT, 5))
	assert(not reservations.consume_original_c(authority, site, site.job, authority._guard_token, INGOT, 5))
	assert(not authority.i2b_c_debit(logistics))
	var original_claim := reservations._claim_token
	assert(_action(site, &"collect"))
	assert(not _action(site, &"collect") and not stock.has_drone_stock_claim(original_claim, INGOT, 5) and reservations._picked_receipt.stock_token == original_claim)
	_pass("G", "Exact dock arrival and one-shot pickup; stale/unarmed/direct/replay denied")

	_balance(10, 0, 5, 0, 2)
	assert(reservations.matches_picked(site, site.job, authority._guard_token, INGOT, 5) and not reservations.has_claim() and stock._drone_stock_claims.is_empty())
	_assert_unclaimed(site.job, ConstructionJob.State.QUEUED)
	_pass("H", "Actual original stock debit once, real cargo, immutable receipt and conservation")

	assert(_action(site, &"begin_delivery"))
	assert(not _action(site, &"unload") and not drone.unload_delivery())
	await _frames(1)
	var loaded_start := drone.global_position
	assert(_action(site, &"step", 0.1))
	assert(drone.global_position.distance_to(loaded_start) > 0.0 and drone.global_position.distance_to(loaded_start) <= 0.20001)
	_balance(10, 0, 5, 0, 2)
	await _fly(site, &"at_delivery")
	assert(drone.global_position.distance_to(staging.marker().global_position) <= 0.00001)
	_pass("I", "Bounded loaded flight to original receiver; no early unload")

	assert(staging.receive_original(logistics, site, site.job, authority._guard_token, INGOT, 5) == 0)
	assert(_action(site, &"unload"), str(authority.preflight_snapshot()))
	assert(not _action(site, &"unload") and logistics.phase == &"staged_hold")
	_balance(10, 0, 0, 5, 2)
	assert(staging.inventory().get_amount(INGOT) == 5 and staging.inventory().get_mutation_revision() == 1 and staging.inventory().get_available_space() == 0)
	_assert_unclaimed(site.job, ConstructionJob.State.QUEUED)
	_pass("J", "Physical arrival credits real staging once and debits actual cargo; no escrow")

	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"begin_delivery"))
	staging.marker().position.x += 0.1
	assert(not _action(site, &"step", 0.1) and authority.preflight_snapshot().reason == &"quarantined")
	_balance(10, 0, 5, 0, 2)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"begin_delivery"))
	staging.inventory().max_capacity = 4
	assert(not _action(site, &"step", 0.1) and authority.preflight_snapshot().reason == &"quarantined" and drone.cargo_amount() == 5)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"begin_delivery"))
	assert(staging.inventory().add_item(INGOT, 1) == 1)
	assert(not _action(site, &"step", 0.1) and authority.preflight_snapshot().reason == &"quarantined" and drone.cargo_amount() == 5 and staging.physical_amount() == 1)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"begin_delivery"))
	var old_buffer := staging.inventory()
	staging.remove_child(old_buffer)
	var replacement := InventoryComponent.new()
	replacement.name = "StagedInventory"
	replacement.max_capacity = 5
	staging.add_child(replacement)
	assert(not _action(site, &"step", 0.1) and authority.preflight_snapshot().reason == &"quarantined" and drone.cargo_amount() == 5)
	old_buffer.free()
	_pass("K", "Moved marker, capacity fault, foreign stock and same-name receiver inventory denied")

	await _fresh()
	site = await _queue()
	assert(_action(site, &"launch"))
	var old_dock := dock
	hub.remove_child(old_dock)
	var new_dock := PrototypeDroneStorageDock.new()
	new_dock.name = "ReservationPickupDock"
	new_dock.position = Vector3(0, 2, 0)
	new_dock.enable_isolated_dock = true
	new_dock.allow_returns = false
	hub.add_child(new_dock)
	assert(not _action(site, &"step", 0.1) and authority.preflight_snapshot().reason == &"quarantined" and stock.get_reserved_amount(INGOT) == 5)
	old_dock.free()
	await _fresh()
	site = await _queue()
	await _loaded(site)
	var original_job := site.job
	authority.free()
	authority = null
	assert(drone.cargo_amount() == 5 and not drone.advance_flight(0.1) and not original_job.cancel())
	assert(not drone.i2b_c_begin_delivery(logistics, logistics._flight_token, staging.marker().global_position))
	builder.enable_isolated_drone = true
	assert(not builder.assign_to_site(site, builder.global_position, 2.0, 2.0))
	builder.enable_isolated_drone = false
	await _fresh()
	site = await _queue()
	await _delivered(site)
	site.queue_free()
	await _frames(5)
	assert(authority.preflight_snapshot().reason == &"quarantined" and staging.physical_amount() == 5 and stock.get_total_amount() == 10)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	var original_stock := stock
	hub.remove_child(original_stock)
	assert(not _action(site, &"begin_delivery") and authority.preflight_snapshot().reason == &"quarantined" and drone.cargo_amount() == 5 and reservations.snapshot().physical == -1)
	original_stock.free()
	await _fresh()
	site = await _queue()
	await _loaded(site)
	drone.free()
	drone = null
	assert(not _action(site, &"begin_delivery") and authority.preflight_snapshot().reason == &"quarantined")
	assert(logistics.snapshot().cargo == -1 and stock.get_total_amount() == 10 and staging.physical_amount() == 0)
	_pass("L", "Original dock, owner, site and source loss deny continuation; surviving custody observed")

	await _fresh()
	site = await _queue()
	assert(_action(site, &"launch"))
	await _frames(1)
	assert(_action(site, &"step", 0.1))
	var frozen := drone.global_position
	assert(hub.set_generator_enabled(false))
	await _frames(1)
	assert(not _action(site, &"step", 0.1) and authority.preflight_snapshot().reason == &"quarantined")
	assert(hub.set_generator_enabled(true))
	assert(not _action(site, &"step", 0.1) and drone.global_position == frozen)
	_balance(15, 5, 0, 0, 1)
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"begin_delivery"))
	dock.available = false
	frozen = drone.global_position
	assert(not _action(site, &"step", 0.1) and authority.preflight_snapshot().reason == &"quarantined" and drone.global_position == frozen)
	_balance(10, 0, 5, 0, 2)
	_pass("M", "Empty/loaded power or dock loss freezes custody; no return or resume")

	await _fresh()
	site = await _queue()
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	assert(authority.preflight_snapshot().can_plan and staging.pristine(logistics))
	_balance(15, 0, 0, 0, 1)
	site = await _queue()
	assert(_action(site, &"launch"))
	assert(not wi._cancel_blueprint_site(site) and not site.job.cancel() and not authority.cancel_planned_site(site, wi))
	await _fly(site, &"at_pickup")
	assert(_action(site, &"collect"))
	assert(not wi._cancel_blueprint_site(site))
	assert(_action(site, &"begin_delivery"))
	await _fly(site, &"at_delivery")
	assert(_action(site, &"unload"))
	assert(not wi._cancel_blueprint_site(site) and not authority.preflight_snapshot().can_plan and not _action(site, &"launch"))
	assert(not authority.reserve_and_queue_c_for_verification(site, self))
	_pass("N", "Safe pre-launch release only; post-launch cancellation, retirement and next mission denied")

	var terminal := drone.global_position
	await _frames(10)
	assert(drone.global_position == terminal and logistics.phase == &"staged_hold")
	assert(not _action(site, &"step", 0.1) and not drone.advance_flight(0.1) and not drone.is_at_site() and not drone.grants_worker_readiness())
	var snap := authority.preflight_snapshot()
	assert(snap.ready and snap.allocation_requests == 0 and not snap.active_authorization and _press_count() == 0 and snap.progress == 0.0)
	assert(world.find_children("*", "BlueprintConstructionMaterialEscrow", true, false).is_empty() and world.find_children("*", "BlueprintConstructionSiteStagingRegistry", true, false).is_empty())
	assert(not logistics.is_processing() and not staging.is_processing() and not drone.is_processing() and not drone.is_physics_processing())
	_balance(10, 0, 0, 5, 2)
	_pass("O", "Terminal staged hold, zero allocation/work, inert builder and no autonomous return")

	var job := site.job
	assert(not job.authorize() and not job.set_availability(true, true, true) and not job.cancel() and not job.set_work_multiplier(2.0) and not job.set_priority(ConstructionJob.Priority.HIGH))
	job.advance(100.0)
	_assert_unclaimed(job, ConstructionJob.State.QUEUED)
	assert(not wi._authorize_blueprint_site(site) and wi._authorize_all_blueprint_sites() == 0 and wi._authorize_selected_blueprint_sites() == 0)
	drone.enable_isolated_drone = true
	assert(not drone.assign_to_site(site, drone.global_position, 2.0, 2.0) and not drone.advance_flight(0.1) and not drone.begin_cancelled_delivery_return() and not drone.begin_lost_delivery_return())
	drone.enable_isolated_drone = false
	_balance(10, 0, 0, 5, 2)
	var legacy := ConstructionJob.new()
	assert(legacy.configure(1.0) and legacy.authorize() and legacy.set_availability(true, true, true))
	legacy.advance(1.0)
	assert(legacy.state == ConstructionJob.State.COMPLETE)
	await _clear()
	_prepare(false)
	await _attach()
	assert(not drone._i2b_c_legacy_blocked() and not builder._i2b_c_legacy_blocked() and authority.preflight_snapshot().can_plan and stock.get_total_amount() == 0)
	site = _plan()
	assert(not authority.reserve_and_queue_c_for_verification(site, self) and wi._cancel_blueprint_site(site))
	await _frames(5)
	assert(authority.preflight_snapshot().can_plan)
	# Representative actual legacy battery behavior on a separate unlatched
	# worker, not an activation of either named I2B drone.
	await _clear()
	var legacy_worker := PrototypeConstructionWorkerDrone.new()
	legacy_worker.enable_isolated_battery = true
	add_child(legacy_worker)
	assert(not legacy_worker._i2b_c_legacy_blocked() and legacy_worker.configure_battery(20.0, 10.0, 1.0, 2.0))
	assert(legacy_worker.charge_at_home(0.5, true) and is_equal_approx(legacy_worker.battery_units(), 11.0))
	legacy_worker.free()
	_pass("P", "Original job guard, incompatible legacy calls, player denial and default-off world preserved")
	assert(passed == 16)
	print("I2B1-C PHYSICAL LOGISTICS SMOKE: 16/16 labeled sections passed")
