extends RefCounted
## Use the actual opt-in launcher and bind the existing paid factory harness.
static func open(t) -> bool:
	var tree: SceneTree = t.get_tree()
	tree.current_scene = null
	if is_instance_valid(t.world):
		t.world.queue_free()
		await t._frames(5)
	tree.root.add_child(preload("res://scenes/core/expedition_candidate.tscn").instantiate())
	await t._frames(10)
	var w := tree.current_scene
	t.world = w
	t.authority = w.get_node("OrdinaryConstructionAuthority")
	t.adapter = w.get_node("WorldInteraction")
	t.driver = w.get_node("InteractiveConstructionDriver")
	t.stock = w.get_node("MainHub/InventoryComponent")
	t.ledger = w.get_node("ReservationVerification")
	t.actor = w.get_node("Commander")
	t.craft = w.get_node("HubCraft")
	t.generator = w.get_node("ConstructionStatus/Panel/Margin/Rows/Generator")
	t.defense = w.get_node("Defense")
	t.plans = w.get_node("ConstructionPlans")
	t.grid = w.get_node("Industry")
	t.supply = w.get_node("RegionalSupply")
	t.response = w.get_node("OrganizedResponse")
	t.op = t.response.progression
	t.hud = w.get_node("ThreatDisplay")
	assert(t._idle() and t.authority.u1b_context() and t.ledger.valid_ledger())
	assert(t.stock.get_amount(t.INGOT) == 15 and t.stock.get_total_amount() == 15 and t.stock.get_mutation_revision() == 1)
	assert(t.stock.has_method("begin_batch") and t.actor.carried == 0 and t.craft.batch == null)
	assert(t.grid.budget.free == 12 and t.grid.budget.grants.is_empty() and t.supply.radius == 6.0)
	assert(t.authority.opening_observer == t.op and t.op.snapshot().phase == 0)
	assert(t.driver._preparation_movement == null and not w.has_node("PrototypeMovingZombie"))
	assert(t.hud.owner_state == t.op and t.hud.watch.op == t.op and t.hud.watch._tracking)
	assert(t.hud.phase.text == "Organized activity low" and not t.hud.details.visible)
	assert(not t.driver._label.text.contains("Enemy phase") and not t.driver._label.text.contains("waiting for progression"))
	return true
