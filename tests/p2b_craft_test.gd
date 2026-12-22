extends "res://tests/p2a_supply_test.gd"

const ENTRY := "res://scenes/core/main_gameplay_p2b.tscn"
var craft: Node
var generator: Button

func _fresh() -> bool:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = load(ENTRY).instantiate()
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

func _tap(key: Key) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = key
	event.pressed = true
	craft._unhandled_input(event)
	craft._unhandled_input(event)
	event.pressed = false
	craft._input(event)

func _supply(n: int) -> void:
	_gather(n)
	_transfer()

func _finished() -> bool:
	return craft.batch == null and stock.get_reserved_amount(ORE) == 0 and ledger.valid_ledger()

func _economy() -> bool:
	assert(await _fresh())
	_supply(1)
	_tap(KEY_C)
	await _frames()
	assert(_finished() and stock.get_amount(ORE) == 1 and craft.label.text.contains("Need 2"))
	assert(stock.add_item(ORE, 2) == 0 and stock.add_item(INGOT, 1) == 0 and not stock.remove_item(INGOT, 1))
	assert(not stock.reserve_drone_stock(RefCounted.new(), INGOT, 1))
	assert(not stock.reserve_drone_return_space(RefCounted.new(), INGOT, 1))
	_supply(1)
	actor.position = FACE
	_tap(KEY_C)
	await _frames()
	assert(_finished() and ledger.crafted == 0)
	actor.position = HOME
	_tap(KEY_C)
	_supply(1)
	await _frames()
	assert(_finished() and stock.get_amount(ORE) == 3)
	_pass("H01", "one ore, unauthorized mutation, remote and stale start denied")
	_tap(KEY_C)
	await _frames()
	var ticket: RefCounted = craft.batch
	var revision := stock.get_mutation_revision()
	assert(ticket != null and stock.get_reserved_amount(ORE) == 2 and stock.get_unreserved_amount(ORE) == 1)
	assert(not stock.begin_batch(RefCounted.new(), revision))
	assert(not ledger.finish_batch(craft, ticket, revision) and not stock.exchange_batch(ticket, revision))
	_tap(KEY_C)
	await _frames()
	assert(craft.batch == ticket and stock.get_amount(ORE) == 3 and stock.get_mutation_revision() == revision)
	actor.position = FACE
	await _frames()
	assert(_finished() and craft.elapsed == 0 and stock.get_mutation_revision() == revision)
	actor.position = HOME
	_pass("H02", "two ore held in place, duplicate, early completion and attendance loss")
	_tap(KEY_C)
	assert(await _wait(func() -> bool: return craft.elapsed > 5.97, "last powered tick", 430))
	assert(craft.elapsed < 6.0 and stock.get_amount(INGOT) == 15)
	_tap(KEY_V)
	await _frames()
	assert(_finished() and craft.elapsed == 0 and stock.get_amount(ORE) == 3 and stock.get_mutation_revision() == revision)
	_pass("H03", "late cancellation releases ore without revision or progress")
	_tap(KEY_C)
	await _frames(8)
	ticket = craft.batch
	generator.pressed.emit()
	await _frames(4)
	var frozen: float = craft.elapsed
	assert(craft.grant == 0 and frozen > 0 and craft.label.text.contains("Paused"))
	await _frames(15)
	assert(craft.batch == ticket and craft.elapsed == frozen and stock.get_reserved_amount(ORE) == 2)
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return craft.elapsed > frozen, "restoration", 60))
	assert(craft.grant == 1 and craft.batch == ticket)
	assert(await _wait(_finished, "powered completion", 420))
	assert(stock.get_amount(INGOT) == 16 and stock.get_amount(ORE) == 1 and stock.get_mutation_revision() == revision + 1)
	assert(not ledger.finish_batch(craft, ticket, revision + 1) and not stock.exchange_batch(ticket, revision + 1))
	assert(ledger.crafted == 1 and _snap().accounted == 16)
	_pass("H04", "generator pause, restoration, one revision and replay rejection")
	for k in 3:
		_supply(8)
	assert(stock.get_total_amount() == 40 and actor.carried == 1 and ledger.ore_space() == 0)
	_tap(KEY_C)
	await _frames()
	assert(stock.get_total_amount() == 40 and stock.get_reserved_amount(ORE) == 2)
	assert(await _wait(_finished, "full Hub", 420))
	assert(stock.get_total_amount() == 39 and stock.get_amount(INGOT) == 17 and stock.get_amount(ORE) == 22)
	_transfer()
	assert(actor.carried == 0 and stock.get_total_amount() == 40 and ledger.valid_ledger())
	_pass("H05", "second batch at full capacity frees exactly one space")
	var site := await _plan(FIRST)
	_authorize(site)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "loaded"))
	assert(ledger.ore_space() == 0 and stock.get_total_amount() == 37)
	_tap(KEY_C)
	await get_tree().physics_frame
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(func() -> bool: return stock.get_reserved_return_space() == 3, "protected return"))
	assert(craft.batch != null and stock.get_reserved_amount(ORE) == 2 and ledger.ore_space() == 0)
	assert(await _wait(_idle, "return settlement"))
	assert(await _wait(_finished, "craft after return"))
	assert(stock.get_amount(INGOT) == 18 and stock.get_amount(ORE) == 21 and _snap().accounted == 18)
	_pass("H06", "attended claim coexists with loaded cancellation and exact return")
	site = await _plan(FIRST)
	_authorize(site)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return _snap().grant == 7 and _snap().elapsed > 0, "construction"))
	_tap(KEY_C)
	await _frames()
	assert(craft.grant == 1 and _snap().grant == 7)
	assert(await _wait(_finished, "concurrent craft", 420))
	assert(_snap().grant == 7 and _snap().accounted == 19 and stock.get_amount(ORE) == 19)
	assert(await _wait(_idle, "retirement"))
	assert(stock.get_amount(INGOT) == 16 and _snap().committed == 3 and authority.i2c_history_snapshot().valid)
	_pass("H07", "one plus seven grants, custody, retirement and history")
	_tap(KEY_C)
	await _frames()
	assert(craft.batch != null)
	stock.items[ORE] -= 1
	stock.items[INGOT] += 1
	await _frames()
	assert(craft.batch == null and not ledger.valid_ledger() and ledger.crafted == 4)
	_pass("H08", "equal-total unauthorized substitution fails closed")
	return passes == 8

func _recovery() -> bool:
	assert(await _fresh())
	for point: Vector3 in [Vector3(-4.5, 0, 0.5), SECOND, Vector3(-4.5, 0, 6.5)]:
		assert(is_instance_valid(await _complete(point, PRESS)))
	_action(&"toggle_placement_mode")
	assert(stock.get_total_amount() == 0 and actor.carried == 0 and _snap().committed == 15)
	_pass("R01", "three real Press completions exhaust starter stock")
	assert(await _walk(BEND) and await _walk(FACE))
	_press(KEY_F)
	assert(await _wait(func() -> bool: return actor.carried == 8, "eight harvest cycles", 1500))
	_press(KEY_F, false)
	assert(await _walk(BEND) and await _walk(HOME))
	_transfer()
	assert(stock.get_amount(ORE) == 8 and stock.get_amount(INGOT) == 0 and actor.carried == 0)
	_pass("R02", "walk, harvest eight and explicitly deposit from empty stock")
	var revision := stock.get_mutation_revision()
	for k in range(1, 4):
		_tap(KEY_C)
		await _frames()
		assert(craft.batch != null and stock.get_reserved_amount(ORE) == 2)
		assert(await _wait(_finished, "recovery batch", 420))
		assert(stock.get_amount(INGOT) == k and stock.get_amount(ORE) == 8 - 2 * k)
		assert(stock.get_mutation_revision() == revision + k and ledger.crafted == k)
	assert(authority.i2c_history_snapshot().valid and _snap().accounted == 18)
	_pass("R03", "three attended batches leave two ore and three ingots")
	return passes == 3

func _run() -> void:
	get_tree().create_timer(280).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == ENTRY)
	var recovery := scene_file_path.ends_with("p2b_recovery_test.tscn")
	var ok := await _recovery() if recovery else await _economy()
	if ok:
		print("P2B VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
