extends "res://tests/main_universal_timed_construction_u1a_test.gd"

const ORE := preload("res://data/items/test_ore.tres")
const HOME := Vector3(-6.6, 0, 3.5)
const FACE := Vector3(-8.4, 0, -2)
const BEND := Vector3(-8.4, 0, 3.5)
var actor: CharacterBody3D
var ledger: MainConstructionReservationsC5BI2B

func _start() -> void:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = preload("res://scenes/core/main_gameplay_p2a.tscn").instantiate()
	get_tree().root.add_child(world)
	get_tree().current_scene = world
	authority = world.get_node("OrdinaryConstructionAuthority")
	adapter = world.get_node("WorldInteraction")
	driver = world.get_node("InteractiveConstructionDriver")
	stock = world.get_node("MainHub/InventoryComponent")
	actor = world.get_node("Commander")
	ledger = world.get_node("ReservationVerification")
	await _frames(8)
	assert(authority.u1b_context() and _idle() and ledger.valid_ledger(), str(_snap()))
	assert(stock.get_amount(INGOT) == 15 and stock.get_total_amount() == 15 and stock.max_capacity == 40)
	assert(stock.get_mutation_revision() == 1 and actor.carried == 0 and actor.position == HOME)
	world.get_node("PrototypeMovingZombie").process_mode = Node.PROCESS_MODE_DISABLED

func _press(code: Key, down := true) -> void:
	var e := InputEventKey.new()
	e.physical_keycode = code
	e.pressed = down
	if down:
		actor._unhandled_input(e)
	else:
		actor._input(e)

func _transfer() -> void:
	_press(KEY_G)
	_press(KEY_G)
	actor.unload()
	_press(KEY_G)
	actor.unload()
	_press(KEY_G, false)

func _walk(end: Vector3) -> bool:
	for step in 120:
		await get_tree().physics_frame
		var diff := end - actor.position
		if diff.length() < 0.001:
			return true
		actor.walk(diff, minf(diff.length() / 4.0, 1.0 / 60.0))
	return false

func _gather(count: int) -> void:
	actor.position = FACE
	_press(KEY_F)
	for k in count:
		actor.harvest(3.0)
	_press(KEY_F, false)
	actor.position = HOME

func _verify_supply() -> bool:
	await _start()
	var node: ResourceNodeRuntime = actor.source
	assert(node.definition.infinite_resource and node.extract(600) == 600 and node.remaining_amount == 500)
	var finite := preload("res://scenes/resource_nodes/TestOreDeposit.tscn").instantiate()
	add_child(finite)
	var original: ResourceNodeRuntime = finite.get_node("ResourceNodeRuntime")
	assert(not original.definition.infinite_resource and original.extract(600) == 500 and original.extract(1) == 0)
	finite.queue_free()
	_pass("A01", "finite baseline, infinite successor, starter ledger")
	world.get_node("CameraRig").position.x += 25
	_press(KEY_F)
	actor.harvest(3.0)
	_press(KEY_F, false)
	assert(actor.carried == 0)
	assert(await _walk(BEND) and await _walk(FACE))
	assert(actor.nearby(actor.deposit) and not actor.nearby(actor.hub))
	assert(actor.basis.z.is_equal_approx(Vector3.BACK))
	_pass("A02", "camera independent approach, facing and remote denial")
	_press(KEY_F)
	actor.harvest(2.9)
	_press(KEY_F)
	assert(actor.carried == 0)
	actor.harvest(0.1)
	assert(actor.carried == 1)
	actor.harvest(2.9)
	_press(KEY_F, false)
	_press(KEY_F)
	actor.harvest(0.1)
	assert(actor.carried == 1)
	actor.position = HOME
	actor.harvest(3.0)
	assert(actor.progress == 0 and actor.carried == 1)
	actor.position = FACE
	actor.harvest(2.9)
	var wall := StaticBody3D.new()
	wall.collision_layer = 6
	var shape := CollisionShape3D.new()
	shape.shape = BoxShape3D.new()
	shape.shape.size = Vector3(0.1, 1, 2)
	wall.add_child(shape)
	world.add_child(wall)
	wall.position = FACE + Vector3(0.6, 0.5, 0)
	await _frames()
	actor.harvest(0.2)
	assert(actor.progress == 0 and actor.carried == 1 and not actor.nearby(actor.deposit))
	_press(KEY_F, false)
	for k in 20:
		actor.walk(Vector3.RIGHT, 1.0 / 60)
	assert(actor.position.x < -8.1)
	wall.queue_free()
	await _frames()
	_pass("A03", "2.9 and 3 seconds, repeat, release, range, obstruction and collision")
	actor.position = FACE
	_press(KEY_F)
	for k in 3:
		actor.harvest(3.0)
	_press(KEY_F, false)
	_transfer()
	assert(actor.carried == 4 and stock.get_amount(ORE) == 0)
	assert(await _walk(BEND) and await _walk(HOME))
	assert(stock.get_amount(ORE) == 0)
	_transfer()
	assert(actor.carried == 0 and stock.get_amount(ORE) == 4 and stock.get_amount(INGOT) == 15)
	assert(stock.get_mutation_revision() == 2 and ledger.valid_ledger())
	_pass("A04", "explicit four ore transfer and one revision")
	_gather(10)
	assert(actor.carried == 8 and actor.progress == 0)
	_press(KEY_G)
	assert(ledger.receive_ore(actor, 1) == 0 and actor.carried == 8)
	actor.unload()
	_press(KEY_G, false)
	assert(actor.carried == 0 and stock.get_mutation_revision() == 3)
	_gather(8)
	_transfer()
	_gather(4)
	_transfer()
	_gather(8)
	assert(stock.get_total_amount() == 39)
	_transfer()
	_transfer()
	assert(stock.get_total_amount() == 40 and actor.carried == 7 and stock.get_mutation_revision() == 6)
	assert(ledger.valid_ledger())
	_pass("A05", "eight cap, stale revision, partial, duplicate and full")
	await _start()
	_gather(4)
	await _open(KEY_3, true)
	_transfer()
	assert(actor.carried == 4 and stock.get_total_amount() == 15)
	var blocked := Transform3D(Basis.IDENTITY, Vector3(-8, 0, 1))
	assert(not authority._plan_geometry(blocked, null, STORAGE))
	assert(adapter._create_blueprint_site(STORAGE, blocked) == null and authority._original_site() == null)
	assert(actor.route_clear(Vector3(-6.5, 0, 1), Vector2i(2, 1)))
	_pass("A06", "placement consumes input and rejects west lane blockage")
	var site := await _plan(FIRST)
	_authorize(site)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return _snap().sealed == 3 and _snap().elapsed > 0.2, "work"))
	_transfer()
	assert(actor.carried == 0 and ledger.valid_ledger() and _snap().accounted == 15)
	assert(await _wait(_idle, "completion"))
	assert(_ledger(12, 3, 1, 0) and stock.get_amount(ORE) == 4)
	_pass("A07", "concurrent work, retirement, conservation and rearm")
	await _start()
	for k in 3:
		_gather(8)
		_transfer()
	_gather(8)
	site = await _plan(FIRST)
	_authorize(site)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "pickup"))
	assert(stock.get_available_space() == 4 and ledger.ore_space() == 1)
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(func() -> bool: return stock.get_reserved_return_space() == 3, "return claim"))
	_transfer()
	assert(actor.carried == 7 and stock.get_reserved_return_space() == 3 and ledger.ore_space() == 0)
	assert(await _wait(_idle, "return"))
	assert(stock.get_total_amount() == 40 and _ledger(15, 0, 0, 0) and ledger.valid_ledger())
	_pass("A08", "loaded cancellation, protected claim and exact physical return")
	await _start()
	actor.position = FACE
	_press(KEY_F)
	actor.harvest(2.9)
	actor.source.definition = actor.source.definition.duplicate()
	actor.harvest(0.1)
	assert(actor.carried == 0)
	actor.source.definition.resource_item = INGOT
	actor.harvest(3.0)
	assert(actor.carried == 0 and actor.progress == 0.0)
	actor.source.definition.resource_item = ORE
	actor.harvest(2.9)
	actor._notification(NOTIFICATION_APPLICATION_FOCUS_OUT)
	actor.harvest(0.1)
	assert(actor.carried == 0 and actor.progress == 0)
	_gather(1)
	actor.carried += 1
	_transfer()
	assert(actor.carried == 2 and stock.get_total_amount() == 15)
	actor.carried -= 1
	_press(KEY_G)
	assert(stock.add_item(ORE, 1) == 1)
	actor.unload()
	_press(KEY_G, false)
	assert(actor.carried == 1 and stock.get_amount(ORE) == 1 and not ledger.valid_ledger())
	_pass("A09", "target and focus interruption, foreign cargo and unauthorized stock")
	await _start()
	actor.position = FACE
	var generator: Button = world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator")
	generator.pressed.emit()
	await _frames()
	assert(not _snap().generator)
	_press(KEY_F)
	assert(await _wait(func() -> bool: return actor.carried == 1, "unpowered harvest", 240))
	_press(KEY_F, false)
	assert(actor.get_node("Display/Readout").text.contains("1/8"))
	actor.position = HOME
	_press(KEY_G)
	await _frames()
	_press(KEY_G, false)
	assert(stock.get_amount(ORE) == 1 and actor.carried == 0)
	assert(actor.get_node("Display/Readout").text.contains("Deposited 1 ore"))
	await _open(KEY_1, false, 3)
	await _aim(Vector3(-6.5, 0, 1))
	assert(adapter.placement_is_valid and adapter.placement_ghost.global_position.distance_to(Vector3(-6.5, 0, 1)) < 0.1, str(adapter.placement_ghost.global_position))
	_pass("A10", "unpowered physics harvest, HUD confirmation and Extractor preview")
	return passes == 10

func _run() -> void:
	get_tree().create_timer(95).timeout.connect(func(): get_tree().quit(2))
	if await _verify_supply():
		print("P2A VERIFIED 10")
		get_tree().quit()
	else:
		get_tree().quit(1)
