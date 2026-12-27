extends "res://tests/p5c_checks.gd"

func _competing_turrets() -> bool:
	assert(await _fresh())
	# Earn seven additional ingots with normal protected batches.
	for n in 7:
		_supply(2)
		_tap(KEY_C)
		assert(await _wait(func() -> bool: return ledger.crafted == n + 1, "hand batch", 500))
	_supply(8)
	await _open(KEY_9, true)
	assert(await _put(BIN_A))
	await _open(KEY_0, true)
	var points := [POST, Vector3(4, 0, -1), Vector3(5, 0, 0)]
	for point in points:
		assert(await _put(point))
	assert(await _finish_queue())
	assert(stock.get_amount(ORE) == 2 and stock.get_amount(INGOT) == 1)
	var guns: Array[Node3D] = []
	for point in points:
		guns.append(_at(GUN, point))
	var bin: InventoryComponent = supply._stock(_at(SILO, BIN_A))
	# Only the finite rounds are fixture stock.
	bin.add_item(AMMO, 14)
	assert(await _wait(func() -> bool: return defense.draws == 12, "three magazines", 600))
	assert(supply.request(guns[0], guns[0].get_node("AmmunitionInventory"), 1) == null)
	supply.probe.global_position = BIN_A
	var expired: RefCounted = supply.request(supply.probe, supply.receiver, 1)
	await _frames(3)
	assert(supply.redeem(expired).status == &"stale")
	var ticket: RefCounted = supply.request(supply.probe, supply.receiver, 2)
	assert(supply.redeem(ticket).moved == 2 and supply.redeem(ticket).status == &"stale")
	assert(bin.get_total_amount() == 0 and supply.receiver.get_total_amount() == 2)
	_pass("T01", "three paid consumers share finite supply with stale and replay rejection")
	await _open(KEY_5, true, 3)
	assert(await _put(LINK))
	_key(KEY_E)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return grid.budget.build == 7, "belt grant"))
	_tap(KEY_C)
	assert(await _wait(func() -> bool: return grid.budget.craft == 1, "protected craft", 30))
	var enemy := _dummy(Vector3(4, 0, -4))
	assert(await _wait(func() -> bool: return defense.shots > 0, "first pair", 10))
	assert(grid.budget.build == 7 and grid.budget.craft == 1 and grid.budget.firing == 4 and grid.budget.free == 0)
	assert(enemy.get_node("HealthComponent").current_health == 10)
	assert(await _wait(func() -> bool: return defense.kills == 1, "third consumer", 3))
	for gun in guns:
		assert(gun.get_meta("shots") == 1 and gun.get_node("AmmunitionInventory").get_amount(AMMO) == 3)
	_pass("T02", "seven build one craft two firing grants then deferred third consumer")
	assert(await _wait(func() -> bool: return _idle() and _finished(), "construction and craft settle"))
	assert(ledger.crafted == 8 and stock.get_amount(INGOT) == 1)
	var health := guns[0].get_node("BuildingHealthComponent") as BuildingHealthComponent
	assert(health.take_damage(health.max_health) > 0 and guns[0].is_queued_for_deletion())
	await _frames(4)
	var salvage := 0
	var physical := 0
	for child in world.get_children():
		if child is WorldSalvageCache:
			salvage += child.inventory.get_amount(AMMO)
	for node in world.find_children("*", "", true, false):
		if node is InventoryComponent:
			physical += node.get_amount(AMMO)
	assert(salvage == 3 and physical == 11 and defense.shots == 3)
	assert(authority.i2c_history_snapshot().valid and not authority._quarantined)
	_pass("T03", "three salvaged six loaded two held and three spent reconcile fourteen rounds")
	return passes == 3

func _run() -> void:
	get_tree().create_timer(2400).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	var ok := await _competing_turrets()
	if ok:
		world.queue_free()
		await _frames(5)
		print("P5C VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
