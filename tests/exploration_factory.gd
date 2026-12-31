extends "res://tests/organized_factory.gd"

var watch: Node
func _fresh() -> bool:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = preload("res://scripts/exploration_candidate.gd").create_world()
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
	defense = world.get_node("Defense")
	await _frames(8)
	assert(_idle() and authority.u1b_context() and ledger.valid_ledger(), str(_snap()))
	assert(stock.get_amount(INGOT) == 15 and stock.get_total_amount() == 15 and stock.get_mutation_revision() == 1)
	assert(stock.has_method("begin_batch") and actor.carried == 0 and craft.batch == null)
	plans = world.get_node("ConstructionPlans")
	grid = world.get_node("Industry")
	assert(grid.budget.free == 12 and grid.budget.grants.is_empty())
	supply = world.get_node("RegionalSupply")
	assert(supply.radius == 6.0)
	response = world.get_node("OrganizedResponse")
	op = response.progression
	assert(authority.opening_observer == op and op.snapshot().phase == 0)
	assert(driver._preparation_movement == null and not world.has_node("PrototypeMovingZombie"))
	watch = world.get_node("Exploration")
	return true



func _audit() -> void:
	super._audit()
	assert(watch._tracking and watch.commander == actor and watch.sight == "Out of range")
	assert(op.snapshot().first.kind == "receipt" and watch.entries == 0 and watch.rays == 0)
	assert(op.first_causes() == ["receipt"])
	print("EXPLORATION FACTORY ", [watch.entries,watch.rays,watch.sight])
