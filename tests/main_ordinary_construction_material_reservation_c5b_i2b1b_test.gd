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
	await _frames(3)

func _prepare(b_mode: bool = true) -> void:
	world = WORLD.instantiate() as Node3D
	authority = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	wi = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B
	hub = world.get_node("MainHub") as PrototypePowerStructure
	stock = hub.get_node("InventoryComponent") as InventoryComponent
	if b_mode:
		authority.enable_reservation_verification = true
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

func _ledger(physical: int, reserved: int, revision: int) -> void:
	var s := reservations.snapshot()
	assert(s.ledger_valid and s.seeded and s.physical == physical and s.reserved == reserved and s.unreserved == physical - reserved and s.revision == revision, str(s))
	assert(stock._drone_stock_claims.size() == (1 if reserved > 0 else 0) and stock._drone_return_claims.is_empty())

func _denied(site: ConstructionSite) -> void:
	assert(not authority.reserve_and_queue_for_verification(site, wi), str(authority.preflight_snapshot()))
	_assert_unclaimed(site.job, ConstructionJob.State.PLANNED)
	assert(not reservations.has_claim() and stock._drone_stock_claims.is_empty())

func _checks() -> void:
	var bare := AUTHORITY.new() as MainOrdinaryConstructionAuthorityC5BI2B
	var bare_helper := MainConstructionReservationsC5BI2B.new()
	assert(not bare.enable_reservation_verification and not bare_helper.enable_reservation_verification)
	bare.free()
	bare_helper.free()
	for packed: PackedScene in [MAIN, I1, I2A]:
		var previous := packed.instantiate() as Node3D
		assert(previous.get_node_or_null("ReservationVerification") == null and previous.get_node_or_null("MainHub/ReservationPickupDock") == null)
		previous.free()
	_prepare(false)
	await _attach()
	assert(authority.preflight_snapshot().can_plan and not authority.preflight_snapshot().reservation_mode and stock.get_total_amount() == 0)
	authority.enable_reservation_verification = true
	assert(not authority.configure_foundation() and not authority.preflight_snapshot().ready and stock.get_total_amount() == 0)
	await _clear()
	var holder := Node3D.new()
	add_child(holder)
	_prepare()
	holder.add_child(world)
	await _frames(5)
	assert(not authority.preflight_snapshot().ready and stock.get_total_amount() == 0 and not authority.configure_foundation())
	await _clear()
	holder.free()
	await _fresh()
	assert(authority.preflight_snapshot().ready and authority.preflight_snapshot().reservation_mode)
	_pass("A", "Exact B fixture; prior/default-off and wrong/late contexts denied")

	assert(dock.get_parent() == hub and dock.position == Vector3(0, 2, 0) and dock.enable_isolated_dock and dock.allow_pickup and not dock.allow_returns and dock.available)
	assert(hub.has_meta(&"iw_prototype_starter_stock_seeded") and stock.max_capacity == 40 and stock.enable_isolated_drone_claims and not stock.enable_isolated_drone_return_claims)
	_ledger(15, 0, 1)
	assert(not authority.configure_foundation() and not reservations.bind_and_seed(authority, hub, stock, dock))
	_ledger(15, 0, 1)
	var extra := PrototypeDroneStorageDock.new()
	extra.name = "UnexpectedDock"
	hub.add_child(extra)
	assert(not authority.preflight_snapshot().ready)
	extra.free()
	assert(authority.preflight_snapshot().can_plan)
	await _clear()
	_prepare()
	hub.starts_generator_enabled = false
	await _attach()
	assert(not authority.preflight_snapshot().ready and stock.get_total_amount() == 0 and not hub.has_meta(&"iw_prototype_starter_stock_seeded"))
	await _fresh()
	_ledger(15, 0, 1)
	_pass("B", "Canonical hub, actual dock, duplicate and offline seed denial, one real 15/40 seed")

	var bill := reservations.read_bill(PRESS)
	assert(bill.item == INGOT and bill.amount == 5 and bill.line == PRESS.construction_materials[0])
	assert(reservations.read_bill(STORAGE).is_empty())
	var line := PRESS.construction_materials[0]
	var saved_amount := line.amount
	line.amount = 0
	assert(reservations.read_bill(PRESS).is_empty())
	_mode(PRESS, true)
	assert(wi._create_blueprint_site(PRESS, PLACE) == null)
	line.amount = saved_amount
	assert(authority.preview_planned_admission(PRESS, PLACE, wi))
	_leave()
	_ledger(15, 0, 1)
	_pass("C", "Canonical definition-driven bill; invalid amount and foreign definition denied")

	var site := _plan()
	var job := site.job
	assert(not authority.authorize_unclaimed_for_verification(site, wi))
	assert(not authority.reserve_and_queue_for_verification(site, wi))
	assert(not authority._b_geometry_ready)
	await _frames(4)
	assert(authority._b_geometry_ready and authority._b_geometry(site))
	line.amount = saved_amount + 1
	_denied(site)
	line.amount = saved_amount
	assert(site.target_definition == PRESS and site.global_transform.is_equal_approx(PLACE) and not site._collision.disabled and not site.is_processing())
	_assert_unclaimed(job, ConstructionJob.State.PLANNED)
	_ledger(15, 0, 1)
	_pass("D", "Real owned plan, frame barrier, original footprint and self-only exclusion")

	var network := world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	assert(network.covers_site(site))
	assert(hub.set_generator_enabled(false))
	_denied(site)
	assert(hub.set_generator_enabled(true))
	hub.set_service_enabled(false)
	_denied(site)
	hub.set_service_enabled(true)
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	site = _plan(CORNER_OUT)
	await _frames(4)
	assert(site.global_position.distance_to(hub.global_position) < 4.5 and not network.covers_site(site))
	_denied(site)
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	_pass("E", "Live energized corner coverage, generator and service required")

	site = _plan()
	await _frames(4)
	var obstacle := StaticBody3D.new()
	obstacle.collision_layer = 6
	var obstacle_shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(0.5, 0.5, 0.5)
	obstacle_shape.shape = box
	obstacle.add_child(obstacle_shape)
	world.add_child(obstacle)
	obstacle.global_position = PLACE.origin + Vector3.UP * 0.4
	await _frames(4)
	_denied(site)
	obstacle.free()
	await _frames(4)
	var ground := world.get_node("Ground") as Node3D
	var original_ground := ground.transform
	ground.position.y += 0.04
	await _frames(4)
	_denied(site)
	ground.transform = original_ground
	await _frames(4)
	var collision := site._collision
	collision.disabled = true
	await _frames(4)
	_denied(site)
	collision.disabled = false
	var original_position := collision.position
	collision.position.x += 0.1
	await _frames(4)
	_denied(site)
	collision.position = original_position
	await _frames(4)
	var original_shape := collision.shape
	var substitute := BoxShape3D.new()
	substitute.size = Vector3(2, 0.6, 2)
	collision.shape = substitute
	await _frames(4)
	_denied(site)
	collision.shape = original_shape
	await _frames(4)
	assert(authority._b_geometry(site))
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	_pass("F", "New obstruction, shifted support and altered footprint denied")

	site = _plan()
	await _frames(4)
	dock.available = false
	_denied(site)
	dock.available = true
	assert(authority.withdraw_b_fixture_stock(11, wi))
	_ledger(4, 0, 2)
	_denied(site)
	assert(authority.b_last_result == &"insufficient_stock")
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	_ledger(4, 0, 2)
	await _fresh()
	_pass("G", "Unavailable dock and insufficient real unreserved stock denied")

	site = _plan()
	job = site.job
	await _frames(4)
	assert(authority.reserve_and_queue_for_verification(site, wi), str(authority.preflight_snapshot()))
	_assert_unclaimed(job, ConstructionJob.State.QUEUED)
	var s := authority.preflight_snapshot()
	assert(s.ready and s.reason == &"queued_reserved" and not s.active_authorization and not s.can_plan and s.stock_claims == 1)
	_ledger(15, 5, 1)
	_pass("H", "Real claim precedes guarded original QUEUED; no availability or work")

	assert(not stock.remove_item(INGOT, 11))
	_ledger(15, 5, 1)
	assert(authority.withdraw_b_fixture_stock(2, wi))
	_ledger(13, 5, 2)
	assert(not stock.remove_item(INGOT, 9))
	_ledger(13, 5, 2)
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	_ledger(13, 0, 2)
	await _fresh()
	_pass("I", "Physical versus reserved stock, ordinary withdrawal protection, revision accounting")

	site = _plan()
	job = site.job
	await _frames(4)
	var stale := RefCounted.new()
	var observed: Array[bool] = []
	var replay_job := job
	var replay_site := site
	var generation := authority._guard_token
	var replay := func(state: int) -> void:
		if state == ConstructionJob.State.QUEUED:
			observed.append(reservations.has_claim() and not authority.reserve_and_queue_for_verification(replay_site, wi) and not authority.cancel_planned_site(replay_site, wi) and not replay_job.cancel() and not replay_job.set_availability(true, true, true))
	job.state_changed.connect(replay)
	assert(not reservations.reserve_original(authority, site, job, stale, INGOT, 5))
	assert(not reservations.reserve_original(authority, site, job, generation, INGOT, 5))
	assert(not authority.reserve_and_queue_for_verification(site, world))
	assert(authority.reserve_and_queue_for_verification(site, wi))
	job.state_changed.disconnect(replay)
	assert(observed == [true])
	assert(not authority.reserve_and_queue_for_verification(site, wi) and not reservations.release_original(authority, site, job, stale, INGOT, 5) and not reservations.release_original(authority, site, job, generation, INGOT, 5))
	_ledger(15, 5, 1)
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	_pass("J", "Duplicate, foreign caller, stale token, unarmed and reentrant requests denied")

	site = _plan()
	await _frames(4)
	assert(authority.deny_next_b_queue_for_verification(wi))
	_denied(site)
	assert(authority.b_last_result == &"queue_rolled_back" and authority.preflight_snapshot().ready)
	_ledger(15, 0, 1)
	assert(authority.reserve_and_queue_for_verification(site, wi))
	_ledger(15, 5, 1)
	_pass("K", "Denial-only queue fault rolls back exact claim before transition")

	job = site.job
	assert(hub.set_generator_enabled(false))
	hub.set_service_enabled(false)
	dock.available = false
	var release_seen: Array[bool] = []
	var cancelled_observer := func(state: int) -> void:
		if state == ConstructionJob.State.CANCELLED:
			release_seen.append(not reservations.has_claim() and stock._drone_stock_claims.is_empty() and stock.get_total_amount() == 15)
	job.state_changed.connect(cancelled_observer)
	assert(wi._cancel_blueprint_site(site))
	job.state_changed.disconnect(cancelled_observer)
	assert(release_seen == [true] and site.is_queued_for_deletion() and authority.preflight_snapshot().settling)
	assert(not wi._cancel_blueprint_site(site))
	_ledger(15, 0, 1)
	await _frames(5)
	assert(not is_instance_valid(site) and authority.preflight_snapshot().can_plan)
	dock.available = true
	hub.set_service_enabled(true)
	assert(hub.set_generator_enabled(true))
	_pass("L", "Exact release before cancellation signal and real site deletion even offline")

	site = _plan(OTHER)
	await _frames(4)
	assert(authority.reserve_and_queue_for_verification(site, wi))
	var first_claim := reservations._claim_token
	var first_job := site.job
	var first_generation := authority._guard_token
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	site = _plan()
	await _frames(4)
	assert(authority.reserve_and_queue_for_verification(site, wi))
	assert(reservations._claim_token != first_claim and authority._guard_token != first_generation and site.job != first_job)
	assert(not stock.release_drone_stock(first_claim))
	_ledger(15, 5, 1)
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	_ledger(15, 0, 1)
	_pass("M", "Real retirement, new original assignment and token, no reseeding")

	site = _plan()
	await _frames(4)
	assert(authority.reserve_and_queue_for_verification(site, wi))
	var external_token := RefCounted.new()
	assert(stock.reserve_drone_stock(external_token, INGOT, 1))
	assert(not wi._cancel_blueprint_site(site) and authority.preflight_snapshot().reason == &"quarantined")
	assert(stock.has_drone_stock_claim(external_token, INGOT, 1) and stock.has_drone_stock_claim(reservations._claim_token, INGOT, 5))
	await _clear() # explicit discard of isolated faulty world, not a refund
	await _fresh()
	site = _plan()
	await _frames(4)
	assert(authority.reserve_and_queue_for_verification(site, wi))
	assert(stock.remove_item(INGOT, 1)) # unaccounted real withdrawal
	assert(not wi._cancel_blueprint_site(site) and authority.preflight_snapshot().reason == &"quarantined" and reservations.has_claim())
	await _fresh()
	site = _plan()
	await _frames(4)
	assert(authority.reserve_and_queue_for_verification(site, wi))
	site.queue_free()
	await _frames(5)
	assert(authority.preflight_snapshot().reason == &"quarantined" and reservations.has_claim())
	await _fresh()
	site = _plan()
	await _frames(4)
	assert(authority.reserve_and_queue_for_verification(site, wi))
	# Same named replacement dock must not inherit the original lease.
	var original_dock := dock
	hub.remove_child(original_dock)
	var replacement_dock := PrototypeDroneStorageDock.new()
	replacement_dock.name = "ReservationPickupDock"
	replacement_dock.position = Vector3(0, 2, 0)
	replacement_dock.enable_isolated_dock = true
	replacement_dock.allow_returns = false
	hub.add_child(replacement_dock)
	assert(not wi._cancel_blueprint_site(site) and authority.preflight_snapshot().reason == &"quarantined" and reservations.has_claim())
	original_dock.free()
	await _fresh()
	site = _plan()
	await _frames(4)
	assert(authority.reserve_and_queue_for_verification(site, wi))
	job = site.job
	authority.free()
	authority = null
	assert(not reservations.valid_ledger() and reservations.has_claim() and not job.cancel() and not job.set_availability(true, true, true))
	await _fresh()
	_pass("N", "Unexpected foreign claim, revision, site, dock or owner loss preserves evidence")

	site = _plan()
	await _frames(4)
	assert(authority.reserve_and_queue_for_verification(site, wi))
	await _frames(8)
	_assert_unclaimed(site.job, ConstructionJob.State.QUEUED)
	s = authority.preflight_snapshot()
	assert(s.allocation_requests == 0 and s.registered_nodes == 1 and s.edges == 0 and s.logistics_position == Vector3(-5.15, 2, 3.5) and s.builder_position == Vector3(-3.85, 2, 3.5))
	for drone: PrototypeConstructionWorkerDrone in [world.get_node("LogisticsDrone"), world.get_node("ConstructionDrone")]:
		assert(drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and drone.cargo_amount() == 0 and not drone.grants_worker_readiness() and not drone.is_processing() and not drone.is_physics_processing())
	assert(not authority.is_processing() and not reservations.is_processing() and not reservations.is_physics_processing() and _press_count() == 0)
	assert(world.find_children("*", "BlueprintConstructionMaterialEscrow", true, false).is_empty() and world.find_children("*", "BlueprintConstructionSiteStagingRegistry", true, false).is_empty())
	_ledger(15, 5, 1)
	_pass("O", "No pickup, cargo, escrow, allocation, builder work or independent tick")

	job = site.job
	assert(not job.authorize() and not job.set_availability(true, true, true) and not job.cancel() and not job.set_work_multiplier(2.0) and not job.set_priority(ConstructionJob.Priority.HIGH))
	assert(not wi._authorize_blueprint_site(site) and wi._authorize_all_blueprint_sites() == 0 and wi._authorize_selected_blueprint_sites() == 0)
	job.advance(100.0)
	_assert_unclaimed(job, ConstructionJob.State.QUEUED)
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	_ledger(15, 0, 1)
	var legacy := ConstructionJob.new()
	assert(legacy.configure(1.0) and legacy.authorize() and legacy.set_availability(true, true, true))
	legacy.advance(1.0)
	assert(legacy.state == ConstructionJob.State.COMPLETE)
	await _clear()
	_prepare(false)
	await _attach()
	assert(authority.preflight_snapshot().can_plan and stock.get_total_amount() == 0)
	site = _plan()
	assert(not authority.reserve_and_queue_for_verification(site, wi) and not authority.authorize_unclaimed_for_verification(site, wi))
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	assert(authority.preflight_snapshot().can_plan and stock.get_total_amount() == 0)
	await _clear()
	_pass("P", "Raw job guard, E/bulk denial, legacy and default planning preserved")
	assert(passed == 16)
	print("I2B1-B GUARDED RESERVATION SMOKE: 16/16 labeled sections passed")
