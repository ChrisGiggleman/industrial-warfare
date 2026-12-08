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
var recovery: MainConstructionRecoveryC5BI2C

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
	recovery = null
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
		authority.enable_recovery_verification = c_mode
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
	recovery = MainConstructionRecoveryC5BI2C.new()
	recovery.name = "RecoveryVerification"
	recovery.enable_recovery_verification = c_mode
	world.add_child(recovery)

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

# Partial implementation checkpoint: power-recovery subtrials only.
# Not the final approved 24-label recovery suite. No distinct inventory credit.
func _recover(site: ConstructionSite, action: StringName, delta: float = 0.0) -> bool:
	return recovery.request(authority, self, site, action, delta)

func _recovery_fly(site: ConstructionSite, action: StringName, target_phase: StringName, elapsed: float) -> void:
	for i: int in range(80):
		if execution.phase == target_phase:
			return
		await _frames(1)
		var prior := builder.global_position
		assert(_recover(site, action, 0.1), str(authority.i2c_power_snapshot()))
		assert(prior.distance_to(builder.global_position) <= 0.20001)
		assert(site.job._lifecycle.elapsed_seconds == elapsed)
		assert(not _recover(site, action, 0.1))
	assert(false, "I2C bounded flight did not arrive")

func _checks() -> void:
	await _fresh()
	var site: ConstructionSite = await _working()
	var job := site.job
	var generation := authority._guard_token
	var old_slot := execution.slot_token()
	var sealed: Dictionary = escrow.snapshot().sealed
	assert(recovery.exact_context(authority, self))
	var disabled_probe := MainConstructionRecoveryC5BI2C.new()
	add_child(disabled_probe)
	assert(not disabled_probe._enabled_at_start)
	disabled_probe.enable_recovery_verification = true
	assert(not disabled_probe.request(authority, self, site, &"pause"))
	disabled_probe.free()
	recovery.enable_recovery_verification = false
	assert(not _recover(site, &"pause"))
	recovery.enable_recovery_verification = true
	assert(not authority.i2c_power_action_for_verification(recovery, self, site, &"pause", 0.0))
	assert(not _recover(site, &"pause"))
	_pass("P1", "Exact default-off recovery scope and consumed fixture request")
	for i: int in range(10):
		await _frames(1)
		assert(_build(site, &"work", 0.1))
	var elapsed := job._lifecycle.elapsed_seconds
	assert(elapsed > 0.0 and elapsed < 17.9 and allocator.get_allocated_units(site) == 7)
	assert(hub.set_generator_enabled(false))
	await _frames(1)
	assert(allocator.get_allocated_units(site) == 0)
	assert(not _build(site, &"work", 0.1))
	assert(_recover(site, &"pause"), str(authority.i2c_power_snapshot()))
	assert(job.state == ConstructionJob.State.PAUSED and not job._i2b2_b_invalidated and job._lifecycle.elapsed_seconds == elapsed and execution.slot_token() == null)
	assert(escrow.snapshot().sealed == sealed and escrow.snapshot().sealed_amount == 5)
	assert(authority._a_allocation_order >= 0 and allocator._requests.size() == 1)
	_pass("P2", "Real zero allocation pauses original job and retains sealed custody")
	await _recovery_fly(site, &"park_step", &"i2c_parked", elapsed)
	assert(builder.global_position.distance_to(Vector3(-3.85, 2, 3.5)) <= 0.00001)
	assert(builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED)
	assert(not _recover(site, &"resume_begin"))
	assert(not job.set_availability(true, true, true))
	job.advance(1.0)
	job._lifecycle.advance(1.0)
	await _frames(3)
	assert(job._lifecycle.elapsed_seconds == elapsed and not _build(site, &"work", 0.1))
	_pass("P3", "Physical parking, independent-frame freeze and legacy work denial")
	assert(hub.set_generator_enabled(true))
	await _frames(1)
	assert(allocator.get_allocated_units(site) == 7)
	assert(not _recover(site, &"resume_grant"))
	assert(_recover(site, &"resume_begin"))
	assert(not _build(site, &"work", 0.1))
	assert(not _recover(site, &"resume_grant"))
	_pass("P4", "Restored power does not grant work before physical arrival")
	await _frames(1)
	assert(_recover(site, &"resume_step", 0.1))
	assert(hub.set_generator_enabled(false))
	await _frames(1)
	assert(not _recover(site, &"resume_step", 0.1))
	assert(_recover(site, &"repark"))
	await _recovery_fly(site, &"park_step", &"i2c_parked", elapsed)
	assert(job._lifecycle.elapsed_seconds == elapsed and escrow.snapshot().sealed == sealed)
	_pass("P5", "Second loss during resumption returns to original berth")
	assert(hub.set_generator_enabled(true))
	await _frames(1)
	assert(_recover(site, &"resume_begin"))
	await _recovery_fly(site, &"resume_step", &"i2c_resume_arrived", elapsed)
	await _frames(1)
	assert(_recover(site, &"resume_grant"), str(authority.i2c_power_snapshot()))
	assert(job.state == ConstructionJob.State.CONSTRUCTING and job._lifecycle.elapsed_seconds == elapsed and site.job == job and authority._guard_token == generation)
	assert(execution.slot_token() != null and execution.slot_token() != old_slot and job._i2b2_b_slot == execution.slot_token())
	assert(not authority.i2c_power_snapshot().open and authority.i2c_power_snapshot().history.size() == 1)
	_pass("P6", "Original job resumes with fresh slot and unchanged elapsed time")
	await _frames(1)
	assert(_build(site, &"work", 0.1))
	var resumed_elapsed := job._lifecycle.elapsed_seconds
	assert(resumed_elapsed > elapsed)
	assert(hub.set_generator_enabled(false))
	await _frames(1)
	assert(_recover(site, &"pause"))
	await _recovery_fly(site, &"park_step", &"i2c_parked", resumed_elapsed)
	assert(hub.set_generator_enabled(true))
	await _frames(1)
	assert(_recover(site, &"resume_begin"))
	await _recovery_fly(site, &"resume_step", &"i2c_resume_arrived", resumed_elapsed)
	await _frames(1)
	assert(_recover(site, &"resume_grant"))
	assert(authority.i2c_power_snapshot().history.size() == 2 and escrow.snapshot().sealed == sealed)
	assert(stock.get_amount(INGOT) == 10 and drone.cargo_amount() == 0 and staging.physical_amount() == 0)
	_pass("P7", "Repeated outage and resumption conserve original five-ingot bill")
	await _cap(site)
	await _frames(1)
	assert(_terminal(site), str(authority.i2b2_c_snapshot()))
	var building := site._completed_building
	assert(is_instance_valid(building) and job.is_complete() and escrow.snapshot().committed_amount == 5)
	await _confirm_exit()
	await _frames(1)
	assert(_post(&"return_begin"))
	await _return_home()
	await _frames(1)
	assert(_post(&"retire"))
	assert(authority.i2b2_c_snapshot().phase == &"retired" and stock.get_amount(INGOT) == 10 and _press_count() == 1)
	assert(allocator._requests.is_empty() and execution.slot_token() == null)
	_pass("P8", "Actual terminal construction and successful return after resumption")
	assert(passed == 8)
	print("I2C-A POWER RECOVERY PARTIAL SMOKE: 8/8 subtrials passed (not final 24-section acceptance)")
	await _cancel_checks()


func _cancel_fly(site: ConstructionSite, action: StringName, phase: StringName) -> void:
	for i: int in range(80):
		if authority.i2c_cancel_snapshot().phase == phase:
			return
		await _frames(1)
		var before := drone.global_position
		assert(_recover(site, action, 0.1), str(authority.i2c_cancel_snapshot()))
		assert(before.distance_to(drone.global_position) <= 0.20001)
		assert(not _recover(site, action, 0.1))
	assert(false, "cancel recovery flight did not arrive")

func _cancel_checks() -> void:
	for sealed_mode: bool in [false, true]:
		var site: ConstructionSite
		if sealed_mode:
			site = await _sealed_site()
		else:
			site = await _parked()
		var job := site.job
		var original_sealed: Dictionary = escrow.snapshot().sealed
		await _frames(1)
		assert(not _recover(site, &"cancel_pickup"))
		assert(_recover(site, &"cancel_begin"), str(authority.i2c_cancel_snapshot()))
		assert(stock.get_total_amount() == 10 and staging.physical_amount() == 5 and escrow.snapshot().sealed_amount == 0 and drone.cargo_amount() == 0)
		assert(escrow.snapshot().sealed == original_sealed and stock._drone_return_claims.size() == 1)
		assert(not _escrow_action(site) and not _build(site, &"dispatch") and not _recover(site, &"cancel_begin"))
		_pass("P11" if sealed_mode else "P9", "Guarded cancellation intent, original destination capacity and staged custody")
		await _cancel_fly(site, &"cancel_to_stage", &"at_stage")
		await _frames(1)
		assert(_recover(site, &"cancel_pickup"), str(authority.i2c_cancel_snapshot()))
		assert(staging.physical_amount() == 0 and drone.cargo_amount() == 5 and stock.get_total_amount() == 10)
		assert(not _recover(site, &"cancel_pickup"))
		await _cancel_fly(site, &"cancel_to_dock", &"at_dock")
		await _frames(1)
		assert(_recover(site, &"cancel_deposit"), str(authority.i2c_cancel_snapshot()))
		assert(stock.get_total_amount() == 15 and drone.cargo_amount() == 0 and stock._drone_return_claims.is_empty())
		await _cancel_fly(site, &"cancel_to_home", &"home")
		await _frames(1)
		assert(_recover(site, &"cancel_finish"), str(authority.i2c_cancel_snapshot()))
		await _frames(3)
		assert(_recover(null, &"cancel_confirm"), str(authority.i2c_cancel_snapshot()))
		assert(job.state == ConstructionJob.State.CANCELLED and not is_instance_valid(site) and _press_count() == 0 and authority.i2c_cancel_snapshot().receipt.is_read_only())
		assert(not _recover(null, &"cancel_confirm") and stock.get_total_amount() == 15)
		_pass("P12" if sealed_mode else "P10", "Physical pickup, guarded return deposit, home and actual site retirement")
	assert(passed == 12)
	print("I2C-A PARTIAL RECOVERY SMOKE: 12/12 provisional subtrials passed (not final 24-section acceptance)")
	await _expanded_cancel_checks()


func _finish_cancel_flight(site: ConstructionSite, with_stage: bool, external_balance: int = 0) -> void:
	if with_stage:
		await _cancel_fly(site, &"cancel_to_stage", &"at_stage")
		await _frames(1)
		assert(_recover(site, &"cancel_pickup"))
	if authority.i2c_cancel_snapshot().phase == &"loaded":
		await _cancel_fly(site, &"cancel_to_dock", &"at_dock")
		await _frames(1)
		assert(_recover(site, &"cancel_deposit"))
	await _cancel_fly(site, &"cancel_to_home", &"home")
	await _frames(1)
	assert(_recover(site, &"cancel_finish"), str(authority.i2c_cancel_snapshot()))
	await _frames(3)
	assert(_recover(null, &"cancel_confirm"), str(authority.i2c_cancel_snapshot()))
	assert(not is_instance_valid(site) and stock.get_total_amount() == 15 + external_balance and drone.cargo_amount() == 0 and _press_count() == 0)

func _expanded_cancel_checks() -> void:
	var site: ConstructionSite = await _working()
	var job := site.job
	await _work(site)
	var elapsed := job._lifecycle.elapsed_seconds
	await _frames(1)
	assert(_recover(site, &"cancel_begin"), str(authority.i2c_cancel_snapshot()))
	assert(job.state == ConstructionJob.State.PAUSED and job._i2c_cancel_frozen and job._lifecycle.elapsed_seconds == elapsed and execution.slot_token() == null)
	assert(allocator._requests.is_empty() and allocator.spare_generation_for(hub.get_power_node()) == 12 and not _build(site, &"work", 0.1) and not _terminal(site))
	_pass("P13", "Active construction cancellation revokes work and exact allocation")
	await _cancel_fly(site, &"cancel_to_stage", &"at_stage")
	await _frames(1)
	assert(_recover(site, &"cancel_pickup"))
	await _cancel_fly(site, &"cancel_to_dock", &"at_dock")
	await _frames(1)
	assert(_recover(site, &"cancel_deposit"))
	await _cancel_fly(site, &"cancel_to_home", &"home")
	await _frames(1)
	assert(not _recover(site, &"cancel_finish"))
	await _recovery_fly(site, &"cancel_builder_step", &"i2c_parked", elapsed)
	await _frames(1)
	assert(_recover(site, &"cancel_finish"))
	await _frames(3)
	assert(_recover(null, &"cancel_confirm") and job.state == ConstructionJob.State.CANCELLED and job._lifecycle.elapsed_seconds == elapsed and stock.get_total_amount() == 15 and _press_count() == 0)
	_pass("P14", "Both actual drones must be home before active cancellation retirement")
	site = await _working()
	job = site.job
	await _work(site)
	elapsed = job._lifecycle.elapsed_seconds
	assert(hub.set_generator_enabled(false))
	await _frames(1)
	assert(_recover(site, &"pause"))
	await _frames(1)
	assert(_recover(site, &"cancel_begin"), str(authority.i2c_cancel_snapshot()))
	assert(not _recover(site, &"resume_begin") and allocator._requests.is_empty() and job._i2c_cancel_frozen)
	await _recovery_fly(site, &"cancel_builder_step", &"i2c_parked", elapsed)
	await _finish_cancel_flight(site, true)
	assert(job.state == ConstructionJob.State.CANCELLED and job._lifecycle.elapsed_seconds == elapsed)
	_pass("P15", "Outage-paused cancellation preserves progress and retires without restoring power")
	await _fresh()
	site = await _queue()
	assert(_action(site, &"launch"))
	await _frames(1)
	assert(_action(site, &"step", 0.1))
	await _frames(1)
	assert(_recover(site, &"cancel_begin"), str(authority.i2c_cancel_snapshot()))
	assert(stock.get_total_amount() == 15 and stock._drone_stock_claims.is_empty() and stock._drone_return_claims.is_empty() and drone.cargo_amount() == 0)
	await _finish_cancel_flight(site, false)
	_pass("P16", "Unpicked in-flight cancellation releases claim without inventory credit")
	await _fresh()
	site = await _queue()
	await _loaded(site)
	assert(_action(site, &"begin_delivery"))
	await _frames(1)
	assert(_action(site, &"step", 0.1))
	await _frames(1)
	assert(_recover(site, &"cancel_begin"), str(authority.i2c_cancel_snapshot()))
	assert(drone.cargo_amount() == 5 and staging.physical_amount() == 0 and stock.get_total_amount() == 10)
	await _finish_cancel_flight(site, false)
	_pass("P17", "Loaded in-flight cancellation returns actual cargo without a second pickup")
	await _fresh()
	site = await _queue()
	await _loaded(site)
	await _frames(1)
	assert(_recover(site, &"cancel_capacity_fill"))
	assert(stock.get_total_amount() == 36 and drone.cargo_amount() == 5)
	await _frames(1)
	assert(_recover(site, &"cancel_begin"), str(authority.i2c_cancel_snapshot()))
	assert(authority.i2c_cancel_snapshot().phase == &"capacity_wait" and stock._drone_return_claims.is_empty() and drone.cargo_amount() == 5)
	var waiting_pos := drone.global_position
	await _frames(3)
	assert(not _recover(site, &"cancel_retry") and not _recover(site, &"cancel_to_dock", 0.1) and waiting_pos == drone.global_position)
	await _frames(1)
	assert(_recover(site, &"cancel_capacity_drain") and stock.get_total_amount() == 35)
	await _frames(1)
	assert(_recover(site, &"cancel_retry") and stock._drone_return_claims.size() == 1)
	await _finish_cancel_flight(site, false, 25)
	assert(stock.get_total_amount() == 40 and reservations._d_aux_balance == 25)
	_pass("P18", "Full destination waiting, audited external drain and guarded return retry")
	assert(passed == 18)
	await _cancel_edge_checks()


func _cancel_edge_checks() -> void:
	await _fresh()
	var site := _plan()
	var job := site.job
	await _frames(3)
	assert(authority.cancel_planned_site(site, wi))
	await _frames(5)
	assert(not is_instance_valid(site) and job.state == ConstructionJob.State.CANCELLED and stock.get_total_amount() == 15 and stock._drone_stock_claims.is_empty())
	site = await _queue()
	job = site.job
	assert(stock.get_reserved_amount(INGOT) == 5)
	assert(authority.cancel_planned_site(site, wi))
	await _frames(5)
	assert(not is_instance_valid(site) and job.state == ConstructionJob.State.CANCELLED and stock.get_total_amount() == 15 and stock._drone_stock_claims.is_empty())
	_pass("P19", "Planned and reserved-unpicked cancellation without physical credit")
	site = await _allocated_site()
	job = site.job
	assert(_build(site, &"dispatch"))
	await _frames(1)
	assert(_build(site, &"step", 0.1))
	await _frames(1)
	assert(_recover(site, &"cancel_begin"), str(authority.i2c_cancel_snapshot()))
	assert(job.state == ConstructionJob.State.QUEUED and job._i2c_cancel_frozen and execution.slot_token() == null and allocator._requests.is_empty())
	await _recovery_fly(site, &"cancel_builder_step", &"i2c_parked", 0.0)
	await _finish_cancel_flight(site, true)
	assert(job.state == ConstructionJob.State.CANCELLED)
	_pass("P20", "Cancellation during builder outbound flight")
	site = await _working()
	job = site.job
	await _cap(site)
	await _frames(1)
	assert(_recover(site, &"cancel_begin"), str(authority.i2c_cancel_snapshot()))
	assert(not _terminal(site) and job._lifecycle.elapsed_seconds == 17.9 and _press_count() == 0)
	await _recovery_fly(site, &"cancel_builder_step", &"i2c_parked", 17.9)
	await _finish_cancel_flight(site, true)
	assert(job.state == ConstructionJob.State.CANCELLED and escrow.snapshot().committed_amount == 0)
	_pass("P21", "Cancellation wins before irreversible final tick; no completion or refund duplication")
	site = await _parked()
	await _frames(1)
	assert(_recover(site, &"cancel_capacity_fill"))
	await _frames(1)
	assert(_recover(site, &"cancel_begin"))
	assert(authority.i2c_cancel_snapshot().phase == &"capacity_wait" and staging.physical_amount() == 5 and drone.cargo_amount() == 0)
	await _frames(1)
	assert(not _recover(site, &"cancel_pickup") and not _recover(site, &"cancel_retry"))
	assert(_recover(site, &"cancel_capacity_drain"))
	await _frames(1)
	assert(_recover(site, &"cancel_retry"))
	await _finish_cancel_flight(site, true, 25)
	_pass("P22", "Staged material remains protected during insufficient return capacity")
	assert(passed == 22)
	print("I2C-A EXPANDED PARTIAL RECOVERY SMOKE: 22/22 provisional subtrials passed (not final 24-section acceptance)")
