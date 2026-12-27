extends "res://tests/p5c_checks.gd"

const GUARD := Vector3(4, 0, -1)

func _dry_start() -> bool:
	assert(await _fresh())
	_supply(2)
	await _open(KEY_9, false)
	var key := InputEventKey.new()
	key.keycode = KEY_0
	key.physical_keycode = KEY_0
	key.pressed = true
	get_viewport().push_input(key, true)
	await get_tree().physics_frame
	assert(adapter._get_selected_building_definition() == GUN)
	_target(GUARD)
	_click()
	assert(_idle() and _at(GUN, GUARD) == null and plans.pending.is_empty() and stock.get_total_amount() == 17)
	_pass("R01", "viewport zero selects turret and Direct cannot place it")
	await _open(KEY_9, true)
	assert(await _put(BIN_A))
	await _open(KEY_0, true)
	assert(await _put(GUARD) and await _finish_queue())
	var gun := _at(GUN, GUARD)
	var health := gun.get_node("BuildingHealthComponent") as BuildingHealthComponent
	var mag := gun.get_node("AmmunitionInventory") as InventoryComponent
	var bin: InventoryComponent = supply._stock(_at(SILO, BIN_A))
	_release()
	assert(await _wait(func() -> bool: return health.current_health < health.max_health, "real melee", 600))
	assert(health.max_health - health.current_health == 10 and defense.shots == 0 and grid.budget.free == 12)
	assert(defense.released.get_node("HealthComponent").current_health == 30)
	_pass("R02", "dry defense allows unmodified moving hostile to land ten damage")
	# Isolated resupply fixture, exactly three rounds after the dry attack.
	bin.add_item(AMMO, 3)
	assert(await _wait(func() -> bool: return defense.shots == 1, "shortage release", 90))
	assert(defense.released.get_node("HealthComponent").current_health == 20 and grid.budget.firing == 2)
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return mag.get_amount(AMMO) == 2, "powerless draw", 160))
	assert(defense.shots == 1 and grid.budget.supply == 0 and bin.get_total_amount() == 0)
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return defense.shots == 2, "restore", 15))
	var frame := Engine.get_physics_frames()
	assert(defense.released.get_node("HealthComponent").current_health == 10)
	assert(await _wait(func() -> bool: return defense.kills == 1, "last shot", 90))
	assert(Engine.get_physics_frames() - frame >= 59 and defense.draws == 3 and defense.shots == 3)
	assert(mag.get_total_amount() == 0 and health.is_intact())
	_pass("R03", "resupply restarts fire and midfight blackout allows draws without burst on restoration")
	return passes == 3

func _run() -> void:
	get_tree().create_timer(1200).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	var ok := await _dry_start()
	if ok:
		world.queue_free()
		await _frames(5)
		print("P5C VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
