extends "res://tests/electric_checks.gd"
var life: Node

func _fresh() -> bool:
	if not await preload("res://tests/survival_fixture.gd").open(self):
		return false
	watch = hud.watch
	f = world.get_node("Perimeter")
	pen = f.tool
	net = world.get_node("Distribution")
	life = world.get_node("Survival")
	return true

# Include the new residual load in every settled-frame conservation audit.
func _physics_process(_delta: float) -> void:
	if not is_instance_valid(f) or not is_instance_valid(grid) or world.is_queued_for_deletion():
		return
	var b: Dictionary = grid.budget
	if not b.has("gates"):
		return
	assert(b.free + b.build + b.craft + b.firing + b.grants.size()*2 + b.gates + b.charging == b.supply)
	assert(ledger.valid_ledger() and not authority._quarantined)
	for c in net.circuits.values():
		assert(c.free >= 0 and c.served + c.free == c.supply)

func _check() -> void:
	assert(await _fresh())
	assert(life.refit(life.SLOT,life.TOOL,false))
	assert(not life.refit(life.SLOT,life.TOOL,false) and not life.refit(&"cargo",life.TOOL,true))
	assert(life.refit(life.SLOT,life.TOOL,true) and life.pack.is_empty() and life.capacity() == 100)
	_pass("SA01","exclusive refit and permanent cell")
	life.energy = 0
	await _frames(5)
	assert(life.energy > 0 and grid.budget.charging == 1 and grid.budget.free == 11)
	await _place_actor(Vector3(-9,0,-8))
	life.energy = 0
	var start: Vector3 = actor.position
	await _travel(Vector3.RIGHT,0.3)
	assert(life.energy == 0 and actor.position != start and life.hp.current_health == life.hull)
	_pass("SA02","finite local recharge and unpowered travel")
	await _place_actor(Vector3(-6,0,-5))
	_action(&"toggle_placement_mode")
	assert(await _wait(func(): return life.hp.current_health == 30,"observer melee",160))
	await _frames(5)
	assert(actor._rig.warning.visible and adapter.placement_mode_active and watch.sight == "Confirmed")
	_pass("SA03","confirmed hostile melee and warning")
	var deadline: float = op.snapshot().deadline
	assert(await _wait(func(): return life.down,"defeat",250))
	await _frames(3)
	_action(&"toggle_placement_mode")
	life.defeat()
	assert(not actor.available() and not adapter.placement_mode_active and not actor._rig.building and life.defeats == 1)
	assert(life.hp.take_damage(10) == 0 and op.snapshot().deadline == deadline and life.installed.size() == 1)
	_pass("SA04","single defeat locks controls and preserves deadline")

func _run() -> void:
	get_tree().create_timer(35).timeout.connect(func(): get_tree().quit(2))
	await _check()
	if passes != 4:
		get_tree().quit(2)
		return
	world.queue_free()
	await _frames(5)
	print("SURVIVAL VERIFIED 4")
	get_tree().quit()
