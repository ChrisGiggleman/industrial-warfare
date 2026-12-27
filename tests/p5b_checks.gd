extends "res://tests/p5a1_queue.gd"

const REGION := "res://scenes/core/main_gameplay_p5b.tscn"
const SILO := preload("res://data/buildings/ammo_silo.tres")
const BIN_A := Vector3(4, 0, 1)
const BIN_B := Vector3(4, 0, 5)
var supply: Node

func _fresh() -> bool:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = load(REGION).instantiate()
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
	plans = world.get_node("ConstructionPlans")
	grid = world.get_node("Industry")
	assert(grid.budget.free == 12 and grid.budget.grants.is_empty())
	supply = world.get_node("RegionalSupply")
	assert(supply.radius == 6.0)
	return true

func _finish_queue() -> bool:
	_key(KEY_E, true)
	_key(KEY_E, true)
	_action(&"toggle_placement_mode")
	return await _wait(func() -> bool: return plans.pending.is_empty() and _idle(), "queue retirement", 16000)

func _draw(point: Vector3, amount: int) -> Dictionary:
	supply.probe.global_position = point
	return supply.redeem(supply.request(supply.probe, supply.receiver, amount))

func _silos() -> bool:
	assert(await _fresh())
	assert(plans.radius() == 12 and is_instance_valid(supply.probe))
	await _open(KEY_9, true)
	assert(await _put(BIN_A))
	_key(KEY_E)
	assert(await _wait(func() -> bool: return _snap().elapsed > 0.2 and grid.budget.build == 7, "powered Silo"))
	_target(BIN_A)
	_key(KEY_X)
	assert(await _wait(_idle, "Silo return"))
	assert(stock.get_amount(INGOT) == 15 and not ledger.has_claim() and _at(SILO, BIN_A) == null)
	_pass("B01", "powered cancellation returns three ingots")
	assert(await _put(BIN_A) and await _put(BIN_B))
	assert(await _finish_queue())
	assert(started.size() == 3 and stock.get_amount(INGOT) == 9)
	var completed := 0
	for job in started.values():
		if job.is_complete():
			assert(job._lifecycle.elapsed_seconds == 10.0)
			completed += 1
	assert(completed == 2 and grid.budget.free == 12)
	_pass("B02", "two queued Silos each spend three ingots and ten powered seconds")
	for point in [BIN_A, BIN_B]:
		var source := _at(SILO, point)
		var bin: InventoryComponent = supply._stock(source)
		assert(bin != null and bin.max_capacity == 16 and bin.get_total_amount() == 0)
		var port := source.get_node("InputPort") as ItemPortComponent
		assert(port.can_accept_item(AMMO) and not port.can_accept_item(INGOT) and not port.can_accept_item(ORE))
		assert(_draw(point, 1).status == &"unavailable" and supply.receiver.get_total_amount() == 0)
	_pass("B03", "empty regional stock and ammunition filter")
	return passes == 3

func _baseline() -> bool:
	assert(await _fresh())
	assert(plans.radius() == 4.5 and supply.probe == null and supply.receiver == null)
	await _open(KEY_9, true)
	assert(await _put(Vector3(-2, 0, 4)))
	_target(BIN_A)
	assert(not adapter.placement_is_valid and plans.preview_hint == "Outside power coverage")
	_pass("H01", "normal radius and no developer receiver")
	return passes == 1

func _run() -> void:
	get_tree().create_timer(1100).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == REGION)
	var ok := false
	match scene_file_path.get_file().get_basename():
		"p5b_silos": ok = await _silos()
		"p5b_baseline": ok = await _baseline()
	if ok:
		world.queue_free()
		await _frames(5)
		print("P5B VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
