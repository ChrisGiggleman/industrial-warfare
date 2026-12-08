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
var escrow: MainConstructionEscrowC5BI2B2A
var allocator: PrototypeConstructionPowerAllocator
var execution: MainConstructionBuilderC5BI2B2B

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
	escrow = null
	execution = null
	allocator = null
	drone = null
	builder = null
	await _frames(3)

func _prepare(c_mode: bool = true, b_only: bool = false) -> void:
	world = WORLD.instantiate() as Node3D
	authority = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	allocator = world.get_node("PowerAllocator") as PrototypeConstructionPowerAllocator
	wi = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B
	hub = world.get_node("MainHub") as PrototypePowerStructure
	stock = hub.get_node("InventoryComponent") as InventoryComponent
	drone = world.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	builder = world.get_node("ConstructionDrone") as PrototypeConstructionWorkerDrone
	if c_mode or b_only:
		authority.enable_reservation_verification = true
		authority.enable_physical_logistics_verification = c_mode
		authority.enable_physical_return_verification = c_mode
		authority.enable_escrow_verification = c_mode
		authority.enable_builder_execution_verification = c_mode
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
		escrow = MainConstructionEscrowC5BI2B2A.new()
		escrow.name = "EscrowVerification"
		escrow.enable_escrow_verification = true
		world.add_child(escrow)
		execution = MainConstructionBuilderC5BI2B2B.new()
		execution.name = "BuilderExecutionVerification"
		execution.enable_builder_execution_verification = true
		world.add_child(execution)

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



func _escrow_action(site: ConstructionSite, action: StringName = &"seal") -> bool:
	return authority.escrow_action_for_verification(site, self, action)

func _parked() -> ConstructionSite:
	await _fresh()
	var site: ConstructionSite = await _queue()
	await _delivered(site)
	assert(_action(site, &"home"))
	await _fly(site, &"parked")
	_balance(10, 0, 0, 5, 2)
	assert(staging.inventory().get_mutation_revision() == 1)
	return site

func _sealed_site() -> ConstructionSite:
	var site: ConstructionSite = await _parked()
	assert(_escrow_action(site), str(authority.i2b_a_snapshot()))
	_assert_sealed(site)
	return site

func _assert_sealed(site: ConstructionSite) -> void:
	assert(escrow.snapshot().sealed_amount == 5 and escrow.snapshot().pending_liability == 0)
	assert(stock.get_total_amount() == 10 and stock.get_mutation_revision() == 2 and drone.cargo_amount() == 0 and staging.physical_amount() == 0)
	assert(staging.inventory().get_mutation_revision() == 2 and staging._received == 5)
	assert(stock.get_total_amount() + drone.cargo_amount() + staging.physical_amount() + int(escrow.snapshot().sealed_amount) == 15)
	assert(authority.i2b_a_snapshot().materials_ready and escrow.matches_sealed(authority, authority._a_token))
	_assert_unclaimed(site.job, ConstructionJob.State.QUEUED)
	assert(_press_count() == 0 and not builder.grants_worker_readiness())

func _allocated_site() -> ConstructionSite:
	var site: ConstructionSite = await _sealed_site()
	assert(_escrow_action(site, &"allocate"), str(authority.i2b_a_snapshot()))
	assert(allocator.get_allocated_units(site) == 7 and allocator.is_fully_allocated(site))
	assert(allocator.spare_generation_for(hub.get_power_node()) == 5 and allocator._requests.size() == 1)
	assert(authority.i2b_a_snapshot().power_ready)
	return site

func _build(site: ConstructionSite, action: StringName, delta: float = 0.0) -> bool:
	return authority.builder_action_for_verification(site, self, action, delta)

func _arrive(site: ConstructionSite) -> void:
	assert(_build(site, &"dispatch"), str(authority.i2b2_b_snapshot()))
	for i: int in range(80):
		if execution.phase == &"arrived":
			return
		await _frames(1)
		assert(_build(site, &"step", 0.1), str(authority.i2b2_b_snapshot()))
	assert(false, "builder did not arrive")

func _working() -> ConstructionSite:
	var site: ConstructionSite = await _allocated_site()
	await _arrive(site)
	await _frames(1)
	assert(_build(site, &"grant"), str(authority.i2b2_b_snapshot()))
	await _frames(1)
	return site

func _work(site: ConstructionSite) -> void:
	await _frames(1)
	assert(_build(site, &"work", 0.1), str(authority.i2b2_b_snapshot()))

func _conserved() -> void:
	assert(stock.get_total_amount() == 10 and stock.get_mutation_revision() == 2 and staging.physical_amount() == 0 and staging.inventory().get_mutation_revision() == 2 and drone.cargo_amount() == 0 and builder.cargo_amount() == 0)
	assert(escrow.snapshot().sealed_amount == 5 and escrow.snapshot().sealed.is_read_only() and escrow.snapshot().pending_liability == 0)
	assert(stock.get_total_amount() + staging.physical_amount() + drone.cargo_amount() + builder.cargo_amount() + int(escrow.snapshot().sealed_amount) == 15)
	assert(_press_count() == 0)

func _checks() -> void:
	var bare := AUTHORITY.new() as MainOrdinaryConstructionAuthorityC5BI2B
	var bare_builder := MainConstructionBuilderC5BI2B2B.new()
	assert(not bare.enable_builder_execution_verification and not bare_builder.enable_builder_execution_verification)
	bare.free()
	bare_builder.free()
	_prepare(false)
	await _attach()
	assert(authority.preflight_snapshot().can_plan)
	authority.enable_builder_execution_verification = true
	assert(not authority.preflight_snapshot().ready)
	await _clear()
	_prepare()
	var holder := Node3D.new()
	add_child(holder)
	holder.add_child(world)
	await _frames(5)
	assert(not authority.preflight_snapshot().ready and stock.get_total_amount() == 0)
	await _clear()
	holder.free()
	_prepare()
	var duplicate := MainConstructionBuilderC5BI2B2B.new()
	world.add_child(duplicate)
	await _attach()
	assert(not authority.preflight_snapshot().ready and stock.get_total_amount() == 0)
	await _clear()
	_prepare()
	execution.free()
	execution = null
	await _attach()
	assert(not authority.preflight_snapshot().ready and stock.get_total_amount() == 0)
	await _clear()
	_prepare()
	authority.enable_builder_execution_verification = false
	await _attach()
	assert(not authority.preflight_snapshot().ready)
	authority.enable_builder_execution_verification = true
	assert(not authority.preflight_snapshot().ready)
	await _fresh()
	assert(authority.preflight_snapshot().ready and execution.pristine())
	assert(not authority.builder_action_for_verification(null, world, &"dispatch"))
	_pass("A", "exact startup scope, disabled and late-enable denial")
	var site: ConstructionSite = await _allocated_site()
	_conserved()
	assert(site.job.i2b2_b_guarded() and site.job._lifecycle._i2b2_b_latched)
	assert(PRESS.footprint_tiles == Vector2i(2, 2) and reservations.read_bill(PRESS).amount == 5 and PRESS.construction_seconds == 18.0)
	assert(builder._i2b2_b_role_latched and not drone._i2b2_b_role_latched and not site.job._workers_available)
	_pass("B", "actual A custody and allocation")
	await _fresh()
	var queued: ConstructionSite = await _queue()
	assert(not _build(queued, &"dispatch"))
	assert(not authority.builder_action_for_verification(queued, world, &"dispatch"))
	assert(not drone.i2b2_b_launch(execution, RefCounted.new(), queued, queued.job, RefCounted.new(), queued.global_position))
	var wrong_site := ConstructionSite.new()
	assert(wrong_site.setup_with_definition_job(PRESS))
	assert(not _build(wrong_site, &"dispatch"))
	assert(not queued.job.i2b2_b_grant_original(authority, RefCounted.new(), RefCounted.new()))
	wrong_site.free()
	assert(queued.job.get_progress() == 0.0)
	_pass("C", "early, wrong caller and wrong role denied")
	site = await _allocated_site()
	var home := builder.global_position
	assert(_build(site, &"dispatch"))
	assert(builder.global_position == home and execution.phase == &"outbound" and execution.snapshot().assignment.is_read_only() and not _build(site, &"dispatch"))
	assert(site.job.get_progress() == 0.0 and drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED)
	_pass("D", "original physical builder bound, no progress")
	await _frames(1)
	assert(_build(site, &"step", 0.1))
	assert(builder.global_position.distance_to(home) > 0.0 and builder.global_position.distance_to(home) <= 0.20001)
	_pass("E", "actual bounded displacement")
	var before := builder.global_position
	for invalid: float in [0.0, -0.1, INF, NAN, 0.101]:
		assert(not _build(site, &"step", invalid))
	assert(not _build(site, &"step", 0.1))
	await _frames(3)
	assert(builder.global_position == before and site.job.get_progress() == 0.0)
	_pass("F", "invalid delta, duplicate frame and idle frames")
	assert(not _build(site, &"grant") and not _build(site, &"work", 0.1))
	for i: int in range(80):
		if execution.phase == &"arrived":
			break
		await _frames(1)
		assert(_build(site, &"step", 0.1), str(authority.i2b2_b_snapshot()))
	assert(execution.arrival_proof() and builder.global_position.distance_to(site.global_position + Vector3.UP * 2.0) <= 0.00001 and execution.snapshot().slot_count == 0)
	_pass("G", "real arrival, no early slot")
	await _frames(1)
	assert(_build(site, &"grant"), str(authority.i2b2_b_snapshot()))
	assert(execution.snapshot().slot_count == 1 and not _build(site, &"grant") and not execution.acquire_slot() and not builder.grants_worker_readiness())
	assert(not site.job.i2b2_b_grant_original(authority, authority._guard_token, RefCounted.new()))
	assert(not site.job.c5p_grant_builder_slot(builder) and not site.job.i2b2_b_revoke_original(authority, authority._guard_token))
	_pass("H", "exclusive slot and denied duplicate")
	assert(site.job.state == ConstructionJob.State.CONSTRUCTING and site.job._lifecycle.state == ConstructionLifecycle.State.CONSTRUCTING and site.job.get_progress() == 0.0 and site.job.get_wait_reasons().is_empty() and site.job._lifecycle.required_seconds == 18.0 and site.job._lifecycle.work_multiplier == 1.0)
	assert(not _build(site, &"work", 0.1))
	_pass("I", "actual lifecycle activated, no early work")
	await _work(site)
	assert(is_equal_approx(site.job._lifecycle.elapsed_seconds, 0.1) and site.job.get_progress() > 0.0)
	assert(not _build(site, &"work", 0.1))
	assert(allocator.get_allocated_units(site) == 7)
	_pass("J", "bounded powered work")
	var elapsed := site.job._lifecycle.elapsed_seconds
	site.job.advance(1.0)
	site.job._lifecycle.advance(1.0)
	assert(not site.job._lifecycle.configure(1.0) and not site.job._lifecycle.start() and not site.job._lifecycle.set_work_multiplier(2.0))
	assert(not site.job.set_availability(true, true, true) and not site.job.set_work_multiplier(2.0) and not site.job.cancel())
	assert(not builder.advance_flight(0.1))
	assert(not site.job.i2b2_b_work_original(authority, authority._guard_token, execution.slot_token(), 0.1))
	assert(not site.job._lifecycle.i2b2_b_advance_nonterminal(site.job, authority._guard_token, 0.1))
	assert(not authority.i2b2_b_take_job_permit(site.job, authority._guard_token, execution.slot_token(), &"work", 0.1))
	var reentry := [false]
	site.job._lifecycle.progress_changed.connect(func(_p: float) -> void: reentry[0] = _build(site, &"work", 0.1), CONNECT_ONE_SHOT)
	await _work(site)
	assert(not reentry[0] and is_equal_approx(site.job._lifecycle.elapsed_seconds, elapsed + 0.1))
	_pass("K", "generic and reentrant APIs blocked")
	site = await _allocated_site()
	assert(hub.set_generator_enabled(false))
	assert(allocator.get_allocated_units(site) == 0)
	assert(not _build(site, &"dispatch") and site.job.get_progress() == 0.0)
	site = await _allocated_site()
	assert(_build(site, &"dispatch"))
	assert(hub.set_generator_enabled(false))
	assert(allocator.get_allocated_units(site) == 0)
	await _frames(1)
	assert(not _build(site, &"step", 0.1) and authority.i2b2_b_snapshot().quarantined)
	_conserved()
	site = await _allocated_site()
	await _arrive(site)
	assert(hub.set_generator_enabled(false))
	assert(allocator.get_allocated_units(site) == 0)
	await _frames(1)
	assert(not _build(site, &"grant") and execution.snapshot().slot_count == 0)
	_pass("L", "power loss before dispatch, flight and arrival")
	site = await _working()
	await _work(site)
	elapsed = site.job._lifecycle.elapsed_seconds
	assert(hub.set_generator_enabled(false))
	assert(allocator.get_allocated_units(site) == 0)
	await _frames(1)
	assert(not _build(site, &"work", 0.1))
	assert(site.job.state == ConstructionJob.State.PAUSED and execution.snapshot().slot_count == 0 and site.job._lifecycle.elapsed_seconds == elapsed and not site.job._workers_available)
	assert(hub.set_generator_enabled(true))
	await _frames(2)
	assert(not _build(site, &"grant") and not _build(site, &"work", 0.1))
	_conserved()
	_pass("M", "blackout revokes, no automatic resume")
	site = await _working()
	allocator._requests[0]["demand"] = 8
	await _frames(1)
	assert(not _build(site, &"work", 0.1) and site.job.state == ConstructionJob.State.PAUSED and allocator._requests.size() == 1)
	site = await _working()
	builder.global_position += Vector3(0.2, 0, 0)
	await _frames(1)
	assert(not _build(site, &"work", 0.1) and site.job.state == ConstructionJob.State.PAUSED)
	site = await _working()
	site.global_position += Vector3(1, 0, 0)
	await _frames(1)
	assert(not _build(site, &"work", 0.1) and site.job.state == ConstructionJob.State.PAUSED)
	site = await _working()
	hub.rated_generation = 6
	hub.refresh_power_state()
	assert(allocator.get_allocated_units(site) == 0)
	await _frames(1)
	assert(not _build(site, &"work", 0.1) and site.job.state == ConstructionJob.State.PAUSED)
	site = await _working()
	authority.enable_builder_execution_verification = false
	await _frames(1)
	assert(not _build(site, &"work", 0.1) and site.job.state == ConstructionJob.State.PAUSED)
	_pass("N", "allocation, transform, placement, output and scope faults")
	site = await _working()
	assert(staging.inventory().add_item(INGOT, 1) == 1)
	await _frames(1)
	assert(not _build(site, &"work", 0.1) and escrow.snapshot().sealed_amount == 5 and site.job.state == ConstructionJob.State.PAUSED)
	site = await _working()
	assert(stock.remove_item(INGOT, 1))
	await _frames(1)
	assert(not _build(site, &"work", 0.1) and escrow.snapshot().sealed_amount == 5)
	site = await _working()
	logistics.free()
	logistics = null
	await _frames(1)
	assert(not _build(site, &"work", 0.1) and escrow.snapshot().sealed_amount == 5 and site.job.state == ConstructionJob.State.PAUSED)
	_pass("O", "custody and service loss retain sealed evidence")
	site = await _working()
	builder.queue_free()
	await _frames(2)
	assert(site.job.state == ConstructionJob.State.PAUSED and execution.snapshot().slot_count == 0 and escrow.snapshot().sealed_amount == 5)
	site = await _working()
	var old_job := site.job
	authority.queue_free()
	await _frames(2)
	assert(old_job.state == ConstructionJob.State.PAUSED and not old_job.set_availability(true, true, true) and not old_job._lifecycle.set_work_multiplier(2.0))
	site = await _working()
	old_job = site.job
	site.queue_free()
	await _frames(2)
	assert(old_job.state == ConstructionJob.State.PAUSED and escrow.snapshot().sealed_amount == 5)
	site = await _working()
	execution.queue_free()
	await _frames(2)
	assert(site.job.state == ConstructionJob.State.PAUSED and escrow.snapshot().sealed_amount == 5)
	execution = null
	site = await _working()
	site.job.job_completed.emit()
	assert(site.job.state == ConstructionJob.State.PAUSED and escrow.snapshot().fault == &"unexpected_completion" and escrow.snapshot().sealed_amount == 5 and _press_count() == 0)
	site = await _working()
	site.job.state_changed.emit(ConstructionJob.State.QUEUED)
	assert(site.job.state == ConstructionJob.State.PAUSED and execution.snapshot().slot_count == 0 and escrow.snapshot().sealed_amount == 5)
	_pass("P", "builder, controller, authority, site loss and unexpected lifecycle signals")
	site = await _working()
	for i: int in range(181):
		if execution.phase == &"completion_pending":
			break
		await _work(site)
	assert(execution.phase == &"completion_pending" and is_equal_approx(site.job._lifecycle.elapsed_seconds, 17.9) and site.job.get_progress() < 1.0 and not site.job.is_complete() and not site.is_completed())
	await _frames(1)
	assert(not _build(site, &"work", 0.1) and execution.snapshot().slot_count == 1 and _press_count() == 0)
	_pass("Q", "nonterminal cap, no completion")
	var receipt: Dictionary = escrow.snapshot().sealed
	await _frames(5)
	_conserved()
	assert(escrow.snapshot().sealed == receipt and site.job._lifecycle.elapsed_seconds == 17.9 and not authority.preflight_snapshot().can_plan and not _build(site, &"dispatch") and not _action(site, &"launch"))
	assert(not site.is_processing() and not site.is_physics_processing() and not execution.is_processing() and not execution.is_physics_processing())
	_pass("R", "conservation and no independent driver")
	assert(passed == 18)
	print("I2B2-B BUILDER EXECUTION SMOKE: 18/18 labeled sections passed")
