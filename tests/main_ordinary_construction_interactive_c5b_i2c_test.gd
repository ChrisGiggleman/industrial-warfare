extends Node

# First interactive integration candidate: uses the real adapter's placement
# seam and physics-driven intent route, never direct positive action calls.
# Manual mouse/keyboard verification remains separate.
const WORLD := preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn")
const MAIN := preload("res://scenes/core/main.tscn")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const PLACE := Transform3D(Basis.IDENTITY, Vector3(-4.5, 0, 0.5))
const SECOND := Transform3D(Basis.IDENTITY, Vector3(-1.5, 0, 3.5))
var world: Node3D
var owner: MainOrdinaryConstructionAuthorityC5BI2B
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
		if is_instance_valid(owner) and owner._quarantined:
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
	add_child(world)
	owner = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	adapter = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B
	driver = world.get_node("InteractiveConstructionDriver")
	stock = world.get_node("MainHub/InventoryComponent") as InventoryComponent
	await _frames(6)

func _plan_at(placement: Transform3D) -> ConstructionSite:
	adapter.placement_mode_active = true
	adapter.demolition_mode_active = false
	adapter.selected_building_index = adapter.buildable_definitions.find(PRESS)
	if not adapter.blueprint_mode_active:
		assert(adapter._toggle_blueprint_mode())
	var site := adapter._create_blueprint_site(PRESS, placement)
	adapter.placement_mode_active = false
	adapter.blueprint_mode_active = false
	adapter._destroy_placement_ghost()
	assert(is_instance_valid(site), str(owner.preflight_snapshot()))
	await _frames(4)
	return site

func _authorize(placement: Transform3D = PLACE) -> ConstructionSite:
	var site: ConstructionSite = await _plan_at(placement)
	assert(adapter._authorize_blueprint_site(site))
	assert(not adapter._authorize_blueprint_site(site))
	return site

func _ready_idle() -> bool:
	return owner._original_site() == null and owner._c2_phase == &"idle" and owner._i2c_cancel_phase == &"idle" and not owner._settling and owner.preflight_snapshot().can_plan

func _log_phase(phase: StringName) -> bool:
	return owner._c_controller().phase == phase

func _build_phase(phase: StringName) -> bool:
	return owner._i2b2_b_controller().phase == phase

func _conserved() -> bool:
	var snap: Dictionary = driver.call("status_snapshot")
	return snap.get("accounted", -1) == 15

func _cancel_to_idle(site: ConstructionSite, expected_stock: int) -> void:
	assert(adapter._cancel_blueprint_site(site))
	assert(not adapter._cancel_blueprint_site(site))
	assert(await _wait(_ready_idle, "cancel and retire"))
	assert(stock.get_total_amount() == expected_stock and _conserved())

func _run() -> void:
	await _setup()
	assert(owner._i2c_b_context() and owner._latched and owner.preflight_snapshot().can_plan)
	assert(stock.get_total_amount() == 15)
	var legacy := MAIN.instantiate()
	add_child(legacy)
	assert(legacy.get_node_or_null("InteractiveConstructionDriver") == null)
	legacy.queue_free()
	await _frames(3)
	_pass("A", "Exact interactive host and legacy Main isolation")
	var site: ConstructionSite = await _plan_at(PLACE)
	assert(not owner.preview_planned_admission(PRESS, SECOND, adapter))
	assert(adapter._authorize_all_blueprint_sites() == 1)
	assert(adapter._authorize_all_blueprint_sites() == 0)
	_pass("B", "Adapter blueprint seam and Ctrl+E route; one admitted site")
	assert(not owner.reserve_and_queue_c_for_verification(site, self))
	assert(not owner.physical_action_for_verification(site, driver, &"launch"))
	assert(not owner.i2c_b_dispatch(driver, RefCounted.new(), &"logistics", site, owner._guard_token, &"launch", 0.0))
	_pass("C", "Verification callers and forged driver dispatch rejected")
	assert(await _wait(func() -> bool: return owner._authorized_unclaimed, "queue"))
	assert(stock.get_total_amount() == 15 and owner._b_helper().has_claim())
	_pass("D", "Real one-time stock and claim")
	assert(await _wait(func() -> bool: return _log_phase(&"cargo_held"), "pickup"))
	assert(stock.get_total_amount() == 10 and owner._c_worker().cargo_amount() == 5 and _conserved())
	assert(await _wait(func() -> bool: return _log_phase(&"parked"), "delivery and home"))
	assert(owner._c_stage().physical_amount() == 5 and owner._c_worker().cargo_amount() == 0 and _conserved())
	_pass("E", "Physical delivery and home")
	assert(await _wait(func() -> bool: return _build_phase(&"working"), "builder working"))
	assert(owner._a_allocator().get_allocated_units(site) == 7 and site.job.state == ConstructionJob.State.CONSTRUCTING)
	assert(await _wait(func() -> bool: return site.job._lifecycle.elapsed_seconds >= 0.5, "work"))
	_pass("F", "Finite allocation, arrival, slot and bounded work")
	var first_job := site.job
	var first_generation := owner._guard_token
	assert(await _wait(_ready_idle, "completion and rearm"))
	assert(owner._c2_press_count() == 1 and stock.get_total_amount() == 10 and owner.i2c_history_snapshot().committed == 5 and _conserved())
	_pass("G", "Actual activation, commitment, exit, return and rearm")
	site = await _plan_at(SECOND)
	await _cancel_to_idle(site, 10)
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return owner._authorized_unclaimed, "reserved"))
	await _cancel_to_idle(site, 10)
	_pass("H", "Planned and reserved cancellation")
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _log_phase(&"cargo_held"), "loaded cancel"))
	await _cancel_to_idle(site, 10)
	_pass("I", "Loaded physical cancellation")
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _log_phase(&"staged_hold"), "staged cancel"))
	await _cancel_to_idle(site, 10)
	_pass("J", "Staged physical cancellation")
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return owner._a_token != null, "sealed cancel"))
	await _cancel_to_idle(site, 10)
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _build_phase(&"working"), "active cancel"))
	await _cancel_to_idle(site, 10)
	_pass("K", "Sealed and active cancellation")
	site = await _authorize(SECOND)
	assert(await _wait(func() -> bool: return _build_phase(&"working"), "working for outage"))
	assert(await _wait(func() -> bool: return site.job._lifecycle.elapsed_seconds >= 0.5, "pre-outage work"))
	var button := world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator") as Button
	button.pressed.emit()
	assert(await _wait(func() -> bool: return _build_phase(&"i2c_parked"), "park"))
	var elapsed: float = site.job._lifecycle.elapsed_seconds
	assert(site.job.state == ConstructionJob.State.PAUSED and owner._a_allocator().get_allocated_units(site) == 0)
	await _frames(30)
	assert(site.job._lifecycle.elapsed_seconds == elapsed and _conserved())
	_pass("L", "Actual outage and frozen clock")
	button.pressed.emit()
	assert(await _wait(func() -> bool: return _build_phase(&"working"), "resume"))
	assert(site.job._lifecycle.elapsed_seconds == elapsed and owner._a_allocator().get_allocated_units(site) == 7)
	_pass("M", "Restored allocation and original job resumption")
	assert(site.job != first_job and owner._guard_token != first_generation)
	assert(await _wait(_ready_idle, "second completion"))
	assert(owner._c2_press_count() == 2 and stock.get_total_amount() == 5 and owner.i2c_history_snapshot().committed == 10 and _conserved())
	_pass("N", "Successor identities and cumulative conservation")
	site = await _plan_at(Transform3D(Basis.IDENTITY, Vector3(-6.5, 0, 0.5)))
	assert(not bool(driver.call("request_intent", self, site, &"authorize")))
	assert(not owner.cancel_planned_site(site, adapter))
	await _cancel_to_idle(site, 5)
	_pass("O", "Foreign intents and direct cancellation route rejected")
	var snapshot: Dictionary = driver.call("status_snapshot")
	assert(snapshot.stock == 5 and snapshot.committed == 10 and snapshot.accounted == 15 and snapshot.presses == 2 and snapshot.grant == 0)
	assert(not owner.is_physics_processing() and not owner._c_worker().is_physics_processing() and not owner._c2_worker().is_physics_processing())
	_pass("P", "Authoritative telemetry and single driver")
	assert(passed == 16)
	print("I2C-B INTERACTIVE SMOKE: 16/16 sections passed")
