extends "res://tests/p3_accounting.gd"

const P4 := "res://scenes/core/main_gameplay_p4.tscn"
const MINE := Vector3(-6.5, 0, 1)
const MILL := Vector3(-3.5, 0, 1.5)
const LINK := Vector3(-5, 0, 1)


func _fresh() -> bool:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = load(P4).instantiate()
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
	world.get_node("PrototypeMovingZombie").process_mode = Node.PROCESS_MODE_DISABLED
	return true


var observed_definition: BuildingDefinition
var observed_position: Vector3

func _live_order(definition: BuildingDefinition, point: Vector3, plan: bool, turns := 0) -> ConstructionSite:
	await _open({EX: KEY_1, SM: KEY_4, BELT: KEY_5}[definition], plan, turns)
	# Deliver the actual screen coordinate to the viewport and sample
	# preview and click together, before unrelated desktop pointer motion.
	var camera := world.get_node("CameraRig/Camera3D") as Camera3D
	var viewport := world.get_viewport()
	for attempt in 30:
		await get_tree().physics_frame
		var motion := InputEventMouseMotion.new()
		motion.position = camera.unproject_position(point)
		assert(viewport.get_visible_rect().has_point(motion.position))
		viewport.warp_mouse(motion.position)
		viewport.push_input(motion, true)
		adapter._update_placement_preview()
		if adapter.placement_ghost.global_position.is_equal_approx(point) and adapter.placement_is_valid:
			break
	var pose := adapter.placement_ghost.global_transform
	assert(adapter.placement_is_valid and pose.origin.is_equal_approx(point), str([point, pose, adapter.i2_last_result, authority._plan_geometry(pose, null, definition), adapter._is_placement_clear()]))
	assert(not adapter._u1a_legacy_instant_definition(definition))
	observed_definition = definition
	observed_position = point
	_click()
	var site := authority._original_site()
	assert(is_instance_valid(site) and site.target_definition == definition and site.global_transform.is_equal_approx(pose), str(adapter.i2_last_result))
	assert(_at(definition, point) == null)
	if plan:
		await _frames(8)
		assert(site.job.state == ConstructionJob.State.PLANNED and ledger.mixed == null and not ledger.has_claim())
		_authorize(site)
	assert(not adapter._authorize_blueprint_site(site))
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return driver._intent.is_empty(), "authorization", 60))
	return site

func _order(definition: BuildingDefinition, point: Vector3) -> ConstructionSite:
	# Exercise cancellations on the reachable deposit, at the real P1 pose.
	if definition == EX:
		return await _live_order(EX, MINE, true, 3)
	return await _live_order(definition, point, true)

func _machine(definition: BuildingDefinition, point: Vector3, plan: bool, turns := 0) -> Node3D:
	var site := await _live_order(definition, point, plan, turns)
	var pose := site.global_transform
	var job := site.job
	assert(_snap().covered_corners == 4 and _snap().demand == 7)
	assert(await _finish_order(site, 3 if definition == EX else 4))
	var result := _at(definition, point)
	assert(is_instance_valid(result) and result.global_transform.is_equal_approx(pose))
	assert(job._lifecycle.elapsed_seconds == (12.0 if definition == EX else 16.0))
	assert(not authority._i2c_c_committed_identity(result).is_empty())
	assert(not site_is_active() and not authority._quarantined)
	return result

func site_is_active() -> bool:
	return authority._original_site() != null

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if is_instance_valid(authority) and ledger.mixed != null and not ledger.mixed._job.is_complete():
		assert(_at(observed_definition, observed_position) == null)

func _normal() -> bool:
	assert(await _fresh())
	assert(authority.mission_spec(TU).is_empty() and not authority.p3_fixture())
	assert(await _walk(BEND) and await _walk(FACE))
	_press(KEY_F)
	assert(await _wait(func() -> bool: return actor.carried == 4, "manual harvest", 800))
	_press(KEY_F, false)
	assert(await _walk(BEND) and await _walk(HOME))
	_transfer()
	assert(stock.get_amount(ORE) == 4 and stock.get_amount(INGOT) == 15)
	var mine := await _machine(EX, MINE, false, 3)
	assert(stock.get_amount(ORE) == 2 and stock.get_amount(INGOT) == 12)
	assert(await _wait(func() -> bool: return mine.get_node("InventoryComponent").get_amount(ORE) > 0, "actual extraction", 240))
	_pass("L01", "direct rotated Extractor, physical funding and successful extraction")
	var mill := await _machine(SM, MILL, true)
	assert(stock.get_amount(ORE) == 0 and stock.get_amount(INGOT) == 8)
	_pass("L02", "dormant Smelter blueprint, explicit authorization and pause resume")
	assert(is_instance_valid(await _live_order(BELT, LINK, false, 3)))
	assert(await _wait(_idle, "paid link"))
	var belt := _at(BELT, LINK) as ConveyorSegment
	assert(is_instance_valid(belt) and belt.input_building_port == mine.get_node("OutputPort") and belt.output_building_port == mill.get_node("InputPort"))
	assert(stock.get_amount(INGOT) == 7 and stock.get_total_amount() == 7)
	assert(await _walk(BEND) and await _walk(FACE) and await _walk(BEND) and await _walk(HOME))
	_pass("L03", "paid one belt connection, stock 0 and 7, recovery route open")
	return true

func _alternate() -> bool:
	assert(await _fresh())
	_supply(4)
	var cancelled := await _live_order(SM, MILL, false)
	assert(await _wait(func() -> bool: return _snap().elapsed > 0, "Smelter construction"))
	assert(adapter._cancel_blueprint_site(cancelled) and await _wait(_idle, "Smelter return"))
	assert(stock.get_amount(ORE) == 4 and stock.get_amount(INGOT) == 15 and _at(SM, MILL) == null)
	var mill := await _machine(SM, MILL, false)
	var mine := await _machine(EX, MINE, true, 3)
	_pass("J01", "reverse order direct Smelter and planned Extractor")
	var inventory := mine.get_node("InventoryComponent") as InventoryComponent
	assert(await _wait(func() -> bool: return inventory.get_amount(ORE) >= 2, "mine stock", 300))
	var amount := inventory.get_amount(ORE)
	var id := mine.get_instance_id()
	mine.get_node("BuildingHealthComponent").take_damage(100000)
	await _frames(6)
	assert(authority._i2c_c_losses[id].credited[ORE] == amount and authority.i2c_history_snapshot().valid)
	assert(stock.get_total_amount() == 8 and is_instance_valid(mill))
	_pass("J02", "combat salvages real output without construction refund")
	return true

func _zero() -> bool:
	assert(await _recovery())
	assert(await _reject(SM, Vector3(-6.5, 0, 1.5)))
	var mine := await _machine(EX, MINE, true, 3)
	assert(stock.get_total_amount() == 0 and ledger.crafted == 3 and actor.carried == 0)
	assert(await _wait(func() -> bool: return mine.get_node("InventoryComponent").get_amount(ORE) > 0, "recovered extraction", 240))
	_pass("W01", "exact recovered bill starts live extraction after ingot denial")
	return passes == 4

func _run() -> void:
	get_tree().create_timer(510).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == P4)
	var ok := false
	if scene_file_path.ends_with("live.tscn"):
		ok = await _normal()
	elif scene_file_path.ends_with("alternate.tscn"):
		ok = await _alternate()
	elif scene_file_path.ends_with("zero.tscn"):
		ok = await _zero()
	else:
		ok = await _cancel_matrix()
	if ok:
		world.queue_free()
		await _frames(4)
		print("P4 VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
