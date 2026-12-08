extends Node

# F2 standalone topology: the real playable PackedScene is a direct root
# child AND SceneTree.current_scene, just as in manual F6. The runner is
# a separate sibling, not the authorized world or a new authority host.
const WORLD := preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn")
const MAIN := preload("res://scenes/core/main.tscn")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const PLACE := Vector3(-4.5, 0.0, 0.5)
const SECOND := Vector3(-1.5, 0.0, 3.5)
const OUTSIDE := Vector3(-6.5, 0.0, 0.5)
const HUB := Vector3(-4.5, 0.0, 3.5)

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

func _setup() -> void:
	var tree := get_tree()
	tree.current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(4)
	world = WORLD.instantiate() as Node3D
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

func _run() -> void:
	await _setup()
	var legacy := MAIN.instantiate()
	assert(legacy.get_node_or_null("InteractiveConstructionDriver") == null)
	legacy.free()
	assert(not bool(adapter.call("_i2c_b_is_press_preview", world.get_node("MainHub"))))
	_pass("A", "Direct current-scene topology, startup and legacy isolation")

	_open_press()
	var ghost := _preview()
	assert(is_instance_valid(ghost) and ghost.get_parent() == world and ghost.scene_file_path == PRESS.building_scene.resource_path)
	assert(ghost.is_in_group("construction_preview") and ghost.process_mode == Node.PROCESS_MODE_DISABLED)
	assert((ghost.get_node("BuildingBody/CollisionShape3D") as CollisionShape3D).disabled)
	assert((ghost.get_node("BuildingRuntime") as BuildingRuntime).building_definition == null)
	_assert_idle_preview(0, 15, 0)
	_pass("B", "Actual hotbar Press selection and registered inert preview")

	await _frames(36)
	assert(_preview() == ghost)
	_assert_idle_preview(0, 15, 0)
	assert(authority._original_site() == null)
	_pass("C", "Persistent preview across bounded driver and physics frames")

	await _aim(PLACE)
	assert(adapter.placement_is_valid)
	await _aim(SECOND)
	assert(adapter.placement_is_valid and _preview() == ghost)
	_action(&"rotate_placement")
	await _frames(4)
	assert(is_equal_approx(_preview().rotation_degrees.y, 90.0) and _registered() and adapter.placement_is_valid)
	# Coverage is an execution/authorization gate, not a geometry gate.
	# A physically clear unsupported blueprint may exist but cannot claim
	# materials, launch workers or acquire power. Exercise both stages.
	var outside_site: ConstructionSite = await _plan_at(OUTSIDE)
	var network := world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	assert(not network.covers_site(outside_site), "outside fixture unexpectedly covered")
	_key(KEY_E, true)
	assert(adapter.i2_last_result == &"authorization_requested")
	assert(await _wait(func() -> bool: return authority.b_last_result == &"admission_denied", "outside coverage authorization denial", 120))
	var outside_snapshot: Dictionary = driver.call("status_snapshot")
	assert(outside_site.job.state == ConstructionJob.State.PLANNED and not authority._authorized_unclaimed and not authority._b_helper().has_claim())
	assert(outside_snapshot.stock == 15 and outside_snapshot.reserved == 0 and outside_snapshot.cargo == 0 and outside_snapshot.stage == 0 and outside_snapshot.sealed == 0 and outside_snapshot.committed == 0 and outside_snapshot.grant == 0 and outside_snapshot.elapsed == 0.0 and outside_snapshot.accounted == 15)
	assert(outside_snapshot.logistics == &"idle" and outside_snapshot.builder == &"idle" and not authority._quarantined)
	_key(KEY_X)
	assert(adapter.i2_last_result == &"cancel_requested", "outside blueprint cancellation: " + str(adapter.i2_last_result))
	assert(await _wait(_ready_idle, "outside blueprint cancel and rearm"))
	_assert_idle_preview(0, 15, 0)
	await _aim(HUB)
	assert(not adapter.placement_is_valid, "Hub overlap incorrectly admitted")
	_click()
	_assert_idle_preview(0, 15, 0)
	assert(authority._original_site() == null)
	_pass("D", "Actual cursor movement, rotation, uncovered authorization denial, cancellation and collision denial")

	var old_preview: WeakRef = weakref(_preview())
	adapter._select_building(adapter.buildable_definitions.find(STORAGE))
	await _frames(4)
	assert(not is_instance_valid(old_preview.get_ref()) and not _registered() and authority._c2_press_count() == 0 and not authority._quarantined)
	_key(KEY_8)
	await _frames(4)
	_assert_idle_preview(0, 15, 0)
	old_preview = weakref(_preview())
	_action(&"secondary_action")
	await _frames(4)
	assert(not adapter.placement_mode_active and not is_instance_valid(_preview()) and not is_instance_valid(old_preview.get_ref()))
	assert(authority.preflight_snapshot().can_plan and not authority._quarantined)
	_open_press()
	_key(KEY_P)
	assert(not adapter.blueprint_mode_active)
	await _aim(PLACE)
	assert(not adapter.placement_is_valid)
	_click()
	assert(adapter.i2_last_result == &"press_requires_blueprint_mode_P" and authority._original_site() == null)
	_key(KEY_P)
	_pass("E", "Building switch, queued ghost cleanup, exit/reentry and instant Press denial")

	var site: ConstructionSite = await _plan_at(PLACE)
	var site_id := site.get_instance_id()
	_click()
	assert(authority._original_site() == site and authority._plan_id == site_id and authority._c2_press_count() == 0 and stock.get_total_amount() == 15)
	assert(not authority._quarantined)
	_pass("F", "Actual pointer click, guarded blueprint site and duplicate rejection")

	await _setup()
	_open_press()
	await _aim(PLACE)
	var fake := PRESS.building_scene.instantiate() as Node3D
	fake.add_to_group("construction_preview")
	fake.process_mode = Node.PROCESS_MODE_DISABLED
	for child: Node in fake.find_children("*", "CollisionShape3D", true, false):
		(child as CollisionShape3D).disabled = true
	world.add_child(fake)
	fake.global_position = SECOND
	assert(_registered() and not bool(adapter.call("_i2c_b_is_press_preview", fake)) and authority._c2_press_count() == 1)
	assert(await _wait(func() -> bool: return authority._quarantined, "counterfeit preview quarantine", 120, true))
	assert(stock.get_total_amount() == 15)
	await _setup()
	_open_press()
	await _aim(PLACE)
	# Even the genuine reference ceases to be a preview if runtime state
	# has been initialized as a real building.
	(_preview().get_node("BuildingRuntime") as BuildingRuntime).initialize(PRESS)
	assert(not _registered() and authority._c2_press_count() == 1)
	assert(await _wait(func() -> bool: return authority._quarantined, "mutated preview quarantine", 120, true))
	assert(stock.get_total_amount() == 15)
	_pass("G", "Counterfeit and mutated registered preview fail closed")

	await _setup()
	_open_press()
	site = await _plan_at(PLACE)
	_key(KEY_E, true)
	assert(adapter.i2_last_result == &"authorization_requested")
	# Leave actual Press preview alive during delivery, construction,
	# terminal activation and retirement: count must remain authoritative.
	assert(await _wait(_ready_idle, "actual Press completion with persistent preview"))
	_assert_idle_preview(1, 10, 5)
	assert(authority.i2c_history_snapshot().valid)
	var completed: Node3D = null
	for child: Node in world.get_children():
		if child != _preview() and child.scene_file_path == PRESS.building_scene.resource_path and not child.is_queued_for_deletion():
			completed = child as Node3D
	assert(is_instance_valid(completed) and completed.is_in_group("player_built") and not bool(adapter.call("_i2c_b_is_press_preview", completed)))
	var completed_id := completed.get_instance_id()
	site = await _plan_at(SECOND)
	_key(KEY_X)
	assert(adapter.i2_last_result == &"cancel_requested")
	assert(await _wait(_ready_idle, "successor cancel and rearm"))
	_assert_idle_preview(1, 10, 5)
	assert(is_instance_valid(completed) and completed.get_instance_id() == completed_id and authority.i2c_history_snapshot().valid)
	_action(&"secondary_action")
	await _frames(4)
	assert(not is_instance_valid(_preview()) and authority._c2_press_count() == 1 and not authority._quarantined)
	_pass("H", "Real completion, live preview, successor cancel and conserved committed history")
	assert(passed == 8)
	print("I2C-B-F2 PREVIEW REGRESSION: 8/8 sections passed")
