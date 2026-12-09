extends Node

# Production candidate uses the same exact direct-current-scene topology
# as normal gameplay. This runner is only a sibling and never a driver.
const WORLD := preload("res://scenes/core/main_gameplay_c5b_i2c_c.tscn")
const LEGACY_B := preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn")
const INGOT := preload("res://data/items/test_ingot.tres")
const AMMO := preload("res://data/items/prototype_ammunition.tres")
const MAIN := preload("res://scenes/core/main.tscn")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const PLACE := Vector3(-4.5, 0.0, 0.5)
const SECOND := Vector3(-1.5, 0.0, 3.5)
const OUTSIDE := Vector3(-6.5, 0.0, 0.5)
const HUB := Vector3(-4.5, 0.0, 3.5)
const THIRD := Vector3(-4.5, 0.0, 6.5)
const FOURTH := Vector3(-7.5, 0.0, 3.5)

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

func _wait(check: Callable, label: String, limit: int = 7200, expect_fault: bool = false) -> bool:
	for i in range(limit):
		if bool(check.call()):
			return true
		if is_instance_valid(authority) and authority._quarantined and not expect_fault:
			push_error(label + ": " + str(driver.call("status_snapshot")))
			return false
		await _frames(1)
	push_error("Timed out: " + label + " " + str(driver.call("status_snapshot")))
	return false

func _pass(label: String, message: String) -> void:
	passed += 1
	print(label + ". " + message + " PASS")

func _setup(packed: PackedScene = WORLD) -> void:
	var tree := get_tree()
	tree.current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(4)
	world = packed.instantiate() as Node3D
	# Same positive-test isolation as accepted I2C-B. No authored scene,
	# authority, driver, clock, stock or destruction-service modifications.
	world.get_node("PrototypeMovingZombie").process_mode = Node.PROCESS_MODE_DISABLED
	tree.root.add_child(world)
	tree.current_scene = world
	authority = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	adapter = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B
	driver = world.get_node("InteractiveConstructionDriver")
	stock = world.get_node("MainHub/InventoryComponent") as InventoryComponent
	await _frames(8)
	assert(world.get_parent() == tree.root and tree.current_scene == world)
	assert(authority._latched and authority._i2c_b_context() and authority.preflight_snapshot().can_plan, str(authority.preflight_snapshot()))
	assert(stock.get_total_amount() == 15 and authority._c2_press_count() == 0)

func _key(code: Key, ctrl: bool = false) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = code
	event.keycode = code
	event.pressed = true
	event.ctrl_pressed = ctrl
	adapter._unhandled_input(event)

func _action(action_name: StringName) -> void:
	var event := InputEventAction.new()
	event.action = action_name
	event.pressed = true
	adapter._unhandled_input(event)

func _open_press() -> void:
	if not adapter.placement_mode_active:
		_action(&"toggle_placement_mode")
	if not adapter.blueprint_mode_active:
		_key(KEY_P)
	_key(KEY_8)
	assert(adapter.placement_mode_active and adapter.blueprint_mode_active and adapter._get_selected_building_definition() == PRESS)

func _preview() -> Node3D:
	return adapter.placement_ghost

func _registered() -> bool:
	return is_instance_valid(_preview()) and bool(adapter.call("_i2c_b_is_press_preview", _preview()))

func _assert_idle_preview(expected_count: int, expected_stock: int, expected_committed: int) -> void:
	var snap: Dictionary = driver.call("status_snapshot")
	assert(_registered(), "actual Press preview not classified")
	assert(not authority._quarantined and authority._c2_press_count() == expected_count and snap.presses == expected_count, str(snap))
	assert(snap.stock == expected_stock and snap.committed == expected_committed and snap.accounted == 15 and snap.reserved == 0)
	assert(snap.elapsed == 0.0 and snap.grant == 0 and authority.preflight_snapshot().can_plan, str(authority.preflight_snapshot()))

func _aim(point: Vector3) -> void:
	# Real camera projection, viewport cursor and inherited per-frame
	# ground ray/footprint checks. No manual ghost transform or green flag.
	var camera := world.get_node("CameraRig/Camera3D") as Camera3D
	assert(not camera.is_position_behind(point))
	var viewport := world.get_viewport()
	var screen := camera.unproject_position(point)
	assert(viewport.get_visible_rect().has_point(screen), "point outside viewport: " + str(screen))
	viewport.warp_mouse(screen)
	await _frames(6)
	assert(is_instance_valid(_preview()) and Vector2(_preview().global_position.x - point.x, _preview().global_position.z - point.z).length() < 0.25, "cursor warp/ground preview did not reach target: " + str({"target": point, "screen": screen, "mouse": viewport.get_mouse_position(), "ghost": _preview().global_position if is_instance_valid(_preview()) else Vector3.ZERO}))
	assert(not authority._quarantined, str(driver.call("status_snapshot")))

func _click() -> void:
	var event := InputEventMouseButton.new()
	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = true
	event.position = world.get_viewport().get_mouse_position()
	adapter._unhandled_input(event)

func _plan_at(point: Vector3) -> ConstructionSite:
	await _aim(point)
	assert(adapter.placement_is_valid, "valid physical preview denied: " + str(authority.preflight_snapshot()))
	_click()
	assert(adapter.i2_last_result == &"planned", str(adapter.i2_last_result))
	var site := authority._original_site()
	assert(is_instance_valid(site) and site.job.i2b_guard_matches(authority, authority._guard_token) and site.job.state == ConstructionJob.State.PLANNED)
	await _frames(5)
	assert(not authority._quarantined and _registered())
	return site

func _ready_idle() -> bool:
	return not authority._i2c_rearm_busy and Engine.get_physics_frames() != authority._i2c_rearm_frame and authority._original_site() == null and authority._c2_phase == &"idle" and authority._i2c_cancel_phase == &"idle" and not authority._settling and authority.preflight_snapshot().can_plan

func _plan_seam(point: Vector3) -> ConstructionSite:
	# The inherited public placement seam creates the real definition/job;
	# actual pointer/keyboard paths are exercised separately in C and D.
	_open_press()
	var site := adapter._create_blueprint_site(PRESS, Transform3D(Basis.IDENTITY, point))
	assert(is_instance_valid(site), str(authority.preflight_snapshot()))
	await _frames(5)
	return site

func _authorize_at(point: Vector3) -> ConstructionSite:
	var site: ConstructionSite = await _plan_seam(point)
	assert(is_instance_valid(site))
	_key(KEY_E, true)
	assert(adapter.i2_last_result == &"authorization_requested")
	return site

func _complete(point: Vector3) -> Node3D:
	var site: ConstructionSite = await _authorize_at(point)
	assert(is_instance_valid(site))
	assert(await _wait(_ready_idle, "complete and rearm"))
	var result := _press_at(point)
	assert(is_instance_valid(result))
	return result

func _press_at(point: Vector3) -> Node3D:
	for child: Node in world.get_children():
		if child is Node3D and child != _preview() and child.scene_file_path == PRESS.building_scene.resource_path and not child.is_queued_for_deletion() and child.global_position.distance_to(point) < 0.1:
			return child as Node3D
	return null

func _snapshot() -> Dictionary:
	return driver.call("status_snapshot")

func _ledger(expected_stock: int, committed: int, live: int, losses: int) -> bool:
	var snap := _snapshot()
	var history := authority.i2c_history_snapshot()
	return not authority._quarantined and history.valid and snap.stock == expected_stock and snap.committed == committed and snap.accounted == 15 and snap.presses == live and int(snap.get("proved_losses", -1)) == losses

func _service() -> WorldDestructionService:
	return world.get_node("WorldDestructionService") as WorldDestructionService

func _health(building: Node3D) -> BuildingHealthComponent:
	return building.get_node("BuildingHealthComponent") as BuildingHealthComponent

func _enemy() -> Node3D:
	return world.get_node("PrototypeMovingZombie") as Node3D

func _attack(building: Node3D, lethal: bool = true) -> void:
	# Real inherited movement/melee/depletion path. A test-only starting
	# position and attack damage make the postcommit return race bounded.
	# No direct destruction, fake receipt, timer, grant or Hub mutation.
	var enemy := _enemy()
	var melee := enemy.get_node("MeleeComponent") as ZombieMeleeComponent
	var movement := enemy.get_node("MovementComponent") as ZombieApproachComponent
	var hits := melee.attacks_landed
	var old_health := _health(building).current_health
	var source: WeakRef = weakref(building)
	enemy.global_position = building.global_position + Vector3(0, 0, 1.2)
	movement.automatic_target_selection = true
	movement.current_target = null
	melee.attack_damage = old_health if lethal else 1
	melee.cooldown_remaining = 0.0
	enemy.process_mode = Node.PROCESS_MODE_INHERIT
	for i in range(180):
		if melee.attacks_landed > hits:
			break
		await _frames(1)
	enemy.process_mode = Node.PROCESS_MODE_DISABLED
	assert(melee.attacks_landed == hits + 1, "real inherited enemy did not land the targeted hit")
	if lethal:
		assert(not is_instance_valid(source.get_ref()) or source.get_ref().is_queued_for_deletion())
	else:
		assert(is_instance_valid(source.get_ref()) and _health(building).current_health == old_health - 1)
	await _frames(5)

func _cancel_at_phase(point: Vector3, phase: StringName) -> void:
	var site: ConstructionSite
	if phase == &"planned":
		site = await _plan_seam(point)
	else:
		site = await _authorize_at(point)
		match phase:
			&"loaded": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "loaded"))
			&"staged": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"staged_hold", "staged"))
			&"sealed": assert(await _wait(func() -> bool: return authority._a_token != null, "sealed"))
			&"active": assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "active"))
	assert(is_instance_valid(site))
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(_ready_idle, "cancel " + str(phase)))
	assert(_ledger(10, 5, 0, 1))

func _demolish(building: Node3D) -> void:
	if not adapter.placement_mode_active:
		_action(&"toggle_placement_mode")
	if not adapter.demolition_mode_active:
		_action(&"demolish_selected")
	assert(adapter.demolition_mode_active)
	var camera := world.get_node("CameraRig/Camera3D") as Camera3D
	var screen := camera.unproject_position(building.global_position + Vector3(0, 0.5, 0))
	assert(world.get_viewport().get_visible_rect().has_point(screen))
	world.get_viewport().warp_mouse(screen)
	await _frames(5)
	_click()
	assert(adapter.i2_last_result == &"press_demolished", str(adapter.i2_last_result))
	_action(&"secondary_action")
	await _frames(5)

func _run() -> void:
	# A: authored production opt-in, direct-root exclusion and old base.
	var off := WORLD.instantiate() as Node3D
	var off_owner := off.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	off_owner.enable_main_gameplay_construction = false
	var tree := get_tree()
	tree.current_scene = null
	tree.root.add_child(off)
	tree.current_scene = off
	await _frames(8)
	assert(not off_owner._latched and not off_owner._i2c_b_context())
	off_owner.enable_main_gameplay_construction = true
	await _frames(5)
	assert(not off_owner._latched and not off_owner._i2c_c_context())
	tree.current_scene = null
	off.queue_free()
	await _frames(5)
	var hosted := WORLD.instantiate() as Node3D
	add_child(hosted)
	await _frames(8)
	assert(not (hosted.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B)._latched)
	hosted.queue_free()
	await _frames(5)
	for packed: PackedScene in [MAIN, preload("res://scenes/core/playable_main_construction_foundation_c5b_i1.tscn"), preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2.tscn"), preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2b.tscn"), LEGACY_B]:
		var inherited := packed.instantiate()
		var old_owner := inherited.get_node_or_null("OrdinaryConstructionAuthority")
		assert(not is_instance_valid(old_owner) or not (old_owner is MainOrdinaryConstructionAuthorityC5BI2B) or not bool(old_owner.get("enable_main_gameplay_construction")))
		inherited.free()
	var configured := str(ProjectSettings.get_setting("application/run/main_scene"))
	if configured.begins_with("uid://"):
		configured = ResourceUID.get_id_path(ResourceUID.text_to_id(configured))
	assert(configured == "res://scenes/core/main.tscn")
	await _setup()
	assert(authority._i2c_c_context())
	_pass("A", "Exact direct production admission, default-off/hosted denial, unchanged F5 entry")

	# B: real authored services and no extra driver permission.
	assert(stock.max_capacity == 40 and stock.get_mutation_revision() == 1)
	assert(authority._c2_hub().rated_generation == 12 and authority._c2_hub().get_power_node().coverage_radius == 4.5)
	assert(authority._c_worker() != authority._c2_worker() and not authority._c_worker().is_physics_processing() and not authority._c2_worker().is_physics_processing())
	assert(authority._c_stage().physical_amount() == 0 and authority._a_allocator()._requests.is_empty() and authority._b_helper().valid_ledger())
	assert(not authority.configure_foundation() and stock.get_total_amount() == 15)
	assert(not bool(driver.call("request_intent", self, null, &"authorize")))
	_pass("B", "One real authority, two roles, one-time stock and finite network")

	# C: actual cursor/hotbar/rotation, collision, uncovered plan and
	# normal non-Press placement; no manual green ghost.
	_open_press()
	await _aim(PLACE)
	assert(_registered() and adapter.placement_is_valid)
	_action(&"rotate_placement")
	await _frames(5)
	assert(is_equal_approx(_preview().rotation_degrees.y, 90.0))
	await _aim(HUB)
	assert(not adapter.placement_is_valid)
	_click()
	assert(authority._original_site() == null)
	var site: ConstructionSite = await _plan_at(OUTSIDE)
	_key(KEY_E, true)
	assert(await _wait(func() -> bool: return authority.b_last_result == &"admission_denied", "uncovered authorization"))
	_key(KEY_X)
	assert(await _wait(_ready_idle, "uncovered cancellation"))
	_key(KEY_P)
	await _aim(PLACE)
	assert(not adapter.placement_is_valid)
	_click()
	assert(adapter.i2_last_result == &"press_requires_blueprint_mode_P")
	adapter._select_building(adapter.buildable_definitions.find(STORAGE))
	await _aim(Vector3(-1, 0, 3))
	assert(adapter.placement_is_valid)
	_click()
	await _frames(6)
	var storage_count := 0
	for child: Node in world.get_children():
		if child != _preview() and child.scene_file_path == STORAGE.building_scene.resource_path:
			storage_count += 1
	assert(storage_count == 1 and _ledger(15, 0, 0, 0))
	_pass("C", "Real placement, coverage, Press-only authorization and legacy Storage")

	# D: full real Press lifecycle; keep the actual preview registered.
	await _setup()
	_open_press()
	site = await _plan_at(PLACE)
	_key(KEY_E, true)
	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "pickup"))
	assert(stock.get_total_amount() == 10 and authority._c_worker().cargo_amount() == 5 and _snapshot().accounted == 15)
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "finite work"))
	assert(authority._a_allocator().get_allocated_units(site) == 7)
	assert(await _wait(_ready_idle, "commit and retire"))
	assert(_registered() and _ledger(10, 5, 1, 0))
	_pass("D", "Real transport, finite work, five committed and retirement")

	# E: original real Press operates and takes nonlethal damage before
	# retirement. Actual operational input uses its inventory API only.
	site = await _authorize_at(SECOND)
	assert(await _wait(func() -> bool: return authority._c2_phase == &"return_ready" or authority._c2_phase == &"returning", "second postcommit"))
	var second := _press_at(SECOND)
	assert(is_instance_valid(second))
	var input := second.get_node("InputInventory") as InventoryComponent
	assert(input.add_item(INGOT, 2) == 2)
	await _attack(second, false)
	assert(await _wait(_ready_idle, "operating Press retirement"))
	assert(_ledger(5, 10, 2, 0))
	assert(await _wait(func() -> bool: return (second.get_node("OutputInventory") as InventoryComponent).get_amount(AMMO) >= 4, "real production"))
	_pass("E", "Operating cargo and nonlethal combat do not block return")

	# F: destruction after irrevocable commitment but before builder home.
	await _setup()
	site = await _authorize_at(PLACE)
	assert(await _wait(func() -> bool: return authority._c2_phase == &"return_ready" or authority._c2_phase == &"returning", "current postcommit"))
	var first := _press_at(PLACE)
	assert(is_instance_valid(first))
	var first_id := first.get_instance_id()
	await _attack(first)
	assert(authority._i2c_c_losses.has(first_id) and _service().successful_destructions == 1)
	assert(authority._i2c_c_losses[first_id].phase in [&"site_pending", &"site_exited", &"return_ready", &"returning", &"home"], "destruction must precede retirement")
	assert(await _wait(_ready_idle, "destroyed current building return/rearm"))
	assert(_ledger(10, 5, 0, 1))
	_pass("F", "Genuine postcommit loss before retirement, no refund")

	# G: after retirement, ordinary destruction preserves commitment.
	second = await _complete(SECOND)
	var second_id := second.get_instance_id()
	await _attack(second)
	assert(_service().successful_destructions == 2 and authority._i2c_c_losses.has(second_id) and _ledger(5, 10, 0, 2) and authority.preflight_snapshot().can_plan)
	_pass("G", "Genuine retired Press destruction permits successor")

	# H: older building loss while original successor is constructing.
	await _setup()
	first = await _complete(PLACE)
	first_id = first.get_instance_id()
	site = await _authorize_at(SECOND)
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "successor active"))
	var job := site.job
	var generation := authority._guard_token
	var elapsed := job._lifecycle.elapsed_seconds
	await _attack(first)
	assert(authority._i2c_c_losses.has(first_id) and authority._original_site() == site and site.job == job and authority._guard_token == generation and job._lifecycle.elapsed_seconds >= elapsed)
	assert(await _wait(_ready_idle, "successor after older loss"))
	assert(_ledger(5, 10, 1, 1))
	_pass("H", "Older loss during active successor preserves original job and custody")

	# I: actual player raycast demolition and cargo recovery.
	second = _press_at(SECOND)
	second_id = second.get_instance_id()
	var output := second.get_node("OutputInventory") as InventoryComponent
	assert(output.add_item(AMMO, 3) == 3)
	await _demolish(second)
	var loss: Dictionary = authority._i2c_c_losses[second_id]
	var cache := loss.cache.get_ref() as WorldSalvageCache
	assert(loss.cause == &"demolition" and loss.cargo.get(AMMO, 0) == 3 and is_instance_valid(cache) and cache.inventory.get_amount(AMMO) == 3)
	assert(_ledger(5, 10, 0, 2))
	_pass("I", "Real demolition input, exact independent salvage and no refund")

	# J: no caller may mint or replay proof outside the service transaction.
	assert(loss.is_read_only() and loss.cargo.is_read_only() and loss.credited.is_read_only() and loss.cargo == loss.credited)
	assert(authority._i2c_c_loss_valid(second_id, loss.generation, loss.commit))
	assert(not authority._i2c_c_loss_valid(second_id, RefCounted.new(), loss.commit))
	assert(not authority._i2c_c_loss_valid(second_id + 1, loss.generation, loss.commit))
	assert(not authority._i2c_c_begin_loss(self, null, &"combat", RefCounted.new(), loss.cargo))
	assert(not authority._i2c_c_finish_loss(_service(), loss.ticket, null, cache))
	assert(_service()._i2c_c_destroy(_press_at(SECOND), &"demolition") == null)
	assert(_ledger(5, 10, 0, 2) and authority._i2c_c_pending_loss.is_empty())
	_pass("J", "Immutable exact receipt, stale and forged transaction rejection")

	# K: unexplained removal and counterfeit/reparented identity fail closed.
	await _setup()
	first = await _complete(PLACE)
	first.queue_free()
	assert(await _wait(func() -> bool: return authority._quarantined, "unproved deletion", 120, true))
	assert(authority._i2c_c_losses.is_empty() and stock.get_total_amount() == 10)
	await _setup()
	first = await _complete(PLACE)
	var foreign := Node3D.new()
	world.add_child(foreign)
	first.reparent(foreign, true)
	assert(await _wait(func() -> bool: return authority._quarantined, "unproved reparent", 120, true))
	assert(authority._i2c_c_losses.is_empty())
	await _setup()
	_open_press()
	var fake := PRESS.building_scene.instantiate() as Node3D
	fake.add_to_group("construction_preview")
	fake.process_mode = Node.PROCESS_MODE_DISABLED
	world.add_child(fake)
	assert(not bool(adapter.call("_i2c_b_is_press_preview", fake)))
	assert(await _wait(func() -> bool: return authority._quarantined, "counterfeit preview", 120, true))
	_pass("K", "Unproved deletion/reparent and counterfeit preview remain faults")

	# L: malformed source inventory forces actual salvage preflight failure.
	await _setup()
	first = await _complete(PLACE)
	var damaged_stock := first.get_node("InputInventory") as InventoryComponent
	damaged_stock.items["invalid item key"] = 1
	var health := _health(first)
	assert(health.take_damage(health.current_health) > 0)
	await _frames(10)
	assert(is_instance_valid(first) and not first.is_queued_for_deletion() and _service().failed_health_destructions == 1 and _service().successful_destructions == 0 and authority._i2c_c_losses.is_empty())
	assert(await _wait(func() -> bool: return authority._quarantined, "unproved failed salvage", 120, true))
	assert(stock.get_total_amount() == 10 and authority.i2c_history_snapshot().committed == 5)
	_pass("L", "Failed salvage leaves source and no false destruction receipt")

	# M: all cancellation boundaries after an earlier committed loss.
	await _setup()
	first = await _complete(PLACE)
	await _attack(first)
	for phase: StringName in [&"planned", &"loaded", &"staged", &"sealed", &"active"]:
		await _cancel_at_phase(SECOND, phase)
	_pass("M", "Planned/loaded/staged/sealed/active cancellation and conserved return")

	# N: actual generator control and same-job pause/resume after loss.
	site = await _authorize_at(SECOND)
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "outage work"))
	job = site.job
	generation = authority._guard_token
	var button := world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator") as Button
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"i2c_parked", "outage park"))
	elapsed = job._lifecycle.elapsed_seconds
	assert(job.state == ConstructionJob.State.PAUSED and authority._a_allocator().get_allocated_units(site) == 0)
	await _frames(30)
	assert(job._lifecycle.elapsed_seconds == elapsed and _snapshot().accounted == 15)
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "resume"))
	assert(site.job == job and authority._guard_token == generation and job._lifecycle.elapsed_seconds == elapsed and authority._a_allocator().get_allocated_units(site) == 7)
	assert(await _wait(_ready_idle, "resumed completion"))
	assert(_ledger(5, 10, 1, 1))
	_pass("N", "Actual finite power pause and same-job resumption")

	# O: same-world three successes with one loss; no artificial refill.
	var third: Node3D = await _complete(THIRD)
	assert(is_instance_valid(third) and _ledger(0, 15, 2, 1))
	site = await _authorize_at(FOURTH)
	assert(await _wait(func() -> bool: return authority.b_last_result == &"insufficient_stock", "fourth authorization"))
	assert(site.job.state == ConstructionJob.State.PLANNED and not authority._b_helper().has_claim())
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(_ready_idle, "depleted plan cancellation"))
	assert(_ledger(0, 15, 2, 1))
	_pass("O", "Cumulative conservation, actual live count and finite budget")

	# P: original interactive B still deliberately quarantines on loss;
	# exact C-only behavior must not silently broaden its historical gate.
	await _setup(LEGACY_B)
	assert(not authority._i2c_c_context())
	first = await _complete(PLACE)
	await _attack(first)
	assert(await _wait(func() -> bool: return authority._quarantined, "legacy B genuine combat quarantine", 120, true))
	assert(not authority.i2c_history_snapshot().valid and stock.get_total_amount() == 10 and authority._i2c_c_losses.is_empty())
	await _setup()
	var duplicate := Node.new()
	duplicate.set_script(driver.get_script())
	duplicate.name = "ForeignInteractiveDriver"
	world.add_child(duplicate)
	assert(await _wait(func() -> bool: return authority._quarantined, "duplicate driver", 120, true))
	assert(not authority._i2c_c_context() and stock.get_total_amount() == 15)
	_pass("P", "Legacy B quarantine, no implicit activation and competing-driver denial")
	assert(passed == 16)
	print("I2C-C0 PRODUCTION READINESS: 16/16 sections passed")
