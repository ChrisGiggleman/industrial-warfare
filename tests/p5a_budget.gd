extends "res://tests/p5a_checks.gd"

var observed_nine := false

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if is_instance_valid(grid) and not grid.budget.is_empty() and grid.budget.build == 7 and grid.budget.grants.size() == 1:
		assert(grid.budget.free == 3)
		observed_nine = true

func _measure() -> bool:
	assert(await _fresh())
	generator.pressed.emit()
	await _frames(5)
	_supply(8)
	assert(stock.get_amount(ORE) == 8 and grid.budget.supply == 0)
	generator.pressed.emit()
	await _frames(5)
	assert(grid.budget.free == 12)
	var mine := await _machine(EX, MINE, false, 3)
	extractor = mine.get_node("ExtractorComponent")
	var first := await _machine(SM, MILL, true)
	assert(observed_nine)
	var second := await _machine(SM, SECOND_MILL, true)
	assert(await _wait(func() -> bool: return grid.budget.free == 12 and extractor.inventory_component.is_full(), "idle machines", 3200))
	var left := first.get_node("InputInventory") as InventoryComponent
	var right := second.get_node("InputInventory") as InventoryComponent
	assert(extractor.inventory_component.transfer_to(left, ORE, 32) == 32)
	await _frames(3)
	assert(grid.budget.free == 8 and grid.budget.grants.size() == 2)
	_pass("B01", "offline manual deposit, nine-unit build, idle and working pair")
	assert(is_instance_valid(await _live_order(BELT, LINK, false, 3)))
	assert(await _wait(func() -> bool: return grid.budget.build == 7, "protected construction", 900))
	assert(grid.budget.free == 1 and grid.budget.waiting == 0)
	_tap(KEY_C)
	assert(await _wait(func() -> bool: return grid.budget.craft == 1, "protected craft", 30))
	assert(grid.budget.free == 0 and grid.budget.waiting == 0 and grid.budget.grants.size() == 2)
	generator.pressed.emit()
	await _frames(5)
	assert(grid.budget.supply == 0 and grid.budget.grants.is_empty() and grid.label.text.contains("Unmet 12"))
	var paused: Array = [craft.elapsed, extractor.extraction_timer, first.get_node("ProducerComponent").production_progress, _snap().elapsed]
	await _frames(5)
	assert(paused == [craft.elapsed, extractor.extraction_timer, first.get_node("ProducerComponent").production_progress, _snap().elapsed])
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return grid.budget.craft == 1, "restored fit", 30))
	assert(grid.budget.free == 0 and grid.budget.waiting == 0)
	_pass("B02", "eleven and twelve units, twelve unmet offline and exact resumption")
	assert(extractor.inventory_component.transfer_to(right, ORE, 16) == 16)
	await _frames(3)
	assert(grid.budget.free == 0 and grid.budget.waiting == 2 and grid.budget.grants.size() == 2)
	assert(await _wait(_idle, "belt"))
	assert(await _wait(_finished, "craft"))
	# Completion clears the batch before the final unit becomes reusable.
	assert(grid.budget.free + grid.budget.craft == 6, str(grid.budget))
	await get_tree().physics_frame
	assert(grid.budget.grants.size() == 3 and grid.budget.free == 6)
	var belt: InventoryComponent = _at(BELT, LINK).get_node("CargoInventory")
	assert(await _wait(func() -> bool: return belt.get_amount(ORE) == 1, "moving ore", 150))
	assert(grid.budget.free == 6)
	var made: int = first.get_node("OutputInventory").get_amount(INGOT) + second.get_node("OutputInventory").get_amount(INGOT)
	assert(extractor.stored_units == extractor.inventory_component.get_amount(ORE) + left.get_amount(ORE) + right.get_amount(ORE) + 1 + 2 * made)
	_pass("B03", "second fed mill competes then all three run with free belt movement")
	return true

func _run() -> void:
	get_tree().create_timer(510).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == P5A)
	var ok := await _measure()
	if ok:
		world.queue_free()
		await _frames(4)
		print("P5A BUDGET VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
