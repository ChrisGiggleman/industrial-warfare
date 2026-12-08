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
		authority.enable_construction_completion_verification = c_mode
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

# C is a separate exact fixture; B setup helpers above retain the actual
# logistics/escrow/worker paths and all explicit physics-frame stepping.
func _terminal(site: ConstructionSite, delta: float = 0.1) -> bool:
	return authority.completion_action_for_verification(site, self, &"terminal", delta)

func _post(action: StringName, delta: float = 0.0) -> bool:
	return authority.completion_action_for_verification(null, self, action, delta)

func _cap(site: ConstructionSite) -> void:
	for i: int in range(181):
		if execution.phase == &"completion_pending":
			break
		await _work(site)
	assert(execution.phase == &"completion_pending" and site.job.state == ConstructionJob.State.CONSTRUCTING and site.job._lifecycle.elapsed_seconds == 17.9 and site.job.get_progress() < 1.0 and not site.is_completed())
	assert(execution.snapshot().slot_count == 1 and allocator.get_allocated_units(site) == 7 and _press_count() == 0)

func _cap_site() -> ConstructionSite:
	var site: ConstructionSite = await _working()
	await _cap(site)
	return site

func _assert_preterminal_failure(site: ConstructionSite) -> void:
	assert(authority.i2b2_c_snapshot().quarantined and authority.i2b2_c_snapshot().fault != &"")
	assert(site.job._lifecycle.elapsed_seconds == 17.9 and not site.job.is_complete() and not site.is_completed() and _press_count() == 0)
	assert(escrow.snapshot().sealed_amount == 5 and escrow.snapshot().committed_amount == 0)
	assert(not _terminal(site) and not _post(&"return_begin"))

func _assert_committed(job: ConstructionJob, building: Node3D, original: Dictionary) -> void:
	var snap := escrow.snapshot()
	var receipt: Dictionary = snap.committed
	assert(job.is_complete() and job._lifecycle.state == ConstructionLifecycle.State.COMPLETE and job._lifecycle.elapsed_seconds == 18.0 and job.get_progress() == 1.0)
	assert(snap.sealed == original and original.is_read_only() and snap.sealed_amount == 0 and snap.committed_amount == 5 and snap.pending_liability == 0)
	assert(receipt.is_read_only() and receipt.sealed == original and receipt.job == job and receipt.generation == original.generation and receipt.site_id == original.site_id and receipt.building_id == building.get_instance_id() and receipt.amount == 5 and receipt.item == INGOT and receipt.transform.is_equal_approx(PLACE))
	assert(stock.get_total_amount() == 10 and stock.get_amount(INGOT) == 10 and stock.get_mutation_revision() == 2 and stock._drone_stock_claims.is_empty() and stock._drone_return_claims.is_empty())
	assert(staging.physical_amount() == 0 and staging.inventory().get_mutation_revision() == 2 and drone.cargo_amount() == 0 and builder.cargo_amount() == 0)
	assert(stock.get_total_amount() + staging.physical_amount() + drone.cargo_amount() + builder.cargo_amount() + int(snap.sealed_amount) + int(snap.committed_amount) == 15)

func _assert_building(building: Node3D) -> void:
	assert(is_instance_valid(building) and building.is_inside_tree() and not building.is_queued_for_deletion() and building.get_parent() == world and building.scene_file_path == "res://scenes/buildings/prototype_ammunition_press.tscn")
	assert(building.is_in_group("player_built") and building.global_transform.is_equal_approx(PLACE) and _press_count() == 1)
	var runtime := building.get_node("BuildingRuntime") as BuildingRuntime
	var body := building.get_node("BuildingBody") as StaticBody3D
	var shape := building.get_node("BuildingBody/CollisionShape3D") as CollisionShape3D
	assert(runtime.building_definition == PRESS and body.collision_layer == 6 and not shape.disabled and shape.shape is BoxShape3D)
	assert((building.get_node("InputInventory") as InventoryComponent).get_total_amount() == 0 and (building.get_node("OutputInventory") as InventoryComponent).get_total_amount() == 0)

func _confirm_exit() -> void:
	await _frames(3)
	assert(authority.i2b2_c_snapshot().phase == &"site_exited", str(authority.i2b2_c_snapshot()))
	assert(not _post(&"return_begin") and not _post(&"retire"))
	assert(_post(&"confirm_exit"), str(authority.i2b2_c_snapshot()))
	assert(authority.i2b2_c_snapshot().site_exit.is_read_only() and authority.i2b2_c_snapshot().phase == &"return_ready")

func _returning() -> Node3D:
	var site: ConstructionSite = await _cap_site()
	await _frames(1)
	assert(_terminal(site), str(authority.i2b2_c_snapshot()))
	var building := site._completed_building
	await _confirm_exit()
	await _frames(1)
	assert(_post(&"return_begin"), str(authority.i2b2_c_snapshot()))
	return building

func _return_home() -> void:
	for i: int in range(80):
		if execution.phase == &"home":
			break
		await _frames(1)
		var prior := builder.global_position
		assert(_post(&"return_step", 0.1), str(authority.i2b2_c_snapshot()))
		assert(prior.distance_to(builder.global_position) <= 0.20001)
	assert(execution.phase == &"home" and authority.i2b2_c_snapshot().phase == &"home")
	assert(builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED and builder.global_position.distance_to(Vector3(-3.85, 2, 3.5)) <= 0.00001)

func _checks() -> void:
	var bare := AUTHORITY.new() as MainOrdinaryConstructionAuthorityC5BI2B
	assert(not bare.enable_construction_completion_verification)
	bare.free()
	for packed: PackedScene in [MAIN, I1, I2A]:
		var previous := packed.instantiate()
		var old_authority := previous.get_node_or_null("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
		assert(old_authority == null or not old_authority.enable_construction_completion_verification)
		previous.free()
	_prepare(false)
	await _attach()
	assert(authority.preflight_snapshot().can_plan and not authority._i2b2_c_context())
	authority.enable_construction_completion_verification = true
	assert(not authority.preflight_snapshot().ready and not _terminal(null))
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
	authority.enable_construction_completion_verification = false
	await _attach()
	assert(not authority.preflight_snapshot().ready)
	authority.enable_construction_completion_verification = true
	assert(not authority.preflight_snapshot().ready)
	await _fresh()
	assert(authority.preflight_snapshot().ready and authority._i2b2_c_context() and execution.pristine())
	_pass("A", "default-off, exact startup/root and duplicate authority boundaries")

	var site: ConstructionSite = await _working()
	_conserved()
	assert(site.job.i2b2_c_guarded() and site.job.i2b2_b_guarded() and site.job._lifecycle._i2b2_b_latched)
	assert(PRESS.footprint_tiles == Vector2i(2, 2) and reservations.read_bill(PRESS).amount == 5 and PRESS.construction_seconds == 18.0)
	assert(builder._i2b2_b_role_latched and not drone._i2b2_b_role_latched and execution.arrival_proof() and execution.snapshot().slot_count == 1)
	assert(site.job.state == ConstructionJob.State.CONSTRUCTING and site.job.get_progress() == 0.0 and site.job.get_wait_reasons().is_empty())
	assert(allocator.get_allocated_units(site) == 7 and allocator.spare_generation_for(hub.get_power_node()) == 5 and drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED)
	_pass("B", "real original plan, logistics, escrow, finite grant and physical builder slot")

	assert(not _terminal(site) and not _post(&"return_begin"))
	await _cap(site)
	var job := site.job
	var gen := authority._guard_token
	var slot := execution.slot_token()
	job.advance(1.0)
	job._lifecycle.advance(1.0)
	job._lifecycle._complete()
	job._lifecycle.construction_completed.emit()
	site._finish_construction()
	assert(not job.i2b2_c_finish_original(authority, gen, slot, 0.1) and not job._lifecycle.i2b2_c_advance_terminal(job, gen, 0.1))
	assert(not site.i2b2_c_prepare_candidate(authority, gen) and not site.i2b2_c_activate_original(authority, gen) and not escrow.commit_original(authority, authority._a_token, site, null))
	assert(job._lifecycle.elapsed_seconds == 17.9 and not job.is_complete() and _press_count() == 0 and not _build(site, &"work", 0.1))
	assert(not authority.i2b2_c_snapshot().quarantined)
	_pass("C", "actual B cap and generic, direct and synthetic clock completion denial")

	assert(not _terminal(site), "same-frame terminal must not follow last B quantum")
	for invalid: float in [0.0, -0.1, INF, NAN, 0.101, 0.05]:
		assert(not _terminal(site, invalid))
	await _frames(2)
	assert(not authority.completion_action_for_verification(site, world, &"terminal", 0.1))
	var foreign := ConstructionSite.new()
	assert(foreign.setup_with_definition_job(PRESS))
	assert(not _terminal(foreign))
	foreign.free()
	assert(job._lifecycle.elapsed_seconds == 17.9 and not authority.i2b2_c_snapshot().quarantined)
	_pass("D", "terminal caller, identity, finite delta, exact remainder and frame guards")

	for trial: int in range(7):
		site = await _cap_site()
		match trial:
			0: site.global_position += Vector3(1, 0, 0)
			1: builder.global_position += Vector3(0.2, 0, 0)
			2: assert(hub.set_generator_enabled(false))
			3: assert(stock.remove_item(INGOT, 1))
			4: assert(staging.inventory().add_item(INGOT, 1) == 1)
			5: allocator._requests[0]["demand"] = 8
			6: execution._slot = RefCounted.new()
		await _frames(1)
		assert(not _terminal(site))
		_assert_preterminal_failure(site)
		if trial == 5:
			assert(allocator._requests.size() == 1 and allocator._requests[0].demand == 8)
	_pass("E", "preterminal geometry, worker, blackout, source, stage, allocation and slot faults")

	site = await _cap_site()
	var definition: BuildingDefinition = site.target_definition
	assert(definition == PRESS)
	var original_scene: PackedScene = definition.building_scene
	var wrong_scene := PackedScene.new()
	var wrong_root := Node.new()
	assert(wrong_scene.pack(wrong_root) == OK)
	wrong_root.free()
	definition.building_scene = wrong_scene
	await _frames(1)
	var candidate_result := _terminal(site)
	definition.building_scene = original_scene
	assert(not candidate_result)
	_assert_preterminal_failure(site)
	assert(not is_instance_valid(site._i2b2_c_candidate) and not site._collision.disabled)
	_pass("F", "wrong authored building candidate denied before irreversible mutation")

	site = await _cap_site()
	job = site.job
	gen = authority._guard_token
	slot = execution.slot_token()
	var sealed: Dictionary = escrow.snapshot().sealed
	var old_site_ref: WeakRef = weakref(site)
	var old_body_ref: WeakRef = weakref(site.get_node("ReservedFootprint"))
	var events: Array[String] = []
	var reentry := [false, false]
	job._lifecycle.progress_changed.connect(func(p: float) -> void:
		if p == 1.0:
			events.append("progress")
			reentry[0] = _terminal(site)
	)
	job.state_changed.connect(func(state: int) -> void:
		if state == ConstructionJob.State.COMPLETE:
			events.append("state")
	)
	job.job_completed.connect(func() -> void: events.append("job"))
	job._lifecycle.construction_completed.connect(func() -> void: events.append("clock"))
	site.building_completed.connect(func(_building: Node3D) -> void:
		events.append("building")
		reentry[1] = _terminal(site)
	)
	await _frames(1)
	assert(_terminal(site), str(authority.i2b2_c_snapshot()))
	assert(job.is_complete() and job._lifecycle.state == ConstructionLifecycle.State.COMPLETE and job._lifecycle.elapsed_seconds == 18.0 and job.get_progress() == 1.0 and authority.i2b2_c_snapshot().state_seen and authority.i2b2_c_snapshot().job_seen)
	_pass("G", "one authorized terminal clock quantum and original COMPLETE job")

	var building := site._completed_building
	_assert_building(building)
	assert(site._collision.disabled and site.is_queued_for_deletion() and site._i2b2_c_finalized and authority.i2b2_c_snapshot().building_seen)
	assert(not site.i2b2_c_activate_original(authority, gen) and not site.i2b2_c_finalize_site(authority, gen))
	_pass("H", "actual authored Press, runtime, registration, transform and guarded footprint removal")

	assert(events == ["progress", "state", "job", "clock", "building"], str(events))
	assert(not reentry[0] and not reentry[1] and not authority.i2b2_c_snapshot().quarantined)
	_pass("I", "one of each ordered synchronous event and denied nested terminal actions")

	_assert_committed(job, building, sealed)
	assert(authority.i2b2_c_snapshot().completion.is_read_only() and authority.i2b2_c_snapshot().completion.commit == escrow.snapshot().committed)
	assert(not escrow.matches_sealed(authority, authority._a_token))
	_pass("J", "one immutable commitment, historical seal and conserved actual stock")

	assert(allocator._requests.is_empty() and allocator.get_allocations().is_empty() and allocator.spare_generation_for(hub.get_power_node()) == 12)
	assert(execution.snapshot().slot_count == 0 and job._i2b2_c_released and job._i2b2_b_slot == null and not job._power_available and not job._materials_available and not job._workers_available and job.is_complete())
	assert(not allocator.i2b_a_release_original(authority, gen, site) and not _post(&"return_begin") and not _post(&"retire"))
	_pass("K", "exact original request and exclusive slot released, job remains COMPLETE")

	await _confirm_exit()
	assert(not is_instance_valid(old_site_ref.get_ref()) and not is_instance_valid(old_body_ref.get_ref()) and _sites().is_empty())
	assert(authority.i2b2_c_snapshot().escrow_exit_seen and authority.i2b2_c_snapshot().builder_exit_seen)
	_assert_building(building)
	var ray := PhysicsRayQueryParameters3D.create(PLACE.origin + Vector3(0, 1.5, 0), PLACE.origin + Vector3(0, 0.1, 0), 6)
	var hit := world.get_world_3d().direct_space_state.intersect_ray(ray)
	assert(hit.get("collider") == building.get_node("BuildingBody"))
	_pass("L", "actual authorized tree exit and physical/process absence of old footprint")

	assert(not _terminal(null) and not job.i2b2_c_finish_original(authority, gen, slot, 0.1) and not job._lifecycle.i2b2_c_advance_terminal(job, gen, 0.1))
	assert(not escrow.commit_original(authority, authority._a_token, null, building) and not execution.acquire_slot() and not job.set_availability(true, true, true) and not job.cancel() and not _build(null, &"dispatch"))
	assert(_press_count() == 1 and escrow.snapshot().committed.amount == 5 and not authority.i2b2_c_snapshot().quarantined)
	_pass("M", "no replay of completion, commitment, slot or legacy mutation")

	var prior := builder.global_position
	assert(not builder.i2b2_c_begin_return(execution, authority._i2b2_b_token, authority.i2b2_c_snapshot().completion))
	await _frames(1)
	assert(_post(&"return_begin"), str(authority.i2b2_c_snapshot()))
	assert(builder.global_position == prior and builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING and not _post(&"retire") and not _post(&"return_begin"))
	_pass("N", "return only after activation, commitment, release and confirmed site exit")

	assert(not _post(&"return_step", 0.1))
	for invalid: float in [0.0, -0.1, INF, NAN, 0.101]:
		assert(not _post(&"return_step", invalid))
	assert(not authority.completion_action_for_verification(null, world, &"return_step", 0.1))
	await _frames(1)
	assert(_post(&"return_step", 0.1), str(authority.i2b2_c_snapshot()))
	assert(prior.distance_to(builder.global_position) > 0.0 and prior.distance_to(builder.global_position) <= 0.20001 and not _post(&"return_step", 0.1))
	prior = builder.global_position
	await _frames(4)
	assert(builder.global_position == prior)
	await _return_home()
	_pass("O", "actual bounded physical return, duplicate/invalid tick denial and no independent movement")

	assert(execution.i2b2_c_matches_completed(authority, authority._i2b2_b_token, authority.i2b2_c_snapshot().completion))
	assert(builder.i2b2_c_home_proof(execution, authority._i2b2_b_token, authority.i2b2_c_snapshot().completion) and builder.cargo_amount() == 0 and drone.cargo_amount() == 0 and drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED)
	assert(not builder.grants_worker_readiness() and not builder.advance_flight(0.1) and not builder.i2b2_c_return_step(execution, authority._i2b2_b_token, authority.i2b2_c_snapshot().completion, 0.1))
	_pass("P", "original berth arrival and no generic rearm or reassignment")

	await _frames(1)
	assert(_post(&"retire"), str(authority.i2b2_c_snapshot()))
	var retired := authority.i2b2_c_snapshot()
	assert(retired.phase == &"retired" and not retired.active_job and retired.retirement.is_read_only() and retired.retirement.completion == retired.completion and retired.retirement.site_exit == retired.site_exit and retired.retirement.home.is_equal_approx(Vector3(-3.85, 2, 3.5)))
	assert(job.is_complete() and not _post(&"retire") and not _post(&"return_step", 0.1) and not authority.preview_planned_admission(PRESS, OTHER, wi) and authority.begin_plan(PRESS, OTHER, wi) == null)
	_pass("Q", "successful retirement clears active job, retains evidence and rejects a second mission")

	# Fresh worlds: direct unexpected job signal; premature site exit; then
	# irreversible clock, activation and committed material boundaries.
	site = await _cap_site()
	site.job.job_completed.emit()
	assert(authority.i2b2_c_snapshot().quarantined and escrow.snapshot().committed_amount == 0 and _press_count() == 0)
	site = await _cap_site()
	job = site.job
	site.queue_free()
	await _frames(3)
	assert(authority.i2b2_c_snapshot().quarantined and not job.is_complete() and escrow.snapshot().sealed_amount == 5 and _press_count() == 0)
	site = await _cap_site()
	job = site.job
	job._lifecycle.progress_changed.connect(func(p: float) -> void:
		if p == 1.0:
			hub.set_generator_enabled(false)
	)
	await _frames(1)
	assert(not _terminal(site) and authority.i2b2_c_snapshot().quarantined and job._lifecycle.elapsed_seconds == 18.0 and job._lifecycle.state == ConstructionLifecycle.State.COMPLETE and not job.is_complete())
	assert(escrow.snapshot().sealed_amount == 5 and escrow.snapshot().committed_amount == 0 and _press_count() == 0 and not is_instance_valid(site._i2b2_c_candidate))
	assert(not _terminal(site) and not _post(&"return_begin"))
	site = await _cap_site()
	job = site.job
	site.building_completed.connect(func(_building: Node3D) -> void:
		allocator._requests[0]["demand"] = 8
	)
	await _frames(1)
	assert(not _terminal(site) and authority.i2b2_c_snapshot().quarantined and job.is_complete() and site.is_completed() and _press_count() == 1)
	assert(escrow.snapshot().sealed_amount == 5 and escrow.snapshot().committed_amount == 0 and allocator._requests.size() == 1 and allocator._requests[0].demand == 8 and not _terminal(site))
	site = await _cap_site()
	await _frames(1)
	assert(_terminal(site), str(authority.i2b2_c_snapshot()))
	building = site._completed_building
	var committed: Dictionary = escrow.snapshot().committed
	allocator._requests.append({"site": weakref(site), "demand": 8, "order": 999})
	await _frames(3)
	assert(not _post(&"confirm_exit") and authority.i2b2_c_snapshot().quarantined and escrow.snapshot().committed == committed and escrow.snapshot().committed_amount == 5 and allocator._requests.size() == 1 and _press_count() == 1 and not _post(&"return_begin"))
	_pass("R", "unexpected signals/exits and irreversible partial-terminal failures retain actual evidence")

	building = await _returning()
	committed = escrow.snapshot().committed
	builder.global_position += Vector3(0.2, 0, 0)
	await _frames(1)
	assert(not _post(&"return_step", 0.1) and authority.i2b2_c_snapshot().quarantined and escrow.snapshot().committed == committed and not _post(&"retire"))
	building = await _returning()
	committed = escrow.snapshot().committed
	building.queue_free()
	await _frames(2)
	assert(not _post(&"return_step", 0.1) and authority.i2b2_c_snapshot().quarantined and escrow.snapshot().committed == committed and not _post(&"retire"))
	building = await _returning()
	committed = escrow.snapshot().committed
	builder.queue_free()
	await _frames(2)
	assert(authority.i2b2_c_snapshot().quarantined and escrow.snapshot().committed == committed and not _post(&"retire"))
	_pass("S", "postcommit worker transform, building and original worker loss stop return/retirement")

	site = await _cap_site()
	job = site.job
	sealed = escrow.snapshot().sealed
	await _frames(1)
	assert(_terminal(site), str(authority.i2b2_c_snapshot()))
	building = site._completed_building
	await _confirm_exit()
	await _frames(1)
	assert(_post(&"return_begin"))
	await _return_home()
	await _frames(1)
	assert(_post(&"retire"))
	retired = authority.i2b2_c_snapshot()
	await _frames(5)
	_assert_building(building)
	_assert_committed(job, building, sealed)
	assert(authority.i2b2_c_snapshot() == retired and retired.phase == &"retired" and not retired.active_job and not retired.quarantined and _sites().is_empty())
	assert(allocator._requests.is_empty() and allocator.spare_generation_for(hub.get_power_node()) == 12 and execution.snapshot().slot_count == 0 and execution.phase == &"retired" and builder.global_position.distance_to(Vector3(-3.85, 2, 3.5)) <= 0.00001)
	assert(not authority.is_processing() and not authority.is_physics_processing() and not execution.is_processing() and not execution.is_physics_processing())
	_pass("T", "complete fresh end-to-end construction and final stable conservation/retirement")
	assert(passed == 20)
	print("I2B2-C CONSTRUCTION COMPLETION SMOKE: 20/20 labeled sections passed")
