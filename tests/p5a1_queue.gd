extends "res://tests/p5a_checks.gd"

const SUCCESSOR := "res://scenes/core/main_gameplay_p5a1.tscn"
const FAR := Vector3(3.5, 0, 3.5)
const FURNACE := Vector3(-1.5, 0, 1.5)
var plans: Node
var started := {}

func _fresh() -> bool:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = load(SUCCESSOR).instantiate()
	get_tree().root.add_child(world)
	get_tree().current_scene = world
	authority = world.get_node("OrdinaryConstructionAuthority")
	adapter = world.get_node("WorldInteraction")
	driver = world.get_node("InteractiveConstructionDriver")
	stock = world.get_node("MainHub/InventoryComponent")
	ledger = world.get_node("ReservationVerification")
	actor = world.get_node("Commander")
	craft = world.get_node("HubCraft")
	generator = world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator")
	await _frames(8)
	assert(_idle() and authority.u1b_context() and ledger.valid_ledger(), str(_snap()))
	assert(stock.get_amount(INGOT) == 15 and stock.get_total_amount() == 15 and stock.get_mutation_revision() == 1)
	assert(stock.has_method("begin_batch") and actor.carried == 0 and craft.batch == null)
	plans = world.get_node("ConstructionPlans")
	grid = world.get_node("Industry")
	assert(grid.budget.free == 12 and grid.budget.grants.is_empty())
	return true

func _physics_process(_delta: float) -> void:
	if not is_instance_valid(grid) or world.is_queued_for_deletion() or grid.budget.is_empty():
		return
	var b: Dictionary = grid.budget
	assert(b.build in [0, 7] and b.craft in [0, 1] and b.supply in [0, 12])
	assert(b.build + b.craft + b.grants.size() * 2 + b.free == b.supply and b.free >= 0)
	assert(not authority._quarantined and ledger.valid_ledger())
	for item in [ORE, INGOT]:
		assert(stock.get_reserved_amount(item) <= stock.get_amount(item))
	var count := 0
	for child in world.get_children():
		if child is ConstructionSite and not child.is_queued_for_deletion():
			count += 1
			started[child.get_instance_id()] = child.job
	assert(count <= 1)

func _target(point: Vector3) -> void:
	var camera := world.get_node("CameraRig/Camera3D") as Camera3D
	var viewport := world.get_viewport()
	var motion := InputEventMouseMotion.new()
	motion.position = camera.unproject_position(point)
	assert(viewport.get_visible_rect().has_point(motion.position), str(point))
	viewport.warp_mouse(motion.position)
	viewport.push_input(motion, true)
	adapter._update_placement_preview()

func _put(point: Vector3) -> bool:
	var before: int = plans.pending.size()
	for attempt in 30:
		await get_tree().physics_frame
		_target(point)
		if adapter.placement_ghost.global_position.is_equal_approx(point) and adapter.placement_is_valid:
			_click()
			return plans.pending.size() == before + 1
	push_error(str([point, adapter.placement_ghost.global_position, plans.preview_hint, adapter.i2_last_result]))
	return false

func _line() -> bool:
	assert(await _fresh())
	assert(plans.radius() == 12.0 and world.get_node("MainHub").get_power_node().coverage_radius == 12.0)
	assert(await _walk(BEND) and await _walk(FACE))
	_press(KEY_F)
	assert(await _wait(func() -> bool: return actor.carried == 4, "manual harvest", 800))
	_press(KEY_F, false)
	assert(await _walk(BEND) and await _walk(HOME))
	_transfer()
	assert(stock.get_amount(ORE) == 4)
	await _open(KEY_1, true, 3)
	assert(await _put(MINE))
	await _open(KEY_4, true)
	assert(await _put(FURNACE))
	await _open(KEY_5, true, 3)
	for i in 3:
		assert(await _put(LINK + Vector3.RIGHT * i))
	_target(LINK)
	assert(not adapter.placement_is_valid)
	_click()
	assert(plans.pending.size() == 5 and _idle() and stock.get_total_amount() == 19)
	_pass("Q01", "two machines and three adjacent plans before funding, duplicate denied")
	_target(MINE)
	_key(KEY_E)
	_key(KEY_E)
	assert(await _wait(func() -> bool: return ledger.mixed != null and ledger.mixed.phase == &"cargo", "first ore loaded", 600))
	assert(plans.pending.size() == 4 and not plans.pending[0].authorized)
	await _open(KEY_8, true)
	assert(await _put(FAR))
	_key(KEY_E, true)
	_key(KEY_E, true)
	assert(plans.authorize_all() == 0 and started.size() == 1)
	_pass("Q02", "individual and bulk authorization during physical delivery")
	assert(await _wait(func() -> bool: return grid.budget.build == 7, "building", 1200))
	generator.pressed.emit()
	await _frames(5)
	var frozen: float = _snap().elapsed
	await _open(KEY_3, true)
	var spare := Vector3(3, 0, -3)
	assert(await _put(spare))
	_target(spare)
	_key(KEY_X)
	assert(plans.pending.size() == 5 and grid.budget.supply == 0 and _snap().elapsed == frozen)
	generator.pressed.emit()
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return grid.budget.build == 7, "restoration", 180))
	_pass("Q03", "pause, placement and cancellation, powered resume")
	assert(await _wait(func() -> bool: return _idle() and plans.pending.is_empty(), "whole factory", 12000))
	assert(started.size() == 6 and stock.get_total_amount() == 0 and authority.i2c_history_snapshot().valid)
	for job in started.values():
		assert(job.is_complete())
	assert(is_instance_valid(_at(EX, MINE)) and is_instance_valid(_at(PRESS, FAR)))
	for i in 3:
		assert(is_instance_valid(_at(BELT, LINK + Vector3.RIGHT * i)))
	var producer := _at(SM, FURNACE).get_node("ProducerComponent") as ProducerComponent
	assert(await _wait(func() -> bool: return producer.output_inventory.get_amount(INGOT) > 0, "line smelts", 900))
	assert(await _walk(Vector3(-6.6, 0, 6)) and await _walk(Vector3(-1, 0, 6)) and await _walk(Vector3(3.5, 0, 6)))
	_pass("Q04", "six paid completions, working line, empty Hub and far access")
	return passes == 4

func _normal_radius() -> bool:
	assert(await _fresh())
	assert(plans.radius() == 4.5 and world.get_node("MainHub").get_power_node().coverage_radius == 4.5)
	assert(world.get_node("PrototypeMovingZombie").process_mode != Node.PROCESS_MODE_DISABLED)
	await _open(KEY_8, true)
	_target(FAR)
	assert(not adapter.placement_is_valid and plans.preview_hint == "Outside power coverage")
	assert(await _put(Vector3(-1.5, 0, 4.5)))
	_pass("N01", "hostile successor keeps radius 4.5 with near and far checks")
	return passes == 1

func _returns() -> bool:
	assert(await _fresh())
	await _open(KEY_1, true, 3)
	assert(await _put(MINE))
	_key(KEY_E, true)
	await _frames(8)
	assert(_idle() and plans.pending[0].label.text.contains("Materials"))
	assert(not ledger.has_claim() and stock.get_total_amount() == 15)
	await _open(KEY_3, false)
	var remote := Vector3(3, 0, -3)
	assert(await _put(remote))
	assert(await _wait(func() -> bool: return _snap().cargo == 3 and authority._c_worker().global_position.x > -1.0, "direct storage loaded", 600))
	assert(plans.pending.size() == 1 and stock.get_amount(INGOT) == 12)
	_pass("D01", "unfunded Extractor waits while affordable Direct storage launches")
	_target(remote)
	_key(KEY_X)
	assert(await _wait(func() -> bool: return authority._i2c_cancel_phase == &"loaded", "loaded return", 180))
	await _open(KEY_8, true)
	assert(await _put(FAR))
	assert(authority._i2c_cancel_phase != &"idle")
	_target(FAR)
	_key(KEY_E)
	_key(KEY_X)
	assert(plans.pending.size() == 1 and await _wait(_idle, "delivery return"))
	assert(_at(STORAGE, remote) == null and stock.get_amount(INGOT) == 15 and not ledger.has_claim())
	assert(stock._drone_return_claims.is_empty() and stock._drone_stock_claims.is_empty())
	_pass("D02", "placement and queue cancellation during return, exact cargo recovery")
	generator.pressed.emit()
	_action(&"toggle_placement_mode")
	_supply(2)
	await _frames(10)
	assert(plans.pending[0].label.text.contains("Power off") and grid.budget.supply == 0 and not ledger.has_claim())
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return ledger.mixed != null and ledger.mixed.phase == &"claimed", "auto funding", 300))
	assert(stock.get_reserved_amount(ORE) == 2 and stock.get_reserved_amount(INGOT) == 3)
	assert(await _wait(func() -> bool: return _snap().elapsed > 0.5 and grid.budget.build == 7, "active construction", 1500))
	_pass("D03", "late deposit and power restore start oldest plan exactly once")
	await _open(KEY_8, true)
	_target(MINE)
	_key(KEY_X)
	assert(await _wait(_idle, "powered cancellation and rearm"))
	assert(_at(EX, MINE) == null and stock.get_amount(ORE) == 2 and stock.get_amount(INGOT) == 15)
	assert(started.size() == 2 and plans.pending.is_empty() and ledger.valid_ledger() and ledger.mixed == null)
	assert(stock._drone_return_claims.is_empty() and stock._drone_stock_claims.is_empty())
	assert(authority._c_worker().cargo_amount() == 0 and authority.i2c_history_snapshot().valid)
	_pass("D04", "powered cancellation, both materials returned and drones reusable")
	assert(await _put(FAR))
	_key(KEY_E, true)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return plans.pending.is_empty() and _idle(), "reused mission"))
	var press := _at(PRESS, FAR).get_node("ProducerComponent") as ProducerComponent
	assert(grid._covered(press) and grid.budget.free == 12 and started.size() == 3)
	assert(stock.get_amount(INGOT) == 10 and stock.get_amount(ORE) == 2)
	_pass("D05", "far Press covered after reuse, no idle demand")
	return passes == 5

func _run() -> void:
	get_tree().create_timer(500).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == SUCCESSOR)
	var ok := false
	match scene_file_path.get_file().get_basename():
		"p5a1_normal": ok = await _normal_radius()
		"p5a1_line": ok = await _line()
		"p5a1_returns": ok = await _returns()
	if ok:
		world.queue_free()
		await _frames(5)
		print("P5A.1 VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
