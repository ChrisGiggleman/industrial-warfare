extends "res://tests/p5c_checks.gd"

const OP := preload("res://scripts/opening_progression.gd")

# Fault at second debit, after validation and one actual inventory mutation.
class RejectSecond extends InventoryComponent:
	var calls := 0
	func remove_item(item: ItemDefinition, amount: int) -> bool:
		calls += 1
		return calls == 1 and super.remove_item(item, amount)

var successes := 0

func manufactured(_producer: ProducerComponent, _outputs: Dictionary) -> void:
	successes += 1

func _transaction() -> void:
	var mill := ProducerComponent.new()
	var source := RejectSecond.new()
	var dest := InventoryComponent.new()
	mill.input_inventory = source
	mill.output_inventory = dest
	mill.opening_observer = self
	mill.recipe = ProductionRecipe.new()
	for item in [ORE, AMMO]:
		var entry := ItemAmount.new()
		entry.item = item
		mill.recipe.inputs.append(entry)
		assert(source.add_item(item, 1) == 1)
	var product := ItemAmount.new()
	product.item = INGOT
	mill.recipe.outputs.append(product)
	assert(not mill.try_complete_recipe_cycle())
	assert(source.calls == 2 and source.get_amount(ORE) == 1 and source.get_amount(AMMO) == 1)
	assert(dest.get_total_amount() == 0 and successes == 0)
	source.free()
	dest.free()
	mill.free()

func _run() -> void:
	get_tree().create_timer(25).timeout.connect(func(): get_tree().quit(2))
	_transaction()
	_pass("J01", "second debit failure rolls back first without manufacturing callback")
	assert(await _fresh())
	var op := OP.new()
	world.add_child(op)
	assert(op._record("silo", 1) and op._record("receipt", 1, 1))
	await _frames(5)
	get_tree().paused = true
	var frozen := op.snapshot()
	for i in 10:
		await get_tree().process_frame
	assert(op.snapshot() == frozen)
	get_tree().paused = false
	await _frames(3)
	assert(op.snapshot().time > frozen.time and op.snapshot().deadline == frozen.deadline)
	_pass("J02", "engine pause freezes candidate time without changing deadline")
	var bench := OP.new()
	assert(bench.initialize("timing"))
	var start := Time.get_ticks_usec()
	for i in 100000:
		bench.advance(1.0 / 60.0)
	var tick_us := Time.get_ticks_usec() - start
	assert(bench._record("smelter", 1) and bench._record("silo", 2))
	start = Time.get_ticks_usec()
	for i in 10000:
		assert(bench._record("output", 1, i+1))
		assert(bench._record("receipt", 2, i+1))
	var event_us := Time.get_ticks_usec() - start
	assert(bench.snapshot().ingots == 10000 and bench.snapshot().deliveries == 10000)
	print("OP timing us per advance and per fact ", tick_us / 100000.0, " ", event_us / 20000.0)
	bench.free()
	_pass("J03", "isolated clock and record cost under repeated industrial events")
	world.queue_free()
	await _frames(5)
	print("OPENING VERIFIED 3")
	get_tree().quit()
