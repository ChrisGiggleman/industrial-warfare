extends "res://tests/main_universal_timed_construction_u1a_test.gd"

func _place_belt(point: Vector3, turns: int) -> ConveyorSegment:
	await _open(KEY_5, false, turns)
	await _aim(point)
	assert(adapter.placement_is_valid, "Belt preview rejected " + str(point))
	_click()
	await _frames(6)
	var belt := _at(BELT, point) as ConveyorSegment
	assert(is_instance_valid(belt))
	return belt

func _run() -> void:
	assert(str(ProjectSettings.get_setting("application/run/main_scene")) == WORLD)
	packed = load(WORLD) as PackedScene
	await _setup()
	# Eastbound physical chain: Press -> belt -> rotated Storage -> belt.
	var incoming: ConveyorSegment = await _place_belt(Vector3(-5, 0, 1), 3)
	var outgoing: ConveyorSegment = await _place_belt(Vector3(-1, 0, 1), 3)
	var in_transform := incoming.global_transform
	var out_transform := outgoing.global_transform
	assert(_ledger(15, 0, 0, 0) and _idle())
	var press_point := Vector3(-6.5, 0, 1.5)
	var storage_point := Vector3(-3, 0, 1)
	var press: Node3D = await _complete(press_point, PRESS)
	var storage_building: Node3D = await _complete(storage_point, STORAGE, 3)
	var press_output := press.get_node("OutputPort") as ItemPortComponent
	var storage_input := storage_building.get_node("InputPort") as ItemPortComponent
	var storage_output := storage_building.get_node("OutputPort") as ItemPortComponent
	assert(press_output.connected_conveyor == incoming and incoming.input_building_port == press_output)
	assert(storage_input.connected_conveyor == incoming and incoming.output_building_port == storage_input)
	assert(storage_output.connected_conveyor == outgoing and outgoing.input_building_port == storage_output)
	assert(incoming.global_transform.is_equal_approx(in_transform) and outgoing.global_transform.is_equal_approx(out_transform))
	assert(press.global_position.is_equal_approx(press_point) and storage_building.global_position.is_equal_approx(storage_point))
	assert(not outgoing.try_connect_building_port(storage_input))
	_pass("F01", "Instant legacy belts, reciprocal unique ports and no placement movement")
	var input := press.get_node("InputInventory") as InventoryComponent
	var inventory := storage_building.get_node("InventoryComponent") as InventoryComponent
	var output_cargo := outgoing.get_node("CargoInventory") as InventoryComponent
	assert(input.add_item(INGOT, 2) == 2)
	assert(await _wait(func() -> bool: return inventory.get_amount(AMMO) > 0, "actual Press output enters Storage"))
	assert(await _wait(func() -> bool: return output_cargo.get_amount(AMMO) > 0, "Storage output physical transfer"))
	assert(_ledger(7, 8, 1, 1))
	_pass("F02", "Real Press production traverses conveyor, Storage input and Storage output")

	await _setup()
	storage_building = await _complete(FIRST)
	inventory = storage_building.get_node("InventoryComponent") as InventoryComponent
	assert(inventory.add_item(INGOT, 2) == 2)
	var enemy := world.get_node("PrototypeMovingZombie") as Node3D
	var movement := enemy.get_node("MovementComponent") as ZombieApproachComponent
	var melee := enemy.get_node("MeleeComponent") as ZombieMeleeComponent
	var health := storage_building.get_node("BuildingHealthComponent") as BuildingHealthComponent
	var origin := enemy.global_position
	var building_id := storage_building.get_instance_id()
	var initial_health := health.current_health
	# Skip only the preparation countdown in this isolated F6 world;
	# preserve authored spawn, target selection, pathing, damage and interval.
	movement.preparation_remaining = 0.0
	enemy.process_mode = Node.PROCESS_MODE_INHERIT
	assert(await _wait(func() -> bool: return movement.current_target == storage_building and enemy.global_position.distance_to(origin) > 0.1, "natural approach"))
	assert(await _wait(func() -> bool: return melee.attacks_landed > 0 and health.current_health < initial_health, "natural melee"))
	assert(await _wait(func() -> bool: return authority._i2c_c_losses.has(building_id), "natural enemy loss"))
	await _frames(8)
	var loss: Dictionary = authority._i2c_c_losses[building_id]
	var cache := loss.cache.get_ref() as WorldSalvageCache
	assert(melee.attacks_landed >= 10 and loss.cause == &"combat" and is_instance_valid(cache) and cache.inventory.get_amount(INGOT) == 2 and _ledger(12, 3, 0, 0))
	_pass("F03", "Inherited enemy automatically approaches, attacks and destroys Storage; exact salvage")
	assert(passes == 3)
	print("ALL 3 U1A SUPPLEMENTAL FACTORY TESTS PASSED")
