extends "res://tests/p5c_checks.gd"

const PRESS_A := Vector3(1.5, 0, 1.5)
const GUARD := Vector3(4, 0, -1)

func _audit_line() -> bool:
	var ore := 0
	var ingots := 0
	var rounds: int = defense.shots
	for bin in world.find_children("*", "", true, false):
		if bin is InventoryComponent:
			ore += bin.get_amount(ORE)
			ingots += bin.get_amount(INGOT)
			rounds += bin.get_amount(AMMO)
	var mine := _at(EX, MINE).get_node("ExtractorComponent") as ExtractorComponent
	print("Material audit ", [mine.stored_units, ore, ingots, rounds, defense.shots])
	return rounds % 4 == 0 and mine.stored_units == ore + 2 * (ingots + 11) + (rounds >> 1)

func _start_line() -> bool:
	assert(await _fresh())
	assert(await _walk(BEND) and await _walk(FACE))
	_press(KEY_F)
	assert(await _wait(func() -> bool: return actor.carried == 6, "six ore", 1400))
	_press(KEY_F, false)
	assert(await _walk(BEND) and await _walk(HOME))
	_transfer()
	assert(stock.get_amount(ORE) == 6)
	await _open(KEY_1, true, 3)
	assert(await _put(MINE))
	await _open(KEY_4, true)
	assert(await _put(MILL))
	await _open(KEY_5, true, 3)
	assert(await _put(LINK))
	await _open(KEY_8, true)
	assert(await _put(PRESS_A))
	await _open(KEY_9, true)
	assert(await _put(BIN_A))
	await _open(KEY_5, true, 3)
	assert(await _put(Vector3(3, 0, 1)))
	for x in [-2, -1, 0]:
		assert(await _put(Vector3(x, 0, 1)))
	await _open(KEY_0, true)
	assert(await _put(GUARD))
	var ordered := [MINE, MILL, LINK, PRESS_A, BIN_A, Vector3(3, 0, 1), Vector3(-2, 0, 1), Vector3(-1, 0, 1), Vector3(0, 0, 1), GUARD]
	for i in ordered.size():
		assert(plans.pending[i].pose.origin.is_equal_approx(ordered[i]))
	for point in ordered.slice(0, 3):
		_target(point)
		_key(KEY_E)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return plans.pending.size() == 7 and _idle(), "opening queue", 7200))
	assert(stock.get_amount(INGOT) == 7 and stock.get_amount(ORE) == 2)
	var mill := _at(SM, MILL).get_node("ProducerComponent") as ProducerComponent
	for trip in [8, 3]:
		assert(await _wait(func() -> bool: return mill.output_inventory.get_amount(INGOT) >= trip, "physical ingots", 2400))
		assert(await _north())
		if trip == 8:
			_take()
		else:
			for i in 3:
				_take(true)
		assert(actor.ingot_cargo and actor.carried == trip and await _home())
		_transfer()
	assert(stock.get_amount(INGOT) == 18 and stock.get_amount(ORE) == 2 and ledger.received_ingots == 11 and ledger.crafted == 0)
	_pass("V01", "six hand mined ore and eleven real smelted ingots fund the line")
	await _open(KEY_0, true)
	assert(await _finish_queue())
	assert(started.size() == 10 and stock.get_total_amount() == 0 and ledger.committed_ore == 6)
	assert(authority.i2c_history_snapshot().committed == 26)
	_pass("V02", "ten paid completions consume six ore and twenty six ingots")
	var bin: InventoryComponent = supply._stock(_at(SILO, BIN_A))
	var mag := _at(GUN, GUARD).get_node("AmmunitionInventory") as InventoryComponent
	assert(await _wait(func() -> bool: return bin.is_full() and mag.is_full(), "factory stock", 3600))
	assert(defense.shots == 0 and defense.draws == 4 and _audit_line())
	_pass("V03", "finite manufactured rounds fill Silo and magazine without interference")
	_release()
	await get_tree().physics_frame
	await get_tree().physics_frame
	var enemy: Node3D = defense.released
	var start := Vector3(8, 0, -7)
	assert(is_instance_valid(enemy) and enemy.position != start)
	_release()
	assert(defense.released == enemy)
	assert(await _wait(func() -> bool: return defense.shots == 1, "moving target", 600))
	print("First hit HP, firing, frame ", [enemy.get_node("HealthComponent").current_health, grid.budget.firing, grid.budget.frame])
	assert(enemy.get_node("HealthComponent").current_health == 20 and grid.budget.firing == 2)
	assert(await _wait(func() -> bool: return defense.kills == 1, "genuine kill", 600))
	assert(defense.shots == 3 and _audit_line())
	_pass("V04", "manual release admits one moving hostile and three paid hits kill it")
	assert(await _wait(func() -> bool: return mag.is_full() and bin.is_full(), "recovery", 1200))
	assert(defense.draws == 7 and defense.shots == 3 and _audit_line())
	_pass("V05", "physical stock plus three consumed rounds still reconciles after recovery")
	return passes == 5

func _run() -> void:
	get_tree().create_timer(2600).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	var ok := await _start_line()
	if ok:
		world.queue_free()
		await _frames(5)
		print("P5C VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
