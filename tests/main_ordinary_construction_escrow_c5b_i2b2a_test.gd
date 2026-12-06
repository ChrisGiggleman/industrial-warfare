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

func _checks() -> void:
	# A — scope, startup latch, competing service and foreign world.
	var bare := AUTHORITY.new() as MainOrdinaryConstructionAuthorityC5BI2B
	var bare_escrow := MainConstructionEscrowC5BI2B2A.new()
	assert(not bare.enable_escrow_verification and not bare_escrow.enable_escrow_verification)
	bare.free()
	bare_escrow.free()
	_prepare(false)
	await _attach()
	assert(authority.preflight_snapshot().can_plan)
	authority.enable_escrow_verification = true
	assert(not authority.preflight_snapshot().ready and not authority._a_context())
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
	var competing := MainConstructionEscrowC5BI2B2A.new()
	world.add_child(competing)
	await _attach()
	assert(not authority.preflight_snapshot().ready and stock.get_total_amount() == 0)
	await _clear()
	_prepare()
	escrow.free()
	escrow = null
	await _attach()
	assert(not authority.preflight_snapshot().ready and stock.get_total_amount() == 0)
	await _fresh()
	assert(authority._a_context() and authority.preflight_snapshot().can_plan and escrow.pristine())
	_pass("A", "Exact opt-in startup scope, foreign and competing service denial")
	# B — original authored definition and inactive worker/power boundary.
	var site: ConstructionSite = await _queue()
	assert(PRESS.footprint_tiles == Vector2i(2, 2) and is_equal_approx(PRESS.construction_seconds, 18.0))
	assert(reservations.read_bill(PRESS).amount == 5 and reservations.read_bill(PRESS).item == INGOT)
	assert(site.job.i2b_a_guarded() and hub.rated_generation == 12 and allocator._requests.is_empty())
	assert(drone._i2b_c_scope_latched and builder._i2b_c_scope_latched and not builder._i2b_c_logistics_latched)
	assert(not _escrow_action(site, &"allocate"))
	_pass("B", "Authored bill, duration, footprint and original roles")
	# C — actual physical delivery and return.
	await _delivered(site)
	assert(_action(site, &"home"))
	await _fly(site, &"parked")
	_balance(10, 0, 0, 5, 2)
	assert(reservations._picked_receipt.is_read_only() and logistics.i2b_a_delivered_parked_proof(authority))
	_pass("C", "Physical delivery and home parking with immutable pickup")
	# D — early, foreign and invalid outcome admission.
	await _fresh()
	site = await _queue()
	assert(not _escrow_action(site))
	assert(not authority.escrow_action_for_verification(site, wi, &"seal"))
	assert(not authority.escrow_action_for_verification(null, self, &"seal"))
	var wrong_site := ConstructionSite.new()
	assert(wrong_site.setup_with_definition_job(PRESS))
	assert(not authority.escrow_action_for_verification(wrong_site, self, &"seal"))
	assert(not escrow.bind_original(authority, site, wrong_site.job, authority._guard_token, RefCounted.new()))
	wrong_site.free()
	assert(not escrow.bind_original(authority, site, site.job, RefCounted.new(), RefCounted.new()))
	assert(_action(site, &"launch") and not _action(site, &"abort_empty"))
	await _fly(site, &"at_pickup")
	assert(_action(site, &"collect") and not _action(site, &"abort_loaded"))
	assert(_action(site, &"begin_delivery"))
	await _fly(site, &"at_delivery")
	assert(_action(site, &"unload") and not _escrow_action(site))
	assert(_action(site, &"home"))
	await _fly(site, &"parked")
	# Deliberate negative identity/outcome tamper, not an authorized abort.
	logistics._d_outcome = &"empty_abort"
	assert(not _escrow_action(site) and staging.physical_amount() == 5 and escrow.snapshot().sealed_amount == 0)
	_pass("D", "Early, foreign, stale generation and non-successful mission denied")
	# E — real geometry, bill, dock, receiver and revision guards.
	site = await _parked()
	site.footprint = Vector2i(1, 1)
	assert(not _escrow_action(site) and staging.physical_amount() == 5)
	site = await _parked()
	var line := PRESS.construction_materials[0]
	line.amount = 4
	var accepted_bill := _escrow_action(site)
	line.amount = 5
	assert(not accepted_bill and staging.physical_amount() == 5)
	site = await _parked()
	dock.position.x += 0.2
	assert(not _escrow_action(site) and staging.physical_amount() == 5)
	site = await _parked()
	staging.marker().position.x += 0.2
	assert(not _escrow_action(site) and staging.physical_amount() == 5)
	site = await _parked()
	var original_buffer := staging.inventory()
	staging.remove_child(original_buffer)
	var replacement := InventoryComponent.new()
	replacement.name = "StagedInventory"
	replacement.max_capacity = 5
	staging.add_child(replacement)
	assert(replacement.add_item(INGOT, 5) == 5)
	assert(not _escrow_action(site) and escrow.snapshot().sealed_amount == 0 and original_buffer.get_total_amount() == 5)
	original_buffer.free()
	site = await _parked()
	assert(staging.inventory().remove_item(INGOT, 1))
	assert(staging.inventory().add_item(INGOT, 1) == 1)
	assert(not _escrow_action(site) and staging.physical_amount() == 5 and escrow.snapshot().sealed_amount == 0)
	_pass("E", "Changed geometry, bill, dock, marker and revision rejected")
	# F — real material debit and balance.
	site = await _parked()
	var pickup := reservations._picked_receipt
	assert(_escrow_action(site), str(authority.i2b_a_snapshot()))
	_assert_sealed(site)
	assert(staging._a_debit_receipt.before_revision == 1 and staging._a_debit_receipt.after_revision == 2)
	_pass("F", "Exact physical debit into sealed escrow; conservation 15/15")
	# G — independent immutable evidence; all nested receipt dictionaries protected.
	var sealed: Dictionary = escrow.snapshot().sealed
	var journal: Dictionary = escrow.snapshot().journal
	assert(sealed.is_read_only() and journal.is_read_only() and pickup.is_read_only())
	assert(sealed.pickup == pickup and reservations._picked_receipt == pickup and sealed.pickup.is_read_only())
	assert(sealed.debit.is_read_only() and sealed.debit == staging._a_debit_receipt)
	assert(logistics._a_handoff_receipt.is_read_only() and logistics._a_handoff_receipt.escrow.is_read_only())
	assert(logistics._a_handoff_receipt.escrow == sealed and sealed.job == site.job and sealed.generation == authority._guard_token)
	_pass("G", "Immutable original pickup, debit, seal and handoff evidence")
	# H — no duplicate, direct permit, reentrant action or resumed flight.
	assert(not _escrow_action(site) and not _action(site, &"launch") and not _action(site, &"home"))
	assert(staging.i2b_a_debit_for_seal(authority, authority._a_token).is_empty())
	assert(not staging.i2b_a_rollback_debit(authority, authority._a_token))
	assert(not escrow.seal_original(authority, authority._a_token))
	assert(not logistics.i2b_a_accept_handoff(authority, RefCounted.new(), sealed))
	assert(not authority.i2b_a_take_stage_permit(staging, authority._a_token, &"debit"))
	_assert_sealed(site)
	_pass("H", "Duplicate and unarmed mutations denied; flight stays parked")
	# I — generic escrow denied independently for enrolled job and buffer.
	site = await _parked()
	var legacy := BlueprintConstructionMaterialEscrow.new()
	add_child(legacy)
	assert(legacy.reserve(site, stock, {INGOT: 5}) == 0)
	var foreign_site := ConstructionSite.new()
	assert(foreign_site.setup_with_definition_job(PRESS))
	add_child(foreign_site)
	assert(foreign_site.job.authorize())
	assert(legacy.reserve(foreign_site, staging.inventory(), {INGOT: 5}) == 0)
	assert(legacy.held_count() == 0 and not legacy.recover_to(0) and not legacy.commit_built(0))
	foreign_site.free()
	legacy.free()
	assert(staging.physical_amount() == 5 and stock.get_total_amount() == 10)
	_pass("I", "Legacy reserve/recover/commit cannot acquire A custody")
	# J — pre-debit refusal does not mutate physical staging.
	var stage_revision := staging.inventory().get_mutation_revision()
	# Explicit negative fixture trial: a busy authority cannot reenter seal.
	authority._a_busy = true
	assert(not _escrow_action(site))
	authority._a_busy = false
	assert(staging.i2b_a_debit_for_seal(authority, RefCounted.new()).is_empty())
	assert(not escrow.bind_original(authority, site, site.job, authority._guard_token, RefCounted.new()))
	assert(staging.inventory().get_mutation_revision() == stage_revision and staging.physical_amount() == 5 and escrow.snapshot().sealed_amount == 0)
	_pass("J", "Pre-debit permit denial leaves physical custody unchanged")
	# K — controlled post-debit rollback, no retry.
	assert(not _escrow_action(site, &"seal_rollback_trial"))
	assert(staging.physical_amount() == 5 and staging.inventory().get_mutation_revision() == 3 and stock.get_total_amount() == 10)
	assert(escrow.snapshot().fault == &"rolled_back" and escrow.snapshot().pending_liability == 0 and escrow.snapshot().sealed_amount == 0)
	assert(staging._a_rollback_receipt.is_read_only() and staging._a_rollback_receipt.credited == 5 and authority.i2b_a_snapshot().quarantined)
	assert(not _escrow_action(site) and not _action(site, &"home"))
	_pass("K", "Exact rollback, monotonically increasing revision, terminal lock")
	# L — denied rollback and post-publish handoff preserve outstanding custody.
	site = await _parked()
	assert(not _escrow_action(site, &"seal_rollback_denied_trial"))
	assert(escrow.snapshot().pending_liability == 5 and escrow.snapshot().sealed_amount == 0 and staging.physical_amount() == 0 and stock.get_total_amount() == 10)
	assert(authority.i2b_a_snapshot().quarantined and not _escrow_action(site))
	site = await _parked()
	assert(not _escrow_action(site, &"seal_handoff_denied_trial"))
	assert(escrow.snapshot().sealed_amount == 5 and staging.physical_amount() == 0 and stock.get_total_amount() == 10 and authority.i2b_a_snapshot().quarantined)
	_pass("L", "Denied rollback liability and failed handoff sealed evidence retained")
	# M — actual allocation, not coverage or an availability flag.
	site = await _allocated_site()
	_assert_unclaimed(site.job, ConstructionJob.State.QUEUED)
	assert(_escrow_action(site, &"observe"))
	_pass("M", "Original finite allocator grants 7 of 12, 5 spare")
	# N — generic, foreign, wrong-demand, duplicate and tampered request.
	assert(not allocator.track_site(site, 7))
	allocator.stop_tracking(site)
	assert(allocator._requests.size() == 1)
	assert(not allocator.i2b_a_track_original(authority, authority._guard_token, site, 6))
	assert(not allocator.i2b_a_release_original(authority, authority._guard_token, site))
	assert(not _escrow_action(site, &"allocate"))
	var foreign_allocator := PrototypeConstructionPowerAllocator.new()
	add_child(foreign_allocator)
	assert(not foreign_allocator.i2b_a_track_original(authority, authority._guard_token, site, 7))
	foreign_allocator.free()
	allocator._requests[0]["demand"] = 6
	assert(not _escrow_action(site, &"observe") and authority.i2b_a_snapshot().quarantined)
	assert(allocator._requests.size() == 1 and allocator._requests[0].demand == 6 and escrow.snapshot().sealed_amount == 5)
	_pass("N", "Guarded request boundaries and tampered allocation quarantine")
	# O — genuine generator loss and insufficient generation, no resume.
	site = await _allocated_site()
	assert(hub.set_generator_enabled(false))
	assert(allocator.get_allocated_units(site) == 0)
	assert(not _escrow_action(site, &"observe") and authority.i2b_a_snapshot().quarantined and escrow.snapshot().sealed_amount == 5)
	assert(hub.set_generator_enabled(true))
	assert(not _escrow_action(site, &"allocate"))
	site = await _allocated_site()
	hub.rated_generation = 6
	hub.refresh_power_state()
	assert(allocator.get_allocated_units(site) == 0)
	assert(not _escrow_action(site, &"observe") and escrow.snapshot().sealed_amount == 5)
	_pass("O", "Real generator outage and insufficient output preserve escrow")
	# P — unexpected signals never settle material or activate construction.
	site = await _allocated_site()
	site.job.job_completed.emit()
	assert(escrow.snapshot().fault == &"unexpected_completion" and _press_count() == 0 and authority.i2b_a_snapshot().quarantined)
	assert(not _escrow_action(site, &"observe") and escrow.snapshot().sealed_amount == 5)
	site = await _sealed_site()
	site.job.job_cancelled.emit()
	await _frames(4)
	assert(escrow.snapshot().sealed_amount == 5 and stock.get_total_amount() == 10 and _press_count() == 0 and authority.i2b_a_snapshot().quarantined)
	site = await _sealed_site()
	site.queue_free()
	await _frames(4)
	assert(escrow.snapshot().sealed_amount == 5 and stock.get_total_amount() == 10 and authority.i2b_a_snapshot().quarantined)
	_pass("P", "Completion, cancellation and site exit preserve custody")
	# Q — external mutation and owner/service loss.
	site = await _sealed_site()
	assert(staging.inventory().add_item(INGOT, 1) == 1)
	assert(not _escrow_action(site, &"observe") and escrow.snapshot().sealed_amount == 5 and staging.physical_amount() == 1)
	site = await _sealed_site()
	assert(stock.remove_item(INGOT, 1))
	assert(not _escrow_action(site, &"observe") and escrow.snapshot().sealed_amount == 5 and stock.get_total_amount() == 9)
	site = await _sealed_site()
	logistics.free()
	assert(not _escrow_action(site, &"observe") and escrow.snapshot().sealed_amount == 5)
	site = await _sealed_site()
	var original_job := site.job
	authority.free()
	authority = null
	assert(original_job.i2b_a_guarded() and escrow.snapshot().sealed_amount == 5 and not escrow.exact_context())
	_pass("Q", "External stock mutation and missing services/owner fail closed")
	# R — builder stays inert and ordinary work APIs remain closed.
	site = await _allocated_site()
	assert(not site.job.authorize() and not site.job.set_availability(true, true, true))
	assert(not site.job.set_work_multiplier(10.0) and not site.job.cancel())
	assert(not site.job.c5p_grant_builder_slot(builder))
	site.job.advance(18.0)
	await _frames(12)
	_assert_sealed(site)
	assert(builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and builder.global_position.is_equal_approx(Vector3(-3.85, 2, 3.5)) and not builder.grants_worker_readiness())
	assert(not authority.preflight_snapshot().can_plan and not _action(site, &"launch") and _sites().size() == 1)
	_pass("R", "No builder activation, independent work, completion or second mission")
	assert(passed == 18)
	print("I2B2-A ESCROW AND ALLOCATION SMOKE: ", passed, "/18 labeled sections passed")
