extends "res://tests/main_universal_timed_construction_u1a_test.gd"

# Provisional supplement; inherited helpers only, not the inherited A-P run.
# The original candidate scene and script remain unchanged.
func _run() -> void:
	assert(str(ProjectSettings.get_setting("application/run/main_scene")) == WORLD)
	packed = load(WORLD) as PackedScene
	assert(is_instance_valid(packed))
	await _setup()
	var disabled := packed.instantiate() as Node3D
	var disabled_owner := disabled.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	disabled_owner.enable_u1a = false
	get_tree().current_scene = null
	world.queue_free()
	await _frames(5)
	get_tree().root.add_child(disabled)
	get_tree().current_scene = disabled
	await _frames(5)
	assert(not disabled_owner._latched and not disabled_owner.u1a_context())
	disabled_owner.enable_u1a = true
	await _frames(5)
	assert(not disabled_owner._latched and not disabled_owner.u1a_context())
	get_tree().current_scene = null
	disabled.queue_free()
	await _frames(5)
	await _setup()
	var extra := Node.new()
	extra.set_script(driver.get_script())
	world.add_child(extra)
	assert(not authority._i2c_b_authored())
	extra.free()
	assert(authority._i2c_b_authored())
	var extra_owner := Node.new()
	extra_owner.set_script(authority.get_script())
	world.add_child(extra_owner)
	assert(not authority._i2c_b_authored())
	extra_owner.free()
	assert(authority._i2c_b_authored() and _ledger(15, 0, 0, 0))
	_pass("S01", "Disabled and late opt-in fail closed; duplicate owner/driver denied")

	await _open(KEY_3, true)
	var placement := Transform3D(Basis.IDENTITY, FIRST)
	var old_ticket := authority.begin_plan(STORAGE, placement, adapter)
	assert(old_ticket != null)
	authority.abort_plan(old_ticket, adapter)
	var new_ticket := authority.begin_plan(STORAGE, placement, adapter)
	assert(new_ticket != null and new_ticket != old_ticket)
	assert(not authority.admit_planned_site(null, old_ticket, adapter))
	authority.abort_plan(old_ticket, adapter)
	assert(authority._ticket == new_ticket)
	authority.abort_plan(new_ticket, adapter)
	# Mutable local reference to the same canonical preloaded resource.
	# Do not duplicate it: alias rejection is not metadata drift rejection.
	var canonical: BuildingDefinition = STORAGE
	assert(canonical == STORAGE)
	var spec := MainOrdinaryConstructionAuthorityC5BI2B.u1a_definition_contract(canonical)
	var original_duration := canonical.construction_seconds
	canonical.construction_seconds = original_duration + 1.0
	var rejected := not MainOrdinaryConstructionAuthorityC5BI2B.u1a_definition_matches(spec, canonical) and not authority.preview_planned_admission(canonical, placement, adapter)
	canonical.construction_seconds = original_duration
	assert(rejected and MainOrdinaryConstructionAuthorityC5BI2B.u1a_definition_matches(spec, canonical))
	assert(_ledger(15, 0, 0, 0) and _idle())
	_pass("S02", "Retired admission ticket rejected; canonical metadata drift rejected and restored")

	await _open(KEY_3, false)
	var uncovered := Vector3(-4, 0, -1)
	await _aim(uncovered)
	assert(adapter.placement_is_valid, "Uncovered trial must use clear legal geometry")
	assert(_snap().covered_corners >= 0 and _snap().covered_corners < 4)
	_click()
	var site := authority._original_site()
	assert(is_instance_valid(site) and site.job.state == ConstructionJob.State.PLANNED)
	assert(not adapter._authorize_blueprint_site(site))
	assert(await _wait(func() -> bool: return _snap().authorization_feedback not in [&"request_pending", &"waiting_for_geometry_sync", &"not_attempted"], "direct denial feedback"))
	assert(site.job.state == ConstructionJob.State.PLANNED and not authority._b_helper().has_claim() and _at(STORAGE, uncovered) == null and _ledger(15, 0, 0, 0))
	_key(KEY_P)
	await _aim(uncovered + Vector3(0, 0.5, 0))
	_key(KEY_X)
	assert(await _wait(_idle, "pointer X cancellation of denied direct plan"))
	assert(_ledger(15, 0, 0, 0))
	_pass("S03", "Uncovered Direct Build retained plan, no fallback or debit, duplicate intent and pointer X")

	await _setup()
	await _open(KEY_3, true)
	await _aim(FIRST)
	assert(_snap().covered_corners == 4)
	_click()
	site = authority._original_site()
	assert(is_instance_valid(site))
	await _frames(5)
	await _aim(FIRST + Vector3(0, 0.5, 0))
	_key(KEY_E)
	assert(adapter.i2_last_result == &"authorization_requested")
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"arrived", "real builder arrival"))
	assert(_snap().elapsed == 0.0 and _snap().grant == 7 and _snap().sealed == 3 and _snap().cargo == 0)
	var job := site.job
	var generation := authority._guard_token
	var builder_controller := authority._i2b2_b_controller()
	# Arrival is observational, never itself a worker authorization token.
	assert(builder_controller.arrival_proof() and builder_controller.slot_token() == null)
	assert(job.state == ConstructionJob.State.QUEUED and not job._workers_available and not authority._c2_worker().grants_worker_readiness(), "Arrival alone must not authorize work")
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "real builder grant"))
	var actual_slot := builder_controller.slot_token()
	assert(actual_slot != null and builder_controller.slot_matches(actual_slot) and job._i2b2_b_slot == actual_slot, "Original guarded slot must match the job and physical arrival")
	assert(job.state == ConstructionJob.State.CONSTRUCTING and job.i2b_guard_matches(authority, generation) and authority._i2b2_b_job_phase_matches(site, job))
	assert(job._power_available and job._materials_available and job._workers_available and job.get_wait_reasons().is_empty() and _snap().grant == 7 and _snap().sealed == 3 and _snap().elapsed == 0.0, "Guarded grant must open all original job gates before first work quantum")
	assert(not authority._c2_worker().grants_worker_readiness(), "Drone must never independently grant readiness")
	assert(await _wait(_idle, "supplement completion"))
	assert(job.is_complete() and _ledger(12, 3, 1, 0))
	assert(authority._c_worker().global_position.distance_to(MainOrdinaryConstructionAuthorityC5BI2B.HUB_POSITION + MainOrdinaryConstructionAuthorityC5BI2B.LOGISTICS_OFFSET) < 0.0001)
	assert(authority._c2_worker().global_position.distance_to(MainOrdinaryConstructionAuthorityC5BI2B.HUB_POSITION + MainOrdinaryConstructionAuthorityC5BI2B.BUILDER_OFFSET) < 0.0001)
	assert(not job.i2b2_c_finish_original(authority, generation, actual_slot, 0.1))
	assert(not authority.i2b2_c_take_job_permit(job, generation, actual_slot, &"terminal", 0.1))
	assert(_ledger(12, 3, 1, 0))
	_pass("S04", "Pointer E, exact arrival before grant, both drones home and actual retired terminal denial")

	await _setup()
	var first_press: Node3D = await _complete(SECOND, PRESS)
	assert(is_instance_valid(first_press) and _ledger(10, 5, 0, 1))
	var retired: Dictionary = authority.i2c_history_snapshot().missions.back()
	site = await _plan(FIRST)
	var current_job := site.job
	var current_generation := authority._guard_token
	authority._i2c_job_state_changed(ConstructionJob.State.CANCELLED, retired.job, retired.generation)
	assert(not retired.job.i2b2_c_finish_original(authority, retired.generation, RefCounted.new(), 0.1))
	assert(not authority.i2c_b_dispatch(driver, RefCounted.new(), &"queue", site, retired.generation, &"queue", 0.0))
	assert(site.job == current_job and current_job.state == ConstructionJob.State.PLANNED and authority._guard_token == current_generation and _ledger(10, 5, 0, 1))
	_authorize(site)
	assert(await _wait(_idle, "reverse Storage"))
	assert(_ledger(7, 8, 1, 1))
	var next_press := Vector3(-4.5, 0, 6.5)
	assert(authority._plan_geometry(Transform3D(Basis.IDENTITY, next_press), null, PRESS))
	var second_press: Node3D = await _complete(next_press, PRESS)
	assert(is_instance_valid(second_press) and second_press != first_press and _ledger(2, 13, 1, 2))
	var missions: Array = authority.i2c_history_snapshot().missions
	assert(missions.size() == 3 and missions[0].committed == 5 and missions[1].committed == 3 and missions[2].committed == 5)
	assert(missions[0].generation != missions[1].generation and missions[1].generation != missions[2].generation and missions[0].generation != missions[2].generation)
	_pass("S05", "Reverse Press–Storage–Press with actual retired job/generation and finite ledger")

	await _setup()
	var storage_building: Node3D = await _complete(FIRST)
	var inventory := storage_building.get_node("InventoryComponent") as InventoryComponent
	assert(inventory.add_item(INGOT, 2) == 2)
	var lost_id := storage_building.get_instance_id()
	if not adapter.placement_mode_active:
		_action(&"toggle_placement_mode")
	if not adapter.demolition_mode_active:
		_action(&"demolish_selected")
	await _aim(storage_building.global_position + Vector3(0, 0.5, 0))
	_click()
	assert(await _wait(func() -> bool: return authority._i2c_c_losses.has(lost_id), "loaded demolition"))
	await _frames(5)
	var loss: Dictionary = authority._i2c_c_losses[lost_id]
	var cache := loss.cache.get_ref() as WorldSalvageCache
	assert(is_instance_valid(cache) and loss.cargo.get(INGOT, 0) == 2 and cache.inventory.get_amount(INGOT) == 2 and not cache.can_clear_safely())
	var cache_id := cache.get_instance_id()
	await _aim(cache.global_position + Vector3(0, 0.25, 0))
	_click()
	await _frames(10)
	assert(is_instance_id_valid(cache_id) and cache.inventory.get_amount(INGOT) == 2 and authority._i2c_c_losses[lost_id] == loss and _ledger(12, 3, 0, 0))
	var status := world.get_node("ConstructionStatus/Panel/Margin/Rows/Status") as Label
	assert("Destroyed buildings: 1" in status.text and not "Destroyed Presses" in status.text)
	_pass("S06", "Loaded player demolition, stocked wreckage denial, salvage and corrected loss HUD")
	await _setup()
	site = await _plan(FIRST, STORAGE, 1)
	_authorize(site)
	assert(await _wait(func() -> bool: return _snap().elapsed >= 0.5, "work before pause"))
	job = site.job
	generation = authority._guard_token
	var revoked_slot := authority._i2b2_b_controller().slot_token()
	var before := job._lifecycle.elapsed_seconds
	var button := world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator") as Button
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"i2c_parked", "park before resume"))
	assert(job.state == ConstructionJob.State.PAUSED and job._lifecycle.elapsed_seconds == before and _snap().grant == 0)
	await _frames(40)
	assert(job._lifecycle.elapsed_seconds == before and authority._i2b2_b_controller().slot_token() == null)
	assert(not job.i2b2_c_finish_original(authority, generation, revoked_slot, 0.1))
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "resume grant"))
	assert(site.job == job and authority._guard_token == generation and job._lifecycle.elapsed_seconds == before and _snap().grant == 7)
	var resumed_slot := authority._i2b2_b_controller().slot_token()
	assert(resumed_slot != null and resumed_slot != revoked_slot)
	assert(not authority.i2b2_c_take_job_permit(job, generation, revoked_slot, &"terminal", 0.1))
	assert(await _wait(func() -> bool: return job._lifecycle.elapsed_seconds > before, "first resumed work quantum"))
	assert(is_equal_approx(job._lifecycle.elapsed_seconds, before + 0.1))
	assert(await _wait(_idle, "resumed completion"))
	assert(job.is_complete() and job._lifecycle.elapsed_seconds == 10.0 and _ledger(12, 3, 1, 0))
	_pass("S07", "Exact outage clock, fresh resumed slot and first bounded work quantum")
	assert(passes == 7)
	print("ALL 7 U1A SUPPLEMENTAL CORE TESTS PASSED")
