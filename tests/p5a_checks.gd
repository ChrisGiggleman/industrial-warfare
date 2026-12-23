extends "res://tests/p4_pickup.gd"

const P5A := "res://scenes/core/main_gameplay_p5a.tscn"
var grid: Node

func _fresh() -> bool:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = load(P5A).instantiate()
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
	grid = world.get_node("Industry")
	assert(grid.budget.free == 12 and grid.budget.grants.is_empty())
	return true

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if is_instance_valid(grid) and not grid.budget.is_empty():
		var b: Dictionary = grid.budget
		assert(b.is_read_only() and b.grants.is_read_only())
		assert(b.build + b.craft + b.grants.size() * 2 + b.free == b.supply and b.free >= 0)

func _electric() -> bool:
	var rotation := preload("res://scripts/p5a_rotation.gd").new()
	var ids: Array[int] = [1, 2, 3]
	for i in 60:
		assert(rotation.allocate(ids, 5, 1.0 / 60) == [1, 2])
		if i == 37:
			assert(rotation.allocate(ids, 0, 10.0).is_empty())
	assert(rotation.allocate(ids, 4, 0.5) == [3, 1])
	assert(rotation.allocate(ids, 4, 0.5) == [3, 1])
	assert(rotation.allocate(ids, 4, 0.5) == [2, 3])
	_pass("E01", "full grants and fair powered seconds across outages")
	assert(await _fresh())
	_supply(8)
	var mine := await _machine(EX, MINE, false, 3)
	extractor = mine.get_node("ExtractorComponent")
	assert(await _wait(func() -> bool: return extractor.extraction_timer > 0.92, "near yield", 120))
	generator.pressed.emit()
	await _frames(3)
	var frozen := extractor.extraction_timer
	var count := extractor.stored_units
	var revision := extractor.inventory_component.get_mutation_revision()
	extractor._process(5)
	extractor._extract_resource()
	extractor.powered_step(grid, 5)
	await _frames(10)
	assert(frozen > 0.9 and extractor.extraction_timer == frozen and count == extractor.stored_units)
	assert(grid.budget.supply == 0 and revision == extractor.inventory_component.get_mutation_revision())
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return extractor.stored_units == count + 1, "single restored yield", 20))
	_pass("E02", "late interruption preserves exact mine progress and rejects replay")
	var mill := await _machine(SM, MILL, true)
	var press := await _complete(Vector3(-1.5, 0, 4.5), PRESS)
	_action(&"toggle_placement_mode")
	var sm := mill.get_node("ProducerComponent") as ProducerComponent
	var pr := press.get_node("ProducerComponent") as ProducerComponent
	assert(await _wait(func() -> bool: return extractor.inventory_component.is_full() and grid.budget.free == 12, "natural idle", 3200))
	assert(grid.budget.grants.is_empty() and grid.label.text.contains("Output blocked"))
	assert(extractor.inventory_component.transfer_to(sm.input_inventory, ORE, 48) == 48)
	assert(await _wait(func() -> bool: return sm.output_inventory.get_amount(INGOT) >= 8, "paid smelting", 1040))
	assert(sm.output_inventory.transfer_to(pr.input_inventory, INGOT, 8) == 8)
	assert(await _wait(func() -> bool: return pr.production_progress > 1.9, "near Press completion", 140))
	generator.pressed.emit()
	await _frames(4)
	frozen = pr.production_progress
	assert(not pr.try_complete_recipe_cycle())
	pr._process(5)
	await _frames(8)
	assert(pr.production_progress == frozen and pr.input_inventory.get_amount(INGOT) == 8 and pr.output_inventory.get_total_amount() == 0)
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return pr.output_inventory.get_amount(AMMO) == 4, "paid Press", 20))
	assert(pr.input_inventory.get_amount(INGOT) == 7 and grid.budget.grants.size() == 3)
	_pass("E03", "physical ore to ingot to four ammunition with paused Press")
	var site := await _live_order(BELT, LINK, false, 3)
	assert(await _wait(func() -> bool: return grid.budget.build == 7, "build grant", 900))
	assert(grid.budget.free == 1 and grid.budget.waiting == 2)
	_tap(KEY_C)
	assert(await _wait(func() -> bool: return grid.budget.craft == 1, "craft grant", 30))
	assert(grid.budget.free == 0 and grid.budget.waiting == 2)
	var seen := {}
	for frame in 80:
		await get_tree().physics_frame
		if grid.budget.build == 7:
			assert(grid.budget.grants.size() == 2)
			for id in grid.budget.grants:
				seen[id] = true
	assert(seen.size() == 3 and is_instance_valid(site))
	assert(await _wait(_idle, "belt completion"))
	assert(await _wait(_finished, "craft completion"))
	assert(ledger.crafted == 1 and stock.get_amount(ORE) == 2)
	var ammo := pr.output_inventory.get_amount(AMMO)
	var made := sm.output_inventory.get_amount(INGOT) + pr.input_inventory.get_amount(INGOT)
	var raw := extractor.inventory_component.get_amount(ORE) + sm.input_inventory.get_amount(ORE)
	var belt: InventoryComponent = _at(BELT, LINK).get_node("CargoInventory")
	assert(ammo % 4 == 0 and extractor.stored_units == raw + belt.get_total_amount() + 2 * made + ammo / 2.0)
	_pass("E04", "protected work and three real contenders within twelve units")
	return true

func _run() -> void:
	get_tree().create_timer(800).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == P5A)
	var ok := false
	match scene_file_path.get_file().get_basename():
		"p5a_power": ok = await _electric()
		"p5a_factory": ok = await _expand() and await _backpressure()
		"p5a_zero": ok = await _zero()
		"p5a_alternate": ok = await _alternate()
		"p5a_cancel": ok = await _cancel_matrix()
		"p5a_pickup": ok = await _checks()
	if ok:
		audited = false
		world.queue_free()
		await _frames(5)
		print("P5A VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
