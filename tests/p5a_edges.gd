extends "res://tests/p5a_checks.gd"

func _edges() -> bool:
	assert(await _fresh())
	_supply(6)
	_tap(KEY_C)
	assert(await _wait(func() -> bool: return craft.grant == 1, "attended batch", 20))
	assert(grid.budget.free == 11 and grid.budget.craft == 1)
	assert(await _wait(func() -> bool: return ledger.crafted == 1, "terminal batch", 400))
	assert(craft.batch == null and craft.grant == 0 and grid.budget.craft == 1 and grid.budget.free == 11)
	await get_tree().physics_frame
	assert(grid.budget.free == 12 and grid.budget.craft == 0)
	_pass("T01", "terminal craft charged once and released next tick")
	var site := await _live_order(EX, MINE, false, 3)
	var job := site.job
	assert(await _wait(func() -> bool: return _snap().elapsed > 0.0, "powered build"))
	assert(grid.budget.build == 7 and grid.budget.free == 5 and grid.budget.grants.is_empty())
	assert(await _wait(func() -> bool: return job.is_complete(), "terminal construction"))
	assert(grid.budget.build == 7 and grid.budget.free == 5)
	assert(await _wait(_idle, "retirement"))
	var building := _at(EX, MINE)
	extractor = building.get_node("ExtractorComponent")
	assert(await _wait(func() -> bool: return extractor.stored_units >= 1, "stored yield", 150))
	assert(grid.budget.free == 10)
	_pass("T02", "terminal construction held with no premature demand")
	var initial_cap := Engine.max_fps
	for cap in [30, 120]:
		Engine.max_fps = cap
		var before := extractor.stored_units + extractor.extraction_timer
		for step in 60:
			await get_tree().physics_frame
			var same: Dictionary = grid.budget
			grid._physics_process(1.0)
			extractor._process(2.0)
			extractor._advance_cycle(2.0)
			extractor._extract_resource()
			assert(is_same(grid.budget, same))
		assert(is_equal_approx(extractor.stored_units + extractor.extraction_timer, before + 1.0))
		generator.pressed.emit()
		await _frames(4)
		var paused := extractor.stored_units + extractor.extraction_timer
		assert(grid.budget.supply == 0 and grid.budget.waiting == 2)
		await _frames(10)
		assert(paused == extractor.stored_units + extractor.extraction_timer)
		generator.pressed.emit()
		assert(await _wait(func() -> bool: return grid.budget.supply == 12, "restore", 10))
	Engine.max_fps = initial_cap
	_pass("T03", "one physics advance at two render caps and repeated outages")
	var deposit := extractor.resource_node
	deposit.definition.infinite_resource = false
	deposit.remaining_amount = 1
	var original := extractor.stored_units
	assert(await _wait(func() -> bool: return deposit.remaining_amount == 0, "last finite unit", 90))
	await _frames(70)
	assert(grid.budget.free == 12 and grid.label.text.contains("Depleted"))
	assert(extractor.stored_units == original + 1 and extractor.inventory_component.get_amount(ORE) == original + 1)
	_pass("T04", "finite depletion releases demand after exactly one stored yield")
	return true

func _run() -> void:
	get_tree().create_timer(240).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == P5A)
	var ok := await _edges()
	if ok:
		world.queue_free()
		await _frames(4)
		print("P5A EDGES VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
