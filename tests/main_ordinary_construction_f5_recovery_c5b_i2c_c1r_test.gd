extends Node

# C1R: actual configured production world, live enemy, only ordinary input for placement.
const PRODUCTION_PATH := "res://scenes/core/main_gameplay_c5b_i2c_c.tscn"
const BELT := preload("res://data/buildings/conveyor_belt.tres")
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

var configured_scene: PackedScene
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

func _setup(preparation: float = -1.0) -> void:
	var tree := get_tree()
	tree.current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(4)
	assert(is_instance_valid(configured_scene) and configured_scene.resource_path == PRODUCTION_PATH)
	world = configured_scene.instantiate() as Node3D
	if preparation >= 0.0:
		world.get_node("InteractiveConstructionDriver").set("enemy_preparation_seconds", preparation)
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
	assert(world.scene_file_path == PRODUCTION_PATH and authority._i2c_c_context())

const EXTRACTOR := preload("res://data/buildings/test_extractor.tres")
const SMELTER := preload("res://data/buildings/test_smelter.tres")
const FACTORY_PRESS := Vector3(-1.5, 0, 2.5)

func _normal_select(key: Key, turns: int) -> void:
	if not adapter.placement_mode_active:
		_action(&"toggle_placement_mode")
	if adapter.blueprint_mode_active:
		_key(KEY_P)
	_key(key)
	for i in range(turns):
		_action(&"rotate_placement")
	await _frames(4)
	assert(not adapter.blueprint_mode_active)

func _place(key: Key, turns: int, point: Vector3) -> Node3D:
	await _normal_select(key, turns)
	await _aim(point)
	assert(adapter.placement_is_valid, "ordinary placement blocked at " + str(point))
	var definition := adapter._get_selected_building_definition()
	var previous: Array[int] = []
	for child: Node in world.get_children():
		previous.append(child.get_instance_id())
	_click()
	await _frames(8)
	for child: Node in world.get_children():
		if child is Node3D and child != _preview() and not previous.has(child.get_instance_id()) and child.is_in_group("player_built") and not child.is_in_group("construction_preview") and child.scene_file_path == definition.building_scene.resource_path and not child.is_queued_for_deletion():
			return child as Node3D
	assert(false, "ordinary click did not create " + str(definition.display_name) + " at " + str(point))
	return null

func _enemy() -> Node3D:
	return world.get_node("PrototypeMovingZombie") as Node3D

func _movement() -> ZombieApproachComponent:
	return _enemy().get_node("MovementComponent") as ZombieApproachComponent

func _melee() -> ZombieMeleeComponent:
	return _enemy().get_node("MeleeComponent") as ZombieMeleeComponent

func _run() -> void:
	var configured := str(ProjectSettings.get_setting("application/run/main_scene"))
	assert(configured == PRODUCTION_PATH)
	configured_scene = load(configured) as PackedScene
	await _setup()
	var enemy_start := _enemy().global_position
	assert(_enemy().can_process() and _movement().preparation_remaining > 118.0 and _melee().attacks_landed == 0)
	await _frames(60)
	assert(_enemy().global_position.is_equal_approx(enemy_start) and _melee().attacks_landed == 0 and _movement().movement_status == "Preparing")
	assert(_snapshot().preparation_remaining < 120.0 and _snapshot().preparation_remaining > 0.0)
	_pass("A", "Default live 120-second preparation, actual countdown and no early attack")

	_open_press()
	await _aim(OUTSIDE)
	assert(_snapshot().covered_corners < 4 and adapter.placement_is_valid)
	var site := await _plan_at(OUTSIDE)
	_key(KEY_E, true)
	assert(await _wait(func() -> bool: return _snapshot().authorization_feedback == &"footprint_outside_power_coverage", "coverage rejection", 180))
	await _frames(60)
	assert(_snapshot().authorization_feedback == &"footprint_outside_power_coverage" and _snapshot().covered_corners < 4)
	assert(site.job.state == ConstructionJob.State.PLANNED and _ledger(15, 0, 0, 0))
	_pass("B", "Coverage denial remains visible with no stock reservation")

	await _setup()
	var obstacle := await _place(KEY_5, 0, Vector3(-4, 0, 0))
	assert(is_instance_valid(obstacle))
	_open_press()
	await _aim(PLACE)
	assert(not adapter.placement_is_valid)
	_click()
	assert(authority._original_site() == null and _ledger(15, 0, 0, 0))
	_pass("C", "Real belt body overlap remains blocked")

	# Ordinary production route on authored ground. Build extractor first,
	# then connect the ore belt and snap the smelter onto its free endpoint.
	await _setup()
	var extractor := await _place(KEY_1, 1, Vector3(5.5, 0, 3))
	assert(extractor.get_node("BuildingRuntime").building_definition == EXTRACTOR)
	var ore_belt := await _place(KEY_5, 1, Vector3(4, 0, 3)) as ConveyorSegment
	assert(is_instance_valid(ore_belt) and ore_belt.input_building_port == extractor.get_node("OutputPort"))
	var smelter := await _place(KEY_4, 2, Vector3(2.5, 0, 2.5))
	assert(smelter.get_node("BuildingRuntime").building_definition == SMELTER and ore_belt.output_building_port == smelter.get_node("InputPort"))
	var feeder := await _place(KEY_5, 1, Vector3(1, 0, 3)) as ConveyorSegment
	assert(is_instance_valid(feeder) and feeder.input_building_port == smelter.get_node("OutputPort"))
	var terminal := await _place(KEY_5, 1, Vector3(0, 0, 3)) as ConveyorSegment
	assert(is_instance_valid(terminal) and feeder.next_segment == terminal and terminal.previous_segment == feeder)
	var terminal_transform := terminal.global_transform
	var extractor_component := extractor.get_node("ExtractorComponent") as ExtractorComponent
	assert(await _wait(func() -> bool: return is_instance_valid(extractor_component.resource_node) and (terminal.get_node("CargoInventory") as InventoryComponent).get_amount(INGOT) > 0, "mined ore to actual terminal ingot", 1200))
	_pass("D", "Player-built extractor, ore belt, smelter and physical ingot feeder")

	_open_press()
	_action(&"rotate_placement")
	_action(&"rotate_placement")
	await _aim(FACTORY_PRESS)
	assert(_snapshot().covered_corners == 4 and adapter.placement_is_valid, str(_snapshot()))
	site = await _plan_at(FACTORY_PRESS)
	_key(KEY_E, true)
	assert(await _wait(func() -> bool: return _snapshot().authorization_feedback == &"approved", "adjacent authorized", 180))
	assert(await _wait(_ready_idle, "adjacent completion and rearm", 3600))
	var press := _press_at(FACTORY_PRESS)
	assert(is_instance_valid(press) and _ledger(10, 5, 1, 0))
	assert(terminal.global_transform.is_equal_approx(terminal_transform))
	assert(terminal.output_building_port == press.get_node("InputPort") and (press.get_node("InputPort") as ItemPortComponent).connected_conveyor == terminal)
	_pass("E", "Adjacent Press authorization, full guarded mission and post-retirement reciprocal input")

	_action(&"secondary_action")
	await _frames(4)
	var output_belt := await _place(KEY_5, 1, Vector3(-3, 0, 3)) as ConveyorSegment
	assert(is_instance_valid(output_belt) and output_belt.input_building_port == press.get_node("OutputPort"))
	var rounds := output_belt.get_node("CargoInventory") as InventoryComponent
	assert(await _wait(func() -> bool: return rounds.get_amount(AMMO) > 0, "real mined ore through full chain to rounds", 1800))
	assert(_snapshot().accounted == 15 and not authority._quarantined and _movement().preparation_remaining > 0.0)
	_pass("F", "Real ammunition reaches normally placed output belt; no material injection or transform writes")

	# Independent short authored preparation config: enemy stays enabled
	# and resumes its real movement and melee without test-forced targeting.
	await _setup(3.0)
	# Storage has an odd 1x3 footprint; its legal origins use integer X/Z.
	var target := await _place(KEY_3, 0, Vector3(2, 0, -3))
	var health := target.get_node("BuildingHealthComponent") as BuildingHealthComponent
	var hp := health.current_health
	assert(_enemy().can_process() and _movement().preparation_remaining > 0.0 and _melee().attacks_landed == 0)
	assert(await _wait(func() -> bool: return _movement().preparation_remaining <= 0.0, "preparation expiry", 300))
	assert(await _wait(func() -> bool: return _melee().attacks_landed > 0, "natural hostile attack after countdown", 1800))
	assert(not is_instance_valid(target) or not is_instance_valid(health) or health.current_health < hp)
	_pass("G", "Configurable preparation expires and natural hostile melee resumes")
	assert(passed == 7)
	print("I2C-C1R isolated recovery: ", passed, "/7 sections PASS")
