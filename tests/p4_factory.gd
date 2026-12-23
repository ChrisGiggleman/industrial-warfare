extends "res://tests/p4_construction.gd"

const WEST := Vector3(-8.4, 0, 1)
const CORNER := Vector3(-8.4, 0, 0)
const NORTH := Vector3(-3.5, 0, 0)
const SECOND_MILL := Vector3(-4.5, 0, 6.5)
var extractor: ExtractorComponent
var input: InventoryComponent
var output: InventoryComponent
var transport: InventoryComponent
var audited := false

func _take(one := false) -> void:
	var key := InputEventKey.new()
	key.physical_keycode = KEY_U
	key.shift_pressed = one
	key.pressed = true
	actor._unhandled_input(key)
	var after: int = actor.carried
	actor._unhandled_input(key)
	assert(actor.carried == after)
	key.pressed = false
	actor._input(key)

func _north() -> bool:
	return await _walk(BEND) and await _walk(CORNER) and await _walk(NORTH)

func _home() -> bool:
	return await _walk(CORNER) and await _walk(BEND) and await _walk(HOME)

func _physical_ore() -> int:
	return extractor.inventory_component.get_amount(ORE) + transport.get_amount(ORE) + input.get_amount(ORE)

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if not audited or world.is_queued_for_deletion():
		return
	assert(actor._cargo_valid() and ledger.valid_ledger())
	var made: int = output.get_amount(INGOT) + actor.collected_ingots
	assert(extractor.stored_units == _physical_ore() + 2 * made + actor.collected_ore,
		str([extractor.stored_units, _physical_ore(), made, actor.collected_ore]))
	assert(transport.get_total_amount() <= 1 and input.get_total_amount() == input.get_amount(ORE))

func _expand() -> bool:
	assert(await _normal())
	var mine := _at(EX, MINE)
	var mill := _at(SM, MILL)
	extractor = mine.get_node("ExtractorComponent")
	input = mill.get_node("InputInventory")
	output = mill.get_node("OutputInventory")
	transport = _at(BELT, LINK).get_node("CargoInventory")
	var producer := mill.get_node("ProducerComponent") as ProducerComponent
	assert(extractor.resource_node == actor.source and actor.source.definition.infinite_resource)
	assert(extractor.extraction_interval == 1.0 and producer.recipe.production_time == 2.0)
	assert(producer.recipe.inputs[0].item == ORE and producer.recipe.inputs[0].amount == 2)
	assert(producer.recipe.outputs[0].item == INGOT and producer.recipe.outputs[0].amount == 1)
	audited = true
	assert(await _wait(func() -> bool: return output.get_amount(INGOT) >= 4, "four automated cycles", 1400))
	assert(extractor.stored_units >= 10 and input.get_mutation_revision() >= 12)
	assert(stock.get_total_amount() == 7 and ledger.received_ingots == 0 and ledger.crafted == 0)
	_pass("S01", "genuine deposit yields, belt movement and at least four paid-input batches")
	_take()
	assert(actor.carried == 0 and actor._output(mine) == null and actor._output(world.get_node("MainHub")) == null)
	assert(await _walk(BEND) and await _walk(WEST))
	for n in 2:
		_take(true)
		assert(actor.carried == n + 1 and not actor.ingot_cargo)
	assert(await _walk(CORNER) and await _walk(NORTH))
	assert(actor._output(mill) == output and actor._output(mill) != input)
	_take()
	assert(actor.carried == 2 and not actor.ingot_cargo and actor.collected_ingots == 0)
	assert(await _home())
	_transfer()
	assert(stock.get_amount(ORE) == 2 and stock.get_amount(INGOT) == 7 and actor.carried == 0)
	_pass("S02", "two raw factory ore returned, wrong slot, duplicate and remote pickup denied")
	assert(await _north())
	for n in 4:
		_take(true)
		assert(actor.carried == n + 1 and actor.ingot_cargo)
	assert(await _home())
	assert(not stock.add_item(INGOT, 1) and not stock.remove_item(INGOT, 1))
	var revision := stock.get_mutation_revision()
	_press(KEY_G)
	assert(ledger.receive_ore(actor, revision) == 0 and ledger.receive_ingots(actor, revision - 1) == 0)
	actor.unload()
	_press(KEY_G, false)
	assert(ledger.receive_ingots(actor, revision) == 0 and stock.get_mutation_revision() == revision + 1)
	assert(stock.get_amount(ORE) == 2 and stock.get_amount(INGOT) == 11 and actor.carried == 0)
	_pass("S03", "four new ingots returned exactly once, stale and wrong-item deposits denied")
	var expanded := await _machine(SM, SECOND_MILL, true)
	assert(is_instance_valid(expanded) and stock.get_amount(INGOT) == 7 and stock.get_amount(ORE) == 0)
	assert(ledger.received_ingots == 4 and actor.collected_ore == 2 and actor._issued == 4 and ledger.crafted == 0)
	assert(ledger.committed_ore == 6 and authority.i2c_history_snapshot().committed == 12)
	print("Factory expansion proof ", [extractor.stored_units, _physical_ore(), output.get_amount(INGOT), actor.collected_ingots, actor.collected_ore, stock.get_amount(INGOT)])
	_pass("S04", "production alone covers second Smelter, starter remainder seven preserved")
	return true

func _backpressure() -> bool:
	assert(await _wait(func() -> bool: return output.get_available_space() == 0 and input.get_available_space() == 0 and transport.get_total_amount() == 1 and extractor.inventory_component.get_available_space() == 0, "natural saturation", 24000))
	var count := extractor.stored_units
	var revs := [input.get_mutation_revision(), output.get_mutation_revision(), transport.get_mutation_revision()]
	await _frames(160)
	assert(count == extractor.stored_units and revs == [input.get_mutation_revision(), output.get_mutation_revision(), transport.get_mutation_revision()])
	assert(await _north())
	_take()
	assert(actor.carried == 8 and actor.ingot_cargo)
	_take()
	assert(actor.carried == 8 and await _home())
	_transfer()
	assert(await _wait(func() -> bool: return extractor.stored_units > count, "natural restart", 500))
	_pass("S05", "real full buffers stop extraction and manufacturing, physical collection restarts both")
	for n in 4:
		assert(await _north())
		_take()
		assert(actor.carried == 8 and await _home())
		_transfer()
		assert(stock.get_total_amount() == mini(40, 23 + n * 8))
	assert(actor.ingot_cargo and actor.carried == 7 and ledger.ore_space() == 0)
	_transfer()
	assert(actor.carried == 7)
	var site := await _plan(Vector3(-1.5, 0, 4.5), PRESS)
	_authorize(site)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return _snap().cargo == 5, "loaded Press"))
	_transfer()
	assert(actor.carried == 7 and ledger.ore_space() == 0)
	assert(adapter._cancel_blueprint_site(site) and await _wait(_idle, "protected Press return"))
	assert(stock.get_total_amount() == 40 and actor.carried == 7)
	assert(is_instance_valid(await _complete(Vector3(-1.5, 0, 4.5), PRESS)))
	_action(&"toggle_placement_mode")
	_transfer()
	assert(stock.get_total_amount() == 40 and actor.carried == 2 and actor._cargo_valid())
	_pass("S06", "full Hub partial ingot deposits, protected cancellation and paid restart")
	return true

func _run() -> void:
	get_tree().create_timer(780).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == P4)
	var ok := await _expand()
	if ok:
		ok = await _backpressure()
	if ok:
		audited = false
		world.queue_free()
		await _frames(5)
		print("P4 VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
