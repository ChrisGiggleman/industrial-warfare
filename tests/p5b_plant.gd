extends "res://tests/p5b_checks.gd"

const PRESS_A := Vector3(1.5, 0, 1.5)
const PRESS_B := Vector3(1.5, 0, 5.5)
const MID := Vector3(4, 0, 3)
var feeds: Array[ProducerComponent] = []
var measuring := false

func _rounds() -> int:
	var total := 0
	for bin in world.find_children("*", "", true, false):
		if bin is InventoryComponent:
			total += bin.get_amount(AMMO)
	return total

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if measuring and is_instance_valid(world) and not world.is_queued_for_deletion():
		var remaining := 0
		for press in feeds:
			remaining += press.input_inventory.get_amount(INGOT)
		assert(_rounds() == 4 * (10 - remaining), str([remaining, _rounds()]))

func _start_line() -> bool:
	assert(await _fresh())
	_supply(4)
	await _open(KEY_1, true, 3)
	assert(await _put(MINE))
	await _open(KEY_4, true)
	assert(await _put(MILL))
	await _open(KEY_5, true, 3)
	assert(await _put(LINK))
	await _open(KEY_8, true)
	assert(await _put(PRESS_A) and await _put(PRESS_B))
	await _open(KEY_9, true)
	assert(await _put(BIN_B) and await _put(BIN_A))
	await _open(KEY_5, true, 3)
	assert(await _put(Vector3(3, 0, 1)) and await _put(Vector3(3, 0, 5)))
	for x in [-2, -1, 0]:
		assert(await _put(Vector3(x, 0, 1)))
	var ordered := [MINE, MILL, LINK, PRESS_A, PRESS_B, BIN_B, BIN_A, Vector3(3, 0, 1), Vector3(3, 0, 5)]
	for i in ordered.size():
		assert(plans.pending[i].pose.origin.is_equal_approx(ordered[i]))
	for point in ordered.slice(0, 3):
		_target(point)
		_key(KEY_E)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return plans.pending.size() == 9 and _idle(), "opening queue", 7200))
	assert(stock.get_total_amount() == 7)
	var mill := _at(SM, MILL).get_node("ProducerComponent") as ProducerComponent
	for trip in 2:
		assert(await _wait(func() -> bool: return mill.output_inventory.get_amount(INGOT) >= 8, "eight physical ingots", 2400))
		assert(await _north())
		_take()
		assert(actor.ingot_cargo and actor.carried == 8 and await _home())
		_transfer()
	assert(stock.get_amount(INGOT) == 23 and stock.get_total_amount() == 23)
	_pass("F01", "two real pickup and deposit trips fund expansion")
	await _open(KEY_9, true)
	for point in ordered.slice(3):
		_target(point)
		_key(KEY_E)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return plans.pending.size() == 3 and _idle(), "manufacturing queue", 16000))
	assert(plans.pending.size() == 3)
	assert(stock.get_amount(INGOT) == 5 and started.size() == 9)
	for point in [PRESS_A, PRESS_B]:
		feeds.append(_at(PRESS, point).get_node("ProducerComponent"))
	for point in [BIN_A, BIN_B]:
		var belt := _at(BELT, point - Vector3.RIGHT) as ConveyorSegment
		assert(belt.output_building_port == _at(SILO, point).get_node("InputPort") and belt.input_building_port != null)
	assert(_rounds() == 0)
	_pass("F02", "two paid Press and Silo pairs with physical belt endpoints")
	# Fixed fixture batch from real smelting, to audit every round exactly.
	assert(mill.output_inventory.transfer_to(feeds[0].input_inventory, INGOT, 6) == 6)
	assert(mill.output_inventory.transfer_to(feeds[1].input_inventory, INGOT, 4) == 4)
	measuring = true
	assert(await _wait(func() -> bool: return feeds[0].production_progress > 0.6, "Press grant", 240))
	assert(feeds[0].get_instance_id() in grid.budget.grants)
	generator.pressed.emit()
	await _frames(4)
	var frozen := feeds[0].production_progress
	await _frames(10)
	assert(grid.budget.supply == 0 and frozen == feeds[0].production_progress and _rounds() == 0)
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return _rounds() == 40, "manufactured ammunition", 1800))
	_pass("F03", "paused Press resumes and ten smelted ingots produce forty rounds")
	return true

func _regions() -> bool:
	var a := _at(SILO, BIN_A)
	var b := _at(SILO, BIN_B)
	var left: InventoryComponent = supply._stock(a)
	var right: InventoryComponent = supply._stock(b)
	var buffer := _at(BELT, BIN_A - Vector3.RIGHT).get_node("CargoInventory") as InventoryComponent
	assert(await _wait(func() -> bool: return left.is_full() and right.is_full() and buffer.is_full(), "both exactly full", 1400))
	await _frames(24)
	assert(left.get_amount(AMMO) == 16 and right.get_amount(AMMO) == 16 and buffer.get_amount(AMMO) == 1)
	assert(feeds[0].output_inventory.get_amount(AMMO) == 7 and not a.get_node("InputPort").can_accept_item(AMMO))
	_pass("F04", "backpressure leaves sixteen per Silo, one in transit and seven upstream")
	generator.pressed.emit()
	await _frames(5)
	assert(grid.budget.supply == 0 and _rounds() == 40)
	assert(supply.candidates(MID).size() == 2 and supply.candidates(MID)[0].source == b)
	assert(supply.candidates(BIN_A)[0].source == a)
	assert(supply.candidates(BIN_A + Vector3.RIGHT * 6).size() == 1)
	assert(_draw(BIN_A + Vector3.RIGHT * 6.01, 1).status == &"unavailable")
	assert(_draw(BIN_A + Vector3.RIGHT * 6, 1).moved == 1)
	assert(left.get_amount(AMMO) == 15 and right.get_amount(AMMO) == 16)
	assert(await _wait(func() -> bool: return left.is_full() and buffer.is_full(), "passive refill", 180))
	_pass("F05", "independent six-unit inclusive regions and passive recovery during outage")
	supply.probe.global_position = MID
	var old: RefCounted = supply.request(supply.probe, supply.receiver, 1)
	await _frames(2)
	assert(supply.redeem(old).status == &"stale")
	var ticket: RefCounted = supply.request(supply.probe, supply.receiver, 20)
	var rival: RefCounted = supply.request(supply.probe, supply.receiver, 20)
	assert(supply.redeem(ticket).moved == 16 and right.get_total_amount() == 0 and left.is_full())
	assert(supply.redeem(ticket).status == &"stale" and supply.redeem(rival).status == &"stale")
	assert(_draw(BIN_B, 1).moved == 1 and left.get_amount(AMMO) == 15)
	assert(_rounds() == 40 and supply.receiver.get_amount(AMMO) == 18)
	_pass("F06", "stable placement tie, partial single-source draw, empty fallback and replay rejection")
	# Refill B with a fresh paid manufacturing cycle.
	# A fresh metered batch is needed to leave two stocked sources at loss.
	measuring = false
	generator.pressed.emit()
	await _frames(5)
	var mill := _at(SM, MILL).get_node("ProducerComponent") as ProducerComponent
	assert(mill.output_inventory.transfer_to(feeds[1].input_inventory, INGOT, 1) == 1)
	assert(await _wait(func() -> bool: return right.get_amount(AMMO) == 4 and left.is_full(), "overlap restored", 480))
	assert(_rounds() == 44)
	supply.probe.global_position = BIN_B
	assert(supply.request(b, right, 1) == null)
	var exact: RefCounted = supply.request(supply.probe, supply.receiver, 5, false)
	assert(supply.redeem(exact).moved == 5 and right.get_amount(AMMO) == 4 and left.get_amount(AMMO) == 11)
	var pending: RefCounted = supply.request(supply.probe, supply.receiver, 1)
	var health := b.get_node("BuildingHealthComponent") as BuildingHealthComponent
	assert(health.take_damage(health.max_health) > 0 and b.is_queued_for_deletion())
	assert(supply.redeem(pending).moved == 1 and left.get_amount(AMMO) == 10)
	await _frames(5)
	var salvage := 0
	for child in world.get_children():
		if child is WorldSalvageCache:
			salvage += child.inventory.get_amount(AMMO)
	assert(salvage == 4 and _rounds() == 44 and supply.receiver.get_amount(AMMO) == 24)
	assert(authority.i2c_history_snapshot().valid and not authority._quarantined)
	_pass("F07", "destruction preserves four salvage rounds and reselects live alternate")
	await _open(KEY_5, true, 3)
	assert(await _finish_queue())
	assert(stock.get_amount(INGOT) == 2)
	assert(await _wait(func() -> bool: return _rounds() >= 48, "continuous conveyor feed", 900))
	_pass("F08", "three ingot belts complete continuous ore to ammunition line")
	return true

func _run() -> void:
	get_tree().create_timer(1150).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == REGION)
	var ok: bool = await _start_line() and await _regions() and passes == 8
	if ok:
		world.queue_free()
		await _frames(5)
		print("P5B VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
