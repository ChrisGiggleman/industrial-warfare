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
const OTHER := Transform3D(Basis(Vector3.UP, PI / 2.0), Vector3(-7.5, 0, 0.5))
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
	await _frames(3)

func _prepare() -> void:
	world = WORLD.instantiate() as Node3D
	authority = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	wi = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B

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

func _checks() -> void:
	var main := MAIN.instantiate() as Node3D
	var i1 := I1.instantiate() as Node3D
	var i2a := I2A.instantiate() as Node3D
	var bare := AUTHORITY.new() as MainOrdinaryConstructionAuthorityC5BI2B
	assert(not bare.enable_foundation and not bare.can_authorize_active_job())
	bare.free()
	assert(str(ProjectSettings.get_setting("application/run/main_scene")) == "uid://cu438d6ipbh1t")
	assert(main.get_node_or_null("OrdinaryConstructionAuthority") == null and i1.get_node_or_null("OrdinaryConstructionAuthority") == null)
	assert(not main.get_node("WorldInteraction").get("enable_blueprint_planning") and not i1.get_node("WorldInteraction").get("enable_blueprint_planning"))
	assert(i2a.get_node("OrdinaryConstructionAuthority").get_script().resource_path == "res://scripts/ui/main_ordinary_construction_authority_c5b_i2.gd")
	_prepare()
	assert(world.scene_file_path == WORLD.resource_path and wi.enable_blueprint_planning)
	assert(wi.get_script().get_base_script() == main.get_node("WorldInteraction").get_script())
	assert(wi.buildable_definitions == main.get_node("WorldInteraction").get("buildable_definitions") and wi.buildable_definitions.size() == 9)
	main.free()
	i1.free()
	i2a.free()
	await _attach()
	var s := authority.preflight_snapshot()
	assert(s.ready and s.can_plan and not s.active_authorization and not s.job_guarded, str(s))
	assert(s.registered_nodes == 1 and s.edges == 0 and s.energized_nodes == 1 and s.allocation_requests == 0 and s.stock == 0 and s.capacity == 40)
	_pass("A", "Exact Main-derived verification composition and default-off prior scopes")

	await _clear()
	_prepare()
	authority.enable_foundation = false
	await _attach()
	_mode(PRESS, true)
	assert(wi._create_blueprint_site(PRESS, PLACE) == null)
	_leave()
	authority.enable_foundation = true
	assert(not authority.configure_foundation())
	await _fresh()
	var outsider := AUTHORITY.new() as MainOrdinaryConstructionAuthorityC5BI2B
	outsider.enable_foundation = true
	world.add_child(outsider)
	assert(not outsider.configure_foundation() and not authority.preflight_snapshot().ready)
	outsider.free()
	assert(authority.preflight_snapshot().can_plan)
	_pass("B", "Disabled, late and duplicate authority cannot authorize")

	_mode(PRESS, false)
	wi.placement_is_valid = true
	wi._try_place_object()
	assert(wi.i2_last_result == &"press_requires_blueprint_mode_P" and _press_count() == 0 and _sites().is_empty())
	_leave()
	_mode(PRESS, true)
	assert(wi._create_blueprint_site(PRESS, Transform3D(Basis.IDENTITY, Vector3(-4.25, 0, 0.5))) == null)
	assert(wi._create_blueprint_site(PRESS, Transform3D(Basis.IDENTITY, Vector3(-4.5, 0, 3.5))) == null)
	_leave()
	_pass("C", "Instant Press and invalid geometry blocked")

	var site := _plan()
	var job := site.job
	assert(site.get_parent() == world and _sites().size() == 1 and _press_count() == 0)
	assert(site.target_definition == PRESS and site.global_transform.is_equal_approx(PLACE) and site.footprint == Vector2i(2, 2))
	assert(not site.is_processing() and not site.is_physics_processing() and not site._collision.disabled)
	_assert_unclaimed(job, ConstructionJob.State.PLANNED)
	_pass("D", "Actual original site, job and reserved footprint")

	assert(job._i2b_guard_latched and not job._c5p_builder_guard_latched)
	assert(job.i2b_guard_matches(authority, authority._guard_token))
	s = authority.preflight_snapshot()
	assert(s.ready and s.job_guarded and s.reason == &"planned_busy" and not s.can_plan and not s.active_authorization)
	_pass("E", "Independent latch precedes authorization")

	var fake := RefCounted.new()
	var token := authority._guard_token
	var foreign_job := ConstructionJob.new()
	assert(foreign_job.configure(18.0))
	assert(not job.latch_i2b_guard(authority, token) and not foreign_job.latch_i2b_guard(authority, token))
	assert(not job.i2b_authorize_unclaimed(authority, fake) and not job.i2b_authorize_unclaimed(authority, token))
	assert(not authority.i2b_take_job_permit(job, token, &"queue"))
	var foreign_site := ConstructionSite.new()
	assert(foreign_site.setup_with_definition_job(PRESS))
	assert(not authority.authorize_unclaimed_for_verification(foreign_site, wi) and not authority.cancel_planned_site(foreign_site, wi))
	assert(not authority.authorize_unclaimed_for_verification(site, world))
	foreign_site.free()
	_mode(PRESS, true)
	assert(wi._create_blueprint_site(PRESS, OTHER) == null)
	_leave()
	_pass("F", "Duplicate, foreign identity, wrong token and unarmed permit denied")

	assert(not job.authorize())
	_assert_unclaimed(job, ConstructionJob.State.PLANNED)
	_pass("G", "Raw public authorization rejected")

	assert(not job.set_availability(true, true, true))
	assert(not job.set_availability(true, false, false))
	assert(not job.set_availability(false, false, false))
	_assert_unclaimed(job, ConstructionJob.State.PLANNED)
	_pass("H", "All raw availability mutations denied")

	job.advance(100.0)
	_assert_unclaimed(job, ConstructionJob.State.PLANNED)
	_pass("I", "Raw advancement denied")

	assert(not job.set_work_multiplier(2.0) and not job.set_priority(ConstructionJob.Priority.HIGH))
	assert(job.priority == ConstructionJob.Priority.NORMAL)
	_assert_unclaimed(job, ConstructionJob.State.PLANNED)
	_pass("J", "Raw multiplier and priority changes denied")

	assert(not job.cancel() and not job.i2b_cancel_unclaimed(authority, token))
	assert(not site.is_queued_for_deletion())
	_pass("K", "Raw cancellation and unarmed owner cancellation denied")

	assert(not wi._authorize_blueprint_site(site) and wi.i2_last_result == &"I2B1A_execution_not_enabled")
	assert(wi._authorize_all_blueprint_sites() == 0 and wi._authorize_selected_blueprint_sites() == 0)
	# A synchronous callback must not replay the same permit or use the raw API.
	var observed: Array[bool] = []
	var replay_job := job
	var replay_token := token
	var replay_site := site
	var replay := func(state: int) -> void:
		if state == ConstructionJob.State.QUEUED:
			observed.append(not replay_job.i2b_authorize_unclaimed(authority, replay_token) and not replay_job.i2b_cancel_unclaimed(authority, replay_token) and not replay_job.set_availability(true, true, true) and not replay_job.cancel() and not authority.cancel_planned_site(replay_site, wi))
	job.state_changed.connect(replay)
	assert(authority.authorize_unclaimed_for_verification(site, wi))
	job.state_changed.disconnect(replay)
	assert(observed == [true])
	_assert_unclaimed(job, ConstructionJob.State.QUEUED)
	assert(not job.latch_c5p_builder_guard(authority) and not job.c5p_grant_builder_slot(authority) and not job.c5p_advance_builder(authority, 0.1))
	assert(not job.authorize() and not job.set_availability(true, true, true) and not job.set_priority(ConstructionJob.Priority.HIGH) and not job.set_work_multiplier(2.0) and not job.cancel())
	job.advance(100.0)
	await _frames(8)
	_assert_unclaimed(job, ConstructionJob.State.QUEUED)
	s = authority.preflight_snapshot()
	assert(s.ready and s.queued_for_verification and s.reason == &"queued_unclaimed" and not s.active_authorization and not s.can_plan)
	assert(not authority.authorize_unclaimed_for_verification(site, wi) and _press_count() == 0)
	_pass("L", "Exact test-only QUEUED transition, reentrancy denied, all work closed")

	assert(wi._cancel_blueprint_site(site))
	assert(job.state == ConstructionJob.State.CANCELLED and site.is_queued_for_deletion() and authority.preflight_snapshot().settling)
	assert(not wi._cancel_blueprint_site(site))
	await _frames(5)
	assert(not is_instance_valid(site) and _sites().is_empty() and authority.preflight_snapshot().can_plan)
	var next := _plan(OTHER)
	assert(next.job != job and next.job.i2b_guard_matches(authority, authority._guard_token))
	assert(not next.job.i2b_authorize_unclaimed(authority, token) and not job.i2b_cancel_unclaimed(authority, token))
	assert(wi._cancel_blueprint_site(next))
	await _frames(5)
	assert(_sites().is_empty() and authority.preflight_snapshot().can_plan)
	_pass("M", "Owner cancellation and actual exit barrier; stale generation denied")

	var stock := world.get_node("MainHub/InventoryComponent") as InventoryComponent
	var hub := world.get_node("MainHub") as PrototypePowerStructure
	assert(stock.get_total_amount() == 0 and stock.get_mutation_revision() == 0 and stock._drone_stock_claims.is_empty() and stock._drone_return_claims.is_empty())
	assert(not hub.has_meta(&"iw_prototype_starter_stock_seeded"))
	s = authority.preflight_snapshot()
	assert(s.allocation_requests == 0 and s.registered_nodes == 1 and s.edges == 0 and s.stock == 0 and s.logistics_position == Vector3(-5.15, 2, 3.5) and s.builder_position == Vector3(-3.85, 2, 3.5))
	for drone: PrototypeConstructionWorkerDrone in [world.get_node("LogisticsDrone"), world.get_node("ConstructionDrone")]:
		assert(drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and drone.cargo_amount() == 0 and not drone.grants_worker_readiness() and not drone.is_processing() and not drone.is_physics_processing())
	assert(not authority.is_processing() and not authority.is_physics_processing())
	_pass("N", "No stock, claims, allocations, movement or simulation driver")

	site = _plan()
	job = site.job
	token = authority._guard_token
	authority.free()
	authority = null
	assert(job._i2b_guard_latched and not job.i2b_guard_matches(null, token))
	assert(not job.authorize() and not job.set_availability(true, true, true) and not job.cancel() and not job.set_work_multiplier(2.0) and not job.set_priority(ConstructionJob.Priority.HIGH))
	job.advance(100.0)
	_assert_unclaimed(job, ConstructionJob.State.PLANNED)
	_mode(PRESS, false)
	wi.placement_is_valid = true
	wi._try_place_object()
	assert(wi.i2_last_result == &"press_requires_blueprint_mode_P" and _press_count() == 0)
	_leave()
	await _clear()
	# The same latch survives losing the owner after exact unclaimed authorization.
	await _fresh()
	site = _plan()
	job = site.job
	assert(authority.authorize_unclaimed_for_verification(site, wi))
	token = authority._guard_token
	authority.free()
	authority = null
	assert(job._i2b_guard_latched and not job.i2b_guard_matches(null, token))
	assert(not job.set_availability(true, true, true) and not job.cancel())
	job.advance(100.0)
	_assert_unclaimed(job, ConstructionJob.State.QUEUED)
	await _clear()
	# Same actual scene under a non-fixture parent: no unclaimed queue grant.
	var holder := Node3D.new()
	add_child(holder)
	_prepare()
	holder.add_child(world)
	await _frames(5)
	site = _plan()
	assert(not authority.authorize_unclaimed_for_verification(site, wi))
	_assert_unclaimed(site.job, ConstructionJob.State.PLANNED)
	assert(wi._cancel_blueprint_site(site))
	await _frames(5)
	assert(authority.preflight_snapshot().can_plan)
	await _clear()
	holder.free()
	_pass("O", "Owner loss in both states, no instant fallback, wrong fixture context denied")

	var legacy := ConstructionJob.new()
	assert(legacy.configure(1.0) and not legacy._i2b_guard_latched)
	assert(legacy.set_priority(ConstructionJob.Priority.HIGH) and legacy.authorize())
	assert(legacy.set_availability(true, true, true) and legacy.state == ConstructionJob.State.CONSTRUCTING)
	legacy.advance(1.0)
	assert(legacy.state == ConstructionJob.State.COMPLETE)
	var cancelled := ConstructionJob.new()
	assert(cancelled.configure(1.0) and cancelled.cancel())
	# Actual I2A uses the same legacy class, not the new latch.
	world = I2A.instantiate() as Node3D
	add_child(world)
	await _frames(5)
	var old_owner := world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2
	var old_wi := world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2
	assert(old_owner.preflight_snapshot().can_plan)
	old_wi.placement_mode_active = true
	old_wi.selected_building_index = old_wi.buildable_definitions.find(PRESS)
	assert(old_wi._toggle_blueprint_mode())
	var old_site := old_wi._create_blueprint_site(PRESS, PLACE)
	assert(is_instance_valid(old_site) and not old_site.job._i2b_guard_latched)
	assert(old_wi._cancel_blueprint_site(old_site))
	old_wi.placement_mode_active = false
	old_wi._destroy_placement_ghost()
	await _frames(5)
	assert(old_owner.preflight_snapshot().can_plan)
	await _clear()
	_pass("P", "Legacy job completion and cancellation and real I2A planning preserved")
	assert(passed == 16)
	print("I2B1-A GUARDED OWNERSHIP SMOKE: 16/16 labeled sections passed")
