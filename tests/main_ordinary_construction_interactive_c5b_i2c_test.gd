extends Node

# First interactive integration candidate: uses the real adapter's placement
# seam and physics-driven intent route, never direct positive action calls.
# Manual mouse/keyboard verification remains separate.
const WORLD := preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn")
const MAIN := preload("res://scenes/core/main.tscn")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const OUTSIDE := Transform3D(Basis.IDENTITY, Vector3(-6.5, 0, 0.5))
const PLACE := Transform3D(Basis.IDENTITY, Vector3(-4.5, 0, 0.5))
const SECOND := Transform3D(Basis.IDENTITY, Vector3(-1.5, 0, 3.5))
const THIRD := Transform3D(Basis.IDENTITY, Vector3(-4.5, 0, 6.5))
const FOURTH := Transform3D(Basis.IDENTITY, Vector3(-7.5, 0, 3.5))
var world: Node3D
var authority: MainOrdinaryConstructionAuthorityC5BI2B
var adapter: MainOrdinaryConstructionInteractionC5BI2B
var driver: Node
var stock: InventoryComponent
var passed: int = 0

func _ready() -> void:
	call_deferred("_run")

func _frames(n: int = 3) -> void:
	for i in range(n):
		await get_tree().physics_frame
		await get_tree().process_frame

func _wait(check: Callable, label: String, limit: int = 7200) -> bool:
	for i in range(limit):
		if bool(check.call()):
			return true
		if is_instance_valid(authority) and authority._quarantined:
			push_error(label + ": quarantined " + str(driver.call("status_snapshot")))
			return false
		await get_tree().physics_frame
		await get_tree().process_frame
	push_error("Timed out: " + label + " " + str(driver.call("status_snapshot")))
	return false

func _pass(label: String, message: String) -> void:
	passed += 1
	print(label, ". ", message, " PASS")

func _setup() -> void:
	if is_instance_valid(world):
		world.queue_free()
		await _frames(3)
	world = WORLD.instantiate() as Node3D
	# Positive lifecycle trials require a stable completed-building history.
	# Keep the real inherited enemy, health and destruction services; isolate
	# unrelated autonomous attacks only in this automated test host. O below
	# restores its ordinary processing and checks genuine destructive loss.
	var enemy := world.get_node("PrototypeMovingZombie") as Node3D
	assert(is_instance_valid(enemy))
	enemy.process_mode = Node.PROCESS_MODE_DISABLED
	add_child(world)
	authority = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	adapter = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B
	driver = world.get_node("InteractiveConstructionDriver")
	stock = world.get_node("MainHub/InventoryComponent") as InventoryComponent
	await _frames(6)

func _key(code: Key, ctrl: bool = false) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = code
	event.pressed = true
	event.ctrl_pressed = ctrl
	adapter._unhandled_input(event)

func _plan_at(placement: Transform3D) -> ConstructionSite:
	adapter.placement_mode_active = true
	adapter.demolition_mode_active = false
	adapter.selected_building_index = adapter.buildable_definitions.find(PRESS)
	if not adapter.blueprint_mode_active:
		_key(KEY_P)
		assert(adapter.blueprint_mode_active)
	var site := adapter._create_blueprint_site(PRESS, placement)
	# Capture the admission state before clearing placement mode for useful
	# diagnostics if a different guard still rejects the plan.
	assert(is_instance_valid(site), "plan admission: %s" % str({"snapshot": authority.preflight_snapshot(), "frame": Engine.get_physics_frames(), "rearm_frame": authority._i2c_rearm_frame, "rearm_busy": authority._i2c_rearm_busy, "placement": placement, "adapter_result": adapter.i2_last_result, "caller_valid": authority._caller_valid(adapter), "geometry": authority._plan_geometry(placement), "footprint_clear": adapter._blueprint_placement_clear(PRESS, placement), "placement_mode": adapter.placement_mode_active, "blueprint_mode": adapter.blueprint_mode_active, "selected_press": adapter._get_selected_building_definition() == PRESS}))
	adapter.placement_mode_active = false
	adapter.blueprint_mode_active = false
	adapter._destroy_placement_ghost()
	assert(is_instance_valid(site), str(authority.preflight_snapshot()))
	await _frames(4)
	return site

func _authorize(placement: Transform3D = PLACE) -> ConstructionSite:
	var site: ConstructionSite = await _plan_at(placement)
	assert(adapter._authorize_blueprint_site(site))
	assert(not adapter._authorize_blueprint_site(site))
	return site

func _ready_idle() -> bool:
	# Retirement/rearm may publish an idle snapshot in the same physics
	# frame. The accepted authority deliberately denies new plans in that
	# frame. Wait for a genuinely eligible successor frame, not just idle.
	return not authority._i2c_rearm_busy and Engine.get_physics_frames() != authority._i2c_rearm_frame and authority._original_site() == null and authority._c2_phase == &"idle" and authority._i2c_cancel_phase == &"idle" and not authority._settling and authority.preflight_snapshot().can_plan

func _log_phase(phase: StringName) -> bool:
	return authority._c_controller().phase == phase

func _build_phase(phase: StringName) -> bool:
	return authority._i2b2_b_controller().phase == phase

func _conserved() -> bool:
	var snap: Dictionary = driver.call("status_snapshot")
	return snap.get("accounted", -1) == 15

func _cancel_to_idle(site: ConstructionSite, expected_stock: int) -> void:
	assert(adapter._cancel_blueprint_site(site))
	assert(not adapter._cancel_blueprint_site(site))
	assert(await _wait(_ready_idle, "cancel and retire"))
	assert(stock.get_total_amount() == expected_stock and _conserved())

func _run() -> void:
	# Exact-root startup opt-in cannot be enabled after ready.
	var off := WORLD.instantiate() as Node3D
	var off_owner := off.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	off_owner.enable_interactive_construction = false
	add_child(off)
	await _frames(5)
	assert(not off_owner._latched and not off_owner._i2c_b_context())
	off_owner.enable_interactive_construction = true
	await _frames(3)
	assert(not off_owner._latched and not off_owner._i2c_b_context())
	off.queue_free()
	await _frames(3)
	var foreign := Node.new()
	add_child(foreign)
	var foreign_world := WORLD.instantiate() as Node3D
	foreign.add_child(foreign_world)
	var foreign_owner := foreign_world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	await _frames(5)
	assert(not foreign_owner._latched and not foreign_owner._i2c_b_context())
	foreign.queue_free()
	await _frames(3)
	await _setup()
	assert(authority._i2c_b_context() and authority._latched and authority.preflight_snapshot().can_plan)
	assert(stock.get_total_amount() == 15)
	var legacy := MAIN.instantiate()
	assert(legacy.get_node_or_null("InteractiveConstructionDriver") == null)
	legacy.free()
	_pass("A", "Exact interactive host and legacy Main isolation")
	assert(not authority.preview_planned_admission(PRESS, OUTSIDE, adapter))
	assert(not authority.preview_planned_admission(STORAGE, PLACE, adapter))
	var site: ConstructionSite = await _plan_at(PLACE)
	assert(not authority.preview_planned_admission(PRESS, SECOND, adapter))
	assert(adapter._direct_build_site_at(PRESS, SECOND) == null)
	adapter.placement_mode_active = true
	_key(KEY_E, true)
	assert(adapter.i2_last_result == &"authorization_requested")
	assert(adapter._authorize_all_blueprint_sites() == 0)
	adapter.placement_mode_active = false
	_pass("B", "Adapter blueprint seam and Ctrl+E route; one admitted site")
	assert(not authority.reserve_and_queue_c_for_verification(site, self))
	assert(not authority.physical_action_for_verification(site, driver, &"launch"))
	assert(not authority.i2c_b_dispatch(driver, RefCounted.new(), &"logistics", site, authority._guard_token, &"launch", 0.0))
	assert(not bool(driver.call("_send", &"logistics", site, &"launch", 0.0)))
	_pass("C", "Verification callers and forged driver dispatch rejected")
	assert(await _wait(func() -> bool: return authority._authorized_unclaimed, "queue"))
	assert(stock.get_total_amount() == 15 and authority._b_helper().has_claim())
	_pass("D", "Real one-time stock and claim")
	assert(await _wait(func() -> bool: return _log_phase(&"cargo_held"), "pickup"))
	assert(stock.get_total_amount() == 10 and authority._c_worker().cargo_amount() == 5 and _conserved())
	assert(await _wait(func() -> bool: return _log_phase(&"parked"), "delivery and home"))
	assert(authority._c_stage().physical_amount() == 5 and authority._c_worker().cargo_amount() == 0 and _conserved())
	_pass("E", "Physical delivery and home")
	assert(await _wait(func() -> bool: return _build_phase(&"working"), "builder working"))
	assert(authority._a_allocator().get_allocated_units(site) == 7 and site.job.state == ConstructionJob.State.CONSTRUCTING)
	assert(await _wait(func() -> bool: return site.job._lifecycle.elapsed_seconds >= 0.5, "work"))
	_pass("F", "Finite allocation, arrival, slot and bounded work")
	var first_job := site.job
	var first_generation := authority._guard_token
	var first_id := site.get_instance_id()
	assert(await _wait(_ready_idle, "completion and rearm"))
	assert(authority._c2_press_count() == 1 and stock.get_total_amount() == 10 and authority.i2c_history_snapshot().committed == 5 and _conserved())
	assert(authority._c_worker().global_position.is_equal_approx(Vector3(-5.15, 2, 3.5)))
	assert(authority._c2_worker().global_position.is_equal_approx(Vector3(-3.85, 2, 3.5)))
	_pass("G", "Actual activation, commitment, exit, return and rearm")
	site = await _plan_at(SECOND)
	await _cancel_to_idle(site, 10)
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return authority._authorized_unclaimed, "reserved"))
	await _cancel_to_idle(site, 10)
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _log_phase(&"pickup_outbound"), "unpicked flight"))
	await _cancel_to_idle(site, 10)
	_pass("H", "Planned, reserved and outbound unpicked cancellation")
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _log_phase(&"cargo_held"), "loaded cancel"))
	await _cancel_to_idle(site, 10)
	_pass("I", "Loaded physical cancellation")
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _log_phase(&"staged_hold"), "staged cancel"))
	await _cancel_to_idle(site, 10)
	_pass("J", "Staged physical cancellation")
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return authority._a_token != null, "sealed cancel"))
	await _cancel_to_idle(site, 10)
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _build_phase(&"completion_pending"), "preterminal cancel"))
	await _cancel_to_idle(site, 10)
	var button := world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator") as Button
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _build_phase(&"working"), "working for paused cancellation"))
	button.pressed.emit()
	assert(await _wait(func() -> bool: return _build_phase(&"i2c_parked"), "park before cancellation"))
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(func() -> bool: return authority._i2c_cancel_phase != &"idle", "paused cancel intent"))
	button.pressed.emit()
	assert(await _wait(_ready_idle, "paused cancellation settled"))
	assert(stock.get_total_amount() == 10 and _conserved())
	_pass("K", "Sealed, preterminal active and paused cancellation")
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _build_phase(&"working"), "working for outage"))
	assert(await _wait(func() -> bool: return site.job._lifecycle.elapsed_seconds >= 0.5, "pre-outage work"))
	button.pressed.emit()
	assert(await _wait(func() -> bool: return _build_phase(&"i2c_parked"), "park"))
	var elapsed: float = site.job._lifecycle.elapsed_seconds
	assert(site.job.state == ConstructionJob.State.PAUSED and authority._a_allocator().get_allocated_units(site) == 0)
	await _frames(30)
	assert(site.job._lifecycle.elapsed_seconds == elapsed and _conserved())
	_pass("L", "Actual outage and frozen clock")
	button.pressed.emit()
	assert(await _wait(func() -> bool: return _build_phase(&"i2c_resume_outbound"), "resume flight"))
	button.pressed.emit()
	assert(await _wait(func() -> bool: return _build_phase(&"i2c_parked"), "repeat outage"))
	assert(site.job._lifecycle.elapsed_seconds == elapsed)
	button.pressed.emit()
	assert(await _wait(func() -> bool: return _build_phase(&"working"), "resume"))
	assert(site.job._lifecycle.elapsed_seconds == elapsed and authority._a_allocator().get_allocated_units(site) == 7)
	_pass("M", "Restored allocation and original job resumption")
	assert(site.job != first_job and authority._guard_token != first_generation)
	first_job.state_changed.emit(ConstructionJob.State.CONSTRUCTING)
	first_job.job_cancelled.emit()
	authority._on_site_exited(first_id)
	assert(not authority._quarantined and site.job.state == ConstructionJob.State.CONSTRUCTING)
	assert(await _wait(_ready_idle, "second completion"))
	assert(authority._c2_press_count() == 2 and stock.get_total_amount() == 5 and authority.i2c_history_snapshot().committed == 10 and _conserved())
	site = await _authorize(THIRD)
	assert(await _wait(_ready_idle, "third completion"))
	assert(authority._c2_press_count() == 3 and stock.get_total_amount() == 0 and authority.i2c_history_snapshot().committed == 15 and _conserved())
	site = await _plan_at(FOURTH)
	assert(adapter._authorize_blueprint_site(site))
	assert(await _wait(func() -> bool: return authority.b_last_result == &"insufficient_stock", "depletion denial"))
	assert(site.job.state == ConstructionJob.State.PLANNED and stock.get_total_amount() == 0 and not authority._b_helper().has_claim())
	_pass("N", "Successors, stale callbacks, cumulative conservation and depletion")
	assert(not bool(driver.call("request_intent", self, site, &"authorize")))
	assert(not authority.cancel_planned_site(site, adapter))
	await _cancel_to_idle(site, 0)
	var snapshot: Dictionary = driver.call("status_snapshot")
	assert(snapshot.ready and snapshot.stock == 0 and snapshot.committed == 15 and snapshot.accounted == 15 and snapshot.presses == 3 and snapshot.grant == 0)
	assert(not authority.is_physics_processing() and not authority._c_worker().is_physics_processing() and not authority._c2_worker().is_physics_processing())
	# Real inherited hostile AI must still destroy structures and trigger the
	# original history quarantine, without treating a completed bill as refundable.
	var enemy := world.get_node("PrototypeMovingZombie") as Node3D
	var melee := enemy.get_node("MeleeComponent") as ZombieMeleeComponent
	var destruction := world.get_node("WorldDestructionService") as WorldDestructionService
	assert(enemy.process_mode == Node.PROCESS_MODE_DISABLED and melee.attacks_landed == 0)
	assert(destruction.destroy_on_zero_hp and authority.i2c_history_snapshot().valid)
	var ticks_before: int = int(driver.call("status_snapshot").ticks)
	enemy.process_mode = Node.PROCESS_MODE_INHERIT
	assert(await _wait(func() -> bool: return authority._quarantined, "real inherited zombie destroys retired Press"))
	assert(melee.attacks_landed > 0 and destruction.successful_destructions > 0)
	assert(authority._c2_press_count() < 3 and not authority.i2c_history_snapshot().valid)
	assert(stock.get_total_amount() == 0 and authority.i2c_history_snapshot().committed == 15 and _conserved())
	await _frames(6)
	assert(int(driver.call("status_snapshot").ticks) == ticks_before)
	print("O combat subtrial: real inherited destruction, history quarantine and no construction refund PASS")
	await _setup()
	# A competing driver invalidates the exact composition without advancing.
	var duplicate := Node.new()
	duplicate.set_script(driver.get_script())
	duplicate.name = "ForeignInteractiveDriver"
	world.add_child(duplicate)
	await _frames(3)
	assert(authority._quarantined and not authority._i2c_b_context())
	await _setup()
	var dock := world.get_node("MainHub/ReservationPickupDock")
	dock.queue_free()
	await _frames(15)
	assert(authority._quarantined and stock.get_total_amount() == 15 and authority._c2_press_count() == 0)
	_pass("O", "Foreign intents, direct routes, real combat destruction, competing driver and lost dependency")
	assert(snapshot.accounted == 15 and snapshot.presses == 3 and snapshot.elapsed == 0.0)
	_pass("P", "Authoritative telemetry, conservation and single driver")
	assert(passed == 16)
	print("I2C-B INTERACTIVE SMOKE: 16/16 sections passed")
