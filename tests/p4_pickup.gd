extends "res://tests/p4_factory.gd"

func _checks() -> bool:
	assert(await _fresh())
	_supply(2)
	var mine := await _machine(EX, MINE, false, 3)
	var inventory := mine.get_node("InventoryComponent") as InventoryComponent
	var component := mine.get_node("ExtractorComponent") as ExtractorComponent
	assert(await _walk(BEND) and await _walk(WEST))
	assert(await _wait(func() -> bool: return inventory.get_amount(ORE) >= 2, "stocked mine", 240))
	var buffer := InventoryComponent.new()
	add_child(buffer)
	var original := inventory.get_amount(ORE)
	inventory.enable_isolated_drone_claims = true
	var claim := RefCounted.new()
	assert(inventory.reserve_drone_stock(claim, ORE, original))
	_take()
	assert(actor.carried == 0 and inventory.get_amount(ORE) == original)
	assert(inventory.release_drone_stock(claim))
	inventory.enable_isolated_drone_claims = false
	var port := mine.get_node("OutputPort") as ItemPortComponent
	port.inventory = buffer
	_take()
	assert(actor.carried == 0 and inventory.get_amount(ORE) == original)
	port.inventory = inventory
	assert(inventory.transfer_to(buffer, ORE, original) == original)
	_pass("N01", "reserved output and replaced port inventory rejected")
	_press(KEY_U)
	var stale: Dictionary = actor._request
	assert(not stale.is_empty() and actor.carried == 0)
	assert(buffer.transfer_to(inventory, ORE, 1) == 1 and inventory.transfer_to(buffer, ORE, 1) == 1)
	assert(await _wait(func() -> bool: return inventory.get_amount(ORE) == 1, "changed revision", 150))
	assert(actor.carried == 0 and actor._collect(stale, true) == 0)
	_press(KEY_U, false)
	assert(inventory.transfer_to(buffer, ORE, 1) == 1)
	_press(KEY_U)
	var old: Dictionary = actor._request
	_press(KEY_U, false)
	assert(await _wait(func() -> bool: return inventory.get_amount(ORE) == 1, "released key", 150))
	assert(actor.carried == 0 and actor._collect(old, true) == 0)
	_pass("N02", "stale revision and canceled next-yield request cannot debit")
	assert(inventory.transfer_to(buffer, ORE, 1) == 1)
	_press(KEY_U)
	var due: Dictionary = actor._request
	assert(await _wait(func() -> bool: return actor.carried == 1, "yield interception", 150))
	assert(inventory.get_amount(ORE) == 0 and actor._collect(due, true) == 0)
	assert(actor._cargo_valid() and actor.collected_ore == 1)
	_press(KEY_U, false)
	assert(buffer.transfer_to(inventory, ORE, buffer.get_total_amount()) > 0)
	_take()
	assert(actor.carried == mini(component.stored_units, 8))
	assert(actor.carried + inventory.get_amount(ORE) == component.stored_units)
	_pass("N03", "next yield transfers once and a partly occupied stack remains conserved")
	assert(await _walk(BEND) and await _walk(HOME))
	_transfer()
	assert(actor.carried == 0 and ledger.valid_ledger())
	# Negative fixture only. The real receiver accepts one ore, then
	# cannot take a second or start the two-input recipe.
	var receiver := await _machine(SM, MILL, true)
	var receiver_input := receiver.get_node("InputInventory") as InventoryComponent
	receiver_input.max_capacity = 1
	assert(is_instance_valid(await _live_order(BELT, LINK, false, 3)) and await _wait(_idle, "belt"))
	var belt := _at(BELT, LINK) as ConveyorSegment
	var cargo := belt.get_node("CargoInventory") as InventoryComponent
	assert(await _wait(func() -> bool: return cargo.get_amount(ORE) == 1 and receiver_input.get_amount(ORE) == 1, "belt load", 300))
	assert(await _walk(BEND) and await _walk(WEST))
	assert(actor._output(belt) == null)
	_take()
	assert(cargo.get_amount(ORE) == 1 and not ConveyorBuildingTransfer.try_load_into_belt(belt))
	assert(actor.collected_ore + cargo.get_amount(ORE) + inventory.get_amount(ORE) + receiver_input.get_amount(ORE) == component.stored_units)
	_pass("N04", "blocked belt retains owned ore against competing requests")
	return true

func _run() -> void:
	get_tree().create_timer(250).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == P4)
	var ok := await _checks()
	if ok:
		world.queue_free()
		await _frames(5)
		print("P4 VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
