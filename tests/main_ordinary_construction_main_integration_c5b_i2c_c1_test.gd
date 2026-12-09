extends Node

# C1 integration loads the actual configured scene. The F6 runner is a
# direct-root sibling only; normal F5 launch is separately manually tested.
# Positive lifecycle helpers adapted from immutable accepted C0, not a
# second scheduler, ledger, or alternate production world.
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

func _setup(live_startup: bool = false) -> void:
	var tree := get_tree()
	tree.current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(4)
	assert(is_instance_valid(configured_scene) and configured_scene.resource_path == PRODUCTION_PATH)
	world = configured_scene.instantiate() as Node3D
	# A tests ordinary authored live startup before any isolation. Later
	# stable lifecycle trials isolate unrelated attacks only in this runner.
	if not live_startup:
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
	assert(world.scene_file_path == PRODUCTION_PATH and authority._i2c_c_context())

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
			&"reserved": assert(await _wait(func() -> bool: return authority._authorized_unclaimed, "reserved"))
			&"unpicked": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"pickup_outbound", "unpicked"))
			&"loaded": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "loaded"))
			&"staged": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"staged_hold", "staged"))
			&"sealed": assert(await _wait(func() -> bool: return authority._a_token != null, "sealed"))
			&"active": assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "active"))
	assert(is_instance_valid(site))
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(_ready_idle, "cancel " + str(phase)))
	assert(_ledger(15, 0, 0, 0))
	assert(authority._c_worker().global_position.is_equal_approx(Vector3(-5.15, 2, 3.5)))
	assert(authority._c2_worker().global_position.is_equal_approx(Vector3(-3.85, 2, 3.5)))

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


func _point_at(point: Vector3) -> void:
	var camera := world.get_node("CameraRig/Camera3D") as Camera3D
	var screen := camera.unproject_position(point)
	assert(world.get_viewport().get_visible_rect().has_point(screen))
	world.get_viewport().warp_mouse(screen)
	await _frames(5)

func _find_real(definition: BuildingDefinition) -> Node3D:
	for child: Node in world.get_children():
		if child is Node3D and child != _preview() and child.scene_file_path == definition.building_scene.resource_path and not child.is_queued_for_deletion():
			return child as Node3D
	return null

func _run() -> void:
	# A: actual persisted setting, no hardcoded PackedScene substitution.
	var configured := str(ProjectSettings.get_setting("application/run/main_scene"))
	assert(configured == PRODUCTION_PATH, "C1 requires the actual production project entry: " + configured)
	configured_scene = load(configured) as PackedScene
	assert(is_instance_valid(configured_scene) and configured_scene.resource_path == configured)
	await _setup(true)
	assert(world.name == &"Main" and world.get_parent() == get_tree().root and get_tree().current_scene == world)
	assert(get_parent() == get_tree().root and not world.is_ancestor_of(self))
	assert(_enemy().can_process() and _enemy().get_node("MeleeComponent").can_process())
	assert(_service().destroy_on_zero_hp and is_instance_valid(world.get_node("PrototypeZombieTarget")))
	assert(is_instance_valid(world.get_node("Ground")) and is_instance_valid(world.get_node("CameraRig/Camera3D")))
	assert(world.get_node("CameraRig/Camera3D").is_current())
	assert(_snapshot().ready and authority._i2c_c_context())
	# Only the automated runner isolates unrelated autonomous attacks;
	# combat subtrials restore the real enemy. Normal F5 never does this.
	_enemy().process_mode = Node.PROCESS_MODE_DISABLED
	_pass("A", "Actual configured production scene, direct startup and live authored enemy")

	# B: preserve legacy compositions, prove hosted/disabled/competing denial.
	for packed: PackedScene in [MAIN, preload("res://scenes/core/playable_main_construction_foundation_c5b_i1.tscn"), preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2.tscn"), preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2b.tscn"), LEGACY_B]:
		var inherited := packed.instantiate()
		var old_owner := inherited.get_node_or_null("OrdinaryConstructionAuthority")
		assert(not is_instance_valid(old_owner) or not (old_owner is MainOrdinaryConstructionAuthorityC5BI2B) or not bool(old_owner.get("enable_main_gameplay_construction")))
		if packed == MAIN:
			assert(inherited.get_node_or_null("InteractiveConstructionDriver") == null and inherited.get_node_or_null("MainHub") == null)
		inherited.free()
	var tree := get_tree()
	tree.current_scene = null
	world.queue_free()
	await _frames(5)
	var hosted := configured_scene.instantiate() as Node3D
	hosted.get_node("PrototypeMovingZombie").process_mode = Node.PROCESS_MODE_DISABLED
	add_child(hosted)
	await _frames(8)
	assert(not (hosted.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B)._latched)
	hosted.queue_free()
	await _frames(5)
	var off := configured_scene.instantiate() as Node3D
	var off_owner := off.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	off_owner.enable_main_gameplay_construction = false
	off.get_node("PrototypeMovingZombie").process_mode = Node.PROCESS_MODE_DISABLED
	tree.root.add_child(off)
	tree.current_scene = off
	await _frames(8)
	assert(not off_owner._latched)
	off_owner.enable_main_gameplay_construction = true
	await _frames(5)
	assert(not off_owner._latched and not off_owner._i2c_c_context())
	tree.current_scene = null
	off.queue_free()
	await _frames(5)
	await _setup()
	assert(authority._i2c_b_driver() == driver and not authority.is_physics_processing() and driver.is_physics_processing())
	assert(not bool(driver.call("request_intent", self, null, &"authorize")))
	var duplicate := Node.new()
	duplicate.set_script(driver.get_script())
	duplicate.name = "ForeignInteractiveDriver"
	world.add_child(duplicate)
	assert(await _wait(func() -> bool: return authority._quarantined, "duplicate driver", 120, true))
	assert(not authority._i2c_c_context() and stock.get_total_amount() == 15)
	_pass("B", "Legacy isolation, hosted/late opt-in denial and competing driver rejection")

	# C: actual finite authored services, roles and immutable startup stock.
	await _setup()
	assert(stock.max_capacity == 40 and stock.get_mutation_revision() == 1)
	assert(authority._c2_hub().rated_generation == 12 and authority._c2_hub().get_power_node().coverage_radius == 4.5)
	assert(authority._c_worker() == world.get_node("LogisticsDrone") and authority._c2_worker() == world.get_node("ConstructionDrone"))
	assert(authority._c_worker() != authority._c2_worker() and not authority._c_worker().is_physics_processing() and not authority._c2_worker().is_physics_processing())
	assert(authority._c_stage().physical_amount() == 0 and authority._a_allocator()._requests.is_empty() and authority._b_helper().valid_ledger())
	assert(is_instance_valid(world.get_node("MainHub/ReservationPickupDock")))
	assert(PRESS.construction_seconds == 18.0 and _snapshot().demand == 7 and _snapshot().bill == 5 and _snapshot().generator)
	assert(not authority.configure_foundation() and stock.get_total_amount() == 15)
	assert(_ledger(15, 0, 0, 0))
	_pass("C", "Real finite network, two roles, actual authored bill and one-time Hub seed")

	# D: genuine preview input, rotation, collision, unsupported and exit.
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
	assert(not authority.preview_planned_admission(PRESS, Transform3D(Basis.IDENTITY, Vector3(100, 0, 100)), adapter))
	assert(adapter._direct_build_site_at(PRESS, Transform3D(Basis.IDENTITY, PLACE)) == null)
	adapter._select_building(adapter.buildable_definitions.find(STORAGE))
	await _aim(Vector3(-1, 0, 3))
	assert(not adapter.placement_is_valid)
	_click()
	assert(authority._original_site() == null)
	_key(KEY_8)
	_key(KEY_P)
	await _aim(PLACE)
	assert(not adapter.placement_is_valid)
	_click()
	assert(adapter.i2_last_result == &"press_requires_blueprint_mode_P")
	_action(&"secondary_action")
	await _frames(5)
	assert(not adapter.placement_mode_active and not is_instance_valid(_preview()) and _ledger(15, 0, 0, 0))
	_pass("D", "Actual hotbar, rotation, collision, ground/alternate denial and preview cleanup")

	# E: covered plain E ray selection, Ctrl+E, competing and uncovered guards.
	await _setup()
	_open_press()
	var site: ConstructionSite = await _plan_at(OUTSIDE)
	_key(KEY_E, true)
	assert(adapter.i2_last_result == &"authorization_requested")
	assert(await _wait(func() -> bool: return authority.b_last_result == &"admission_denied", "uncovered authorization"))
	assert(not authority._b_helper().has_claim() and stock.get_total_amount() == 15)
	_key(KEY_X)
	assert(adapter.i2_last_result == &"cancel_requested")
	assert(await _wait(_ready_idle, "uncovered cancellation"))
	site = await _plan_at(PLACE)
	var first_job := site.job
	var first_generation := authority._guard_token
	var first_id := site.get_instance_id()
	_click()
	assert(authority._original_site() == site and authority._plan_id == first_id)
	await _point_at(site.global_position)
	assert(adapter._blueprint_site_under_mouse() == site)
	_key(KEY_E)
	assert(adapter.i2_last_result == &"authorization_requested")
	_key(KEY_E, true)
	assert(adapter.i2_last_result == &"authorization_denied")
	assert(await _wait(func() -> bool: return authority._authorized_unclaimed, "covered claim"))
	assert(authority._original_site() == site and site.job == first_job and authority._guard_token == first_generation and authority._b_helper().has_claim() and stock.get_total_amount() == 15)
	_pass("E", "Actual E and Ctrl+E routes, one guarded site, duplicate and uncovered denial")

	# F: real pickup, physical staging, home and escrow in scheduler order.
	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "pickup"))
	assert(stock.get_total_amount() == 10 and authority._c_worker().cargo_amount() == 5 and _snapshot().accounted == 15)
	assert(_snapshot().elapsed == 0.0)
	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"parked", "delivery and home"))
	assert(authority._c_stage().physical_amount() == 5 and authority._c_worker().cargo_amount() == 0 and _snapshot().accounted == 15)
	assert(await _wait(func() -> bool: return authority._a_token != null, "sealed escrow"))
	assert(_snapshot().sealed == 5 and _snapshot().stage == 0 and _snapshot().elapsed == 0.0 and _snapshot().accounted == 15)
	_pass("F", "Physical source debit, cargo, staged custody, return and escrow")

	# G: real finite driver work, terminal tick, production and retirement.
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "finite work"))
	assert(authority._a_allocator().get_allocated_units(site) == 7 and site.job.state == ConstructionJob.State.CONSTRUCTING)
	assert(await _wait(func() -> bool: return site.job._lifecycle.elapsed_seconds >= 0.5, "bounded work"))
	# Observe every physics-frame boundary, before the next driver tick.
	# Waiting for process_frame as well can skip a short-lived phase when
	# the engine catches up several physics frames in one rendered frame.
	var saw_preterminal := false
	for frame_index in range(7200):
		if authority._quarantined or not is_instance_valid(site) or authority._original_site() != site:
			break
		if authority._i2b2_b_controller().phase == &"completion_pending":
			assert(site.job == first_job and authority._guard_token == first_generation)
			assert(first_job.state == ConstructionJob.State.CONSTRUCTING and not first_job.is_complete())
			assert(first_job._lifecycle.elapsed_seconds == 17.9 and first_job.get_progress() < 1.0)
			assert(_snapshot().committed == 0 and _snapshot().sealed == 5 and _snapshot().accounted == 15)
			assert(authority._a_allocator().get_allocated_units(site) == 7)
			saw_preterminal = true
			print("G preterminal observation: 17.9/18.0 seconds, sealed 5, committed 0, grant 7 PASS")
			break
		await get_tree().physics_frame
	assert(saw_preterminal, "G preterminal boundary not observed: " + str(_snapshot()))
	assert(await _wait(_ready_idle, "commit and retire"))
	assert(first_job.is_complete() and first_job._lifecycle.elapsed_seconds == 18.0 and first_job.get_progress() == 1.0, "G original job terminal completion not proved")
	assert(_registered() and _ledger(10, 5, 1, 0))
	assert(not is_instance_id_valid(first_id) and _snapshot().grant == 0)
	assert(authority._c_worker().global_position.is_equal_approx(Vector3(-5.15, 2, 3.5)))
	assert(authority._c2_worker().global_position.is_equal_approx(Vector3(-3.85, 2, 3.5)))
	var first := _press_at(PLACE)
	assert(is_instance_valid(first) and first.is_in_group("player_built"))
	var input := first.get_node("InputInventory") as InventoryComponent
	var output := first.get_node("OutputInventory") as InventoryComponent
	assert(input.add_item(INGOT, 2) == 2)
	assert(await _wait(func() -> bool: return output.get_amount(AMMO) >= 4, "actual Press production"))
	assert(_ledger(10, 5, 1, 0))
	_pass("G", "Actual 18s work, five committed, operating Press, site exit and both-home retirement")

	# H: distinct early and active cancellation trials in one fresh world.
	await _setup()
	for phase: StringName in [&"planned", &"reserved", &"unpicked", &"loaded", &"staged", &"sealed", &"active"]:
		await _cancel_at_phase(PLACE, phase)
	var button := world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator") as Button
	site = await _authorize_at(PLACE)
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "working for paused cancellation"))
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"i2c_parked", "park before cancellation"))
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(func() -> bool: return authority._i2c_cancel_phase != &"idle", "paused cancel intent"))
	button.pressed.emit()
	assert(await _wait(_ready_idle, "paused cancellation settled"))
	assert(_ledger(15, 0, 0, 0))
	_pass("H", "Planned, reserved, unpicked, loaded, staged, sealed, active and paused return")

	# I: real generator off/on, frozen same-job clock, fresh allocation.
	site = await _authorize_at(PLACE)
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "outage work"))
	assert(await _wait(func() -> bool: return site.job._lifecycle.elapsed_seconds >= 0.5, "pre-outage work"))
	var job := site.job
	var generation := authority._guard_token
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"i2c_parked", "outage park"))
	var elapsed := job._lifecycle.elapsed_seconds
	assert(job.state == ConstructionJob.State.PAUSED and authority._a_allocator().get_allocated_units(site) == 0 and not _snapshot().generator)
	await _frames(30)
	assert(job._lifecycle.elapsed_seconds == elapsed and _snapshot().accounted == 15)
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "same-job resume"))
	assert(site.job == job and authority._guard_token == generation and job._lifecycle.elapsed_seconds == elapsed and authority._a_allocator().get_allocated_units(site) == 7)
	assert(await _wait(_ready_idle, "resumed completion"))
	assert(_ledger(10, 5, 1, 0))
	_pass("I", "Real power loss, frozen clock, physical park, restoration and same-job completion")

	# J: real combat loss, loaded player demolition and actual successor.
	first = _press_at(PLACE)
	var lost_id := first.get_instance_id()
	await _attack(first)
	assert(authority._i2c_c_losses.has(lost_id) and _service().successful_destructions == 1 and _ledger(10, 5, 0, 1))
	var second: Node3D = await _complete(SECOND)
	var second_id := second.get_instance_id()
	output = second.get_node("OutputInventory") as InventoryComponent
	assert(output.add_item(AMMO, 3) == 3)
	await _demolish(second)
	var loss: Dictionary = authority._i2c_c_losses[second_id]
	var cache := loss.cache.get_ref() as WorldSalvageCache
	assert(loss.cause == &"demolition" and loss.cargo.get(AMMO, 0) == 3 and is_instance_valid(cache) and cache.inventory.get_amount(AMMO) == 3)
	assert(loss.is_read_only() and loss.cargo.is_read_only() and loss.credited == loss.cargo)
	assert(not authority._i2c_c_finish_loss(_service(), loss.ticket, null, cache))
	assert(_ledger(5, 10, 0, 2))
	var third: Node3D = await _complete(THIRD)
	assert(is_instance_valid(third) and _ledger(0, 15, 1, 2))
	_pass("J", "Genuine combat and demolition, exact salvage, immutable loss and no construction refund")

	# K: normal non-Press player route, actual belt and real material flow,
	# inherited camera/selection/HUD. Test-only physical port alignment uses
	# the same geometry and connection API as the accepted factory suite.
	await _setup()
	first = await _complete(PLACE)
	_action(&"secondary_action")
	await _frames(5)
	assert(not adapter.placement_mode_active)
	_action(&"toggle_placement_mode")
	if adapter.blueprint_mode_active:
		_key(KEY_P)
	adapter._select_building(adapter.buildable_definitions.find(STORAGE))
	await _aim(Vector3(-1, 0, 3))
	assert(adapter.placement_is_valid)
	_click()
	await _frames(6)
	var storage := _find_real(STORAGE)
	assert(is_instance_valid(storage) and storage.is_in_group("player_built"))
	adapter._select_building(adapter.buildable_definitions.find(BELT))
	await _point_at(Vector3(2, 0, -2))
	assert(adapter.placement_is_valid, "legacy conveyor preview denied")
	_click()
	await _frames(6)
	var belt := _find_real(BELT) as ConveyorSegment
	assert(is_instance_valid(belt) and belt.is_in_group("player_built"))
	_action(&"secondary_action")
	await _frames(5)
	assert(not adapter.placement_mode_active)
	var port := first.get_node("OutputPort") as ItemPortComponent
	var snap: Dictionary = ConveyorBuildingSnap.get_preview_transform(port, belt)
	assert(snap.has("transform"))
	belt.global_transform = snap["transform"]
	assert(belt.try_connect_building_port(port))
	input = first.get_node("InputInventory") as InventoryComponent
	output = first.get_node("OutputInventory") as InventoryComponent
	var cargo := belt.get_node("CargoInventory") as InventoryComponent
	assert(input.add_item(INGOT, 2) == 2)
	assert(await _wait(func() -> bool: return cargo.get_amount(AMMO) == 1 and output.get_amount(AMMO) == 3, "real production to connected belt"))
	var rig := world.get_node("CameraRig") as Node3D
	var camera := world.get_node("CameraRig/Camera3D") as Camera3D
	var old_distance := camera.position.length()
	var zoom := InputEventAction.new()
	zoom.action = &"camera_zoom_in"
	zoom.pressed = true
	rig.call("_unhandled_input", zoom)
	assert(camera.position.length() < old_distance and camera.is_current())
	await _point_at(storage.global_position + Vector3(0, 0.5, 0))
	_click()
	assert(adapter.selected_object == storage)
	assert(is_instance_valid(world.get_node("BuildHUD")) and is_instance_valid(world.get_node("ProductionDebugHUD")))
	var label := world.get_node("ConstructionStatus/Panel/Margin/Rows/Status") as Label
	assert(label.text.contains("PRESS CONSTRUCTION") and label.text.contains("Destroyed Presses:"))
	assert(_ledger(10, 5, 1, 0))
	_pass("K", "Legacy Storage and belt placement, real output transport, camera, selection and HUD")

	# L: same-world repeated missions, exact stale and foreign denials,
	# finite budget exhaustion and final independent counterfeit fault.
	await _setup()
	site = await _authorize_at(PLACE)
	first_job = site.job
	first_generation = authority._guard_token
	first_id = site.get_instance_id()
	assert(await _wait(_ready_idle, "first completion"))
	assert(_ledger(10, 5, 1, 0))
	site = await _authorize_at(SECOND)
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "second active"))
	assert(site.job != first_job and authority._guard_token != first_generation)
	first_job.state_changed.emit(ConstructionJob.State.CONSTRUCTING)
	first_job.job_cancelled.emit()
	authority._on_site_exited(first_id)
	assert(not bool(driver.call("request_intent", self, site, &"authorize")))
	assert(not authority.i2c_b_dispatch(driver, RefCounted.new(), &"logistics", site, first_generation, &"launch", 0.0))
	assert(not authority._quarantined and site.job.state == ConstructionJob.State.CONSTRUCTING)
	assert(await _wait(_ready_idle, "second completion"))
	assert(_ledger(5, 10, 2, 0))
	third = await _complete(THIRD)
	assert(is_instance_valid(third) and _ledger(0, 15, 3, 0))
	site = await _authorize_at(FOURTH)
	assert(await _wait(func() -> bool: return authority.b_last_result == &"insufficient_stock", "fourth denial"))
	assert(site.job.state == ConstructionJob.State.PLANNED and not authority._b_helper().has_claim())
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(_ready_idle, "depleted plan cancellation"))
	assert(_ledger(0, 15, 3, 0) and _snapshot().grant == 0)
	assert(authority._c_worker().global_position.is_equal_approx(Vector3(-5.15, 2, 3.5)))
	assert(authority._c2_worker().global_position.is_equal_approx(Vector3(-3.85, 2, 3.5)))
	await _setup()
	_open_press()
	var fake := PRESS.building_scene.instantiate() as Node3D
	fake.add_to_group("construction_preview")
	fake.process_mode = Node.PROCESS_MODE_DISABLED
	world.add_child(fake)
	assert(not bool(adapter.call("_i2c_b_is_press_preview", fake)))
	assert(await _wait(func() -> bool: return authority._quarantined, "counterfeit preview", 120, true))
	assert(stock.get_total_amount() == 15 and authority._i2c_c_losses.is_empty())
	_pass("L", "Three same-world commits, stale/foreign denial, exhaustion and counterfeit quarantine")
	assert(passed == 12)
	print("I2C-C1 MAIN INTEGRATION: 12/12 sections passed")
