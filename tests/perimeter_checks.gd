extends "res://tests/expedition_factory.gd"

var f: Node
var pen: Node
var flying := {}
var used := false

func _fresh() -> bool:
	if not await preload("res://tests/fortified_fixture.gd").open(self):
		return false
	watch = hud.watch
	f = world.get_node("Perimeter")
	pen = f.tool
	return true

func _physics_process(_delta: float) -> void:
	if not is_instance_valid(f) or not is_instance_valid(grid) or world.is_queued_for_deletion():
		return
	var budget: Dictionary = grid.budget
	if not budget.has("gates"):
		return
	assert(budget.free + budget.build + budget.craft + budget.firing + budget.grants.size()*2 + budget.gates == budget.supply)
	assert(ledger.valid_ledger() and not authority._quarantined)
	used = used or budget.gates > 0
	for drone in [world.get_node("ConstructionDrone"),world.get_node("LogisticsDrone")]:
		for pos: Vector3 in f.pieces:
			if Vector2(drone.position.x-pos.x,drone.position.z-pos.z).length() < 0.48:
				flying[drone.name] = true

func _press_tool(code: Key) -> void:
	var e := InputEventKey.new()
	e.pressed = true
	e.physical_keycode = code
	e.keycode = code
	get_viewport().push_input(e,true)
	e.pressed = false
	get_viewport().push_input(e,true)

func _mouse(point: Vector3, pressed: bool) -> void:
	var e := InputEventMouseButton.new()
	e.pressed = pressed
	e.button_index = MOUSE_BUTTON_LEFT
	e.position = (adapter.camera as Camera3D).unproject_position(point)
	get_viewport().push_input(e,true)

func _stroke(points: Array, gate := false) -> void:
	if not adapter.placement_mode_active:
		_action(&"toggle_placement_mode")
	_press_tool(KEY_BRACKETRIGHT if gate else KEY_BRACKETLEFT)
	await _frames(4)
	assert(pen.chosen() == (f.GATE if gate else f.WALL))
	assert(await _settled(points[0]))
	_mouse(points[0],true)
	for point: Vector3 in points:
		var e := InputEventMouseMotion.new()
		e.position = (adapter.camera as Camera3D).unproject_position(point)
		e.button_mask = MOUSE_BUTTON_MASK_LEFT
		get_viewport().push_input(e,true)
	await _frames(3)
	print("STROKE ",[pen.cells,pen.note])
	_mouse(points.back(),false)
	await _frames(4)
	print("PLANS ",[plans.pending.size(),pen.note,pen.pending])

func _place_actor(point: Vector3) -> void:
	actor.position = point
	await _frames(4)

func _travel(dir: Vector3, length: float) -> void:
	await get_tree().physics_frame
	actor.walk(dir,length / actor.speed)
	await _frames(3)

func _perimeter_build() -> void:
	assert(await _fresh())
	get_window().grab_focus()
	var a := Vector3(-4,0,1)
	var b := Vector3(-3,0,1)
	var c := Vector3(-2,0,1)
	await _stroke([a])
	assert(plans.pending.size() == 1 and stock.get_amount(INGOT) == 15)
	_pass("B01","wall catalog and unfunded single plan")
	await _stroke([c,c+Vector3.RIGHT,c+Vector3.RIGHT+Vector3.FORWARD])
	assert(plans.pending.size() == 4 and f.connections[c+Vector3.RIGHT] == 2)
	_pass("B02","continuous run and corner")
	await _stroke([a,b,c])
	assert(plans.pending.size() == 4 and pen.pending == [b])
	_press_tool(KEY_ENTER)
	await _frames(4)
	assert(plans.pending.size() == 5 and f.connections[b] == 2)
	assert(await _stable_key(b,KEY_X))
	assert(await _stable_key(c+Vector3.RIGHT+Vector3.FORWARD,KEY_X))
	assert(await _stable_key(c+Vector3.RIGHT,KEY_X))
	assert(plans.pending.size() == 2)
	_pass("B03","partial confirmation and independent cancellation")
	await _stroke([b],true)
	assert(plans.pending.size() == 3 and f.connections[b] == 2)
	_action(&"toggle_placement_mode")
	await _place_actor(Vector3(-4,0,2))
	await _travel(Vector3.FORWARD,2.0)
	assert(actor.position.z < 0.5)
	await _place_actor(HOME)
	_pass("B04","blueprints passable and gate linked")
	await _open(KEY_8,true)
	var extra := Vector3(-2,0,0)
	await _stroke([extra])
	assert(await _stable_key(a,KEY_E))
	assert(await _stable_key(extra,KEY_E))
	assert(await _wait(func(): return ledger.freight.away(INGOT) == 1,"in transit",450))
	assert(await _stable_key(extra,KEY_X))
	assert(await _wait(func(): return ledger.freight.records.is_empty(),"physical return",850))
	assert(ledger.valid_ledger() and not f.pieces.has(extra))
	_pass("B05","loaded cancellation physically recovered")
	_action(&"toggle_placement_mode")
	assert(await _wait(func(): return f.pieces.has(a) and _idle(),"one paid wall",1650))
	assert(stock.get_amount(INGOT) == 14 and f.connections[a] == 1 and plans.pending.size() == 2)
	_pass("B06","physical wall payment and mixed plan connection")
	await _open(KEY_8,true)
	assert(await _finish_queue())
	assert(f.pieces.size() == 3 and stock.get_amount(INGOT) == 11 and op.snapshot().current == 0 and op.snapshot().phase == 0)
	assert(grid.budget.gates == 0 and grid.budget.free == 12)
	_pass("B07","gate and wall custody, passive power and safe progression")

	var sight_origin: Vector3 = watch.observer.position
	await _place_actor(Vector3(-4,0,2))
	watch.observer.position = Vector3(-4,0,0)
	await _frames(5)
	assert(watch.sight == "Obstructed" and not watch._clear())
	watch.observer.position = sight_origin
	await _place_actor(HOME)
	_pass("B08","solid wall interrupts hostile sight")

func _gates_live() -> void:
	var gate: Node3D = f.pieces[Vector3(-3,0,1)]
	var state: Dictionary = f.gates[gate]
	await _place_actor(Vector3(-4,0,2))
	await _travel(Vector3.FORWARD,2)
	assert(actor.position.z > 1.7)
	await _place_actor(Vector3(-3,0,2.3))
	assert(await _wait(func(): return f.is_open(gate),"auto",90))
	assert(used and state.power <= 1)
	await _travel(Vector3.FORWARD,1.3)
	assert(actor.position.z < 1.1)
	_pass("B09","solid wall and powered automatic passage")
	_press_tool(KEY_J)
	assert(state.mode == 1)
	_press_tool(KEY_J)
	await _frames(12)
	assert(state.mode == 2 and state.status == "Occupied" and f.is_open(gate))
	await _travel(Vector3.FORWARD,1.3)
	await _frames(55)
	assert(not f.is_open(gate) and state.progress == 0 and state.power == 0)
	await _travel(Vector3.BACK,2)
	assert(actor.position.z < 0.25)
	_pass("B10","locked gate waits for occupant and blocks movement")
	_press_tool(KEY_K)
	await _frames(14)
	assert(state.mode == 3 and state.progress > 0 and state.progress < 1)
	generator.pressed.emit()
	await _frames(5)
	assert(grid.budget.supply == 0 and state.power == 0)
	var held: float = state.progress
	await _frames(12)
	assert(state.progress == held)
	assert(f.command(gate,3,true))
	await _frames(65)
	assert(not f.is_open(gate))
	await _frames(140)
	assert(f.is_open(gate) and op.snapshot().phase == 0)
	_pass("B11","unpowered hand crank opens without a grant")
	await _travel(Vector3.FORWARD,0.45)
	assert(f.command(gate,2))
	await _frames(28)
	assert(f.is_open(gate) and state.status == "No power")
	generator.pressed.emit()
	await _frames(70)
	assert(state.progress == 0 and grid.budget.free == 12)
	_pass("B12","power loss retention and powered restoration")

func _ring_test() -> void:
	var gate: Node3D = f.pieces[Vector3(-3,0,1)]
	await _place_actor(HOME)
	_supply(2)
	var post := Vector3(-3,0,0)
	await _open(KEY_0,true)
	assert(await _settled(post))
	print("POST ",[adapter.placement_feedback,adapter.placement_is_valid,plans.preview(GUN,adapter.placement_ghost.global_transform),plans.preview_hint])
	assert(await _stable_put(post))
	await _stroke([Vector3(-4,0,0),Vector3(-4,0,-1),Vector3(-2,0,-1),Vector3(-2,0,0)])
	assert(plans.pending.size() == 6)
	assert(await _finish_queue())
	print("RING ",[f.pieces.size(),stock.get_total_amount(),flying])
	assert(f.pieces.size() == 8 and stock.get_total_amount() == 0 and flying.size() == 2)
	assert(op.snapshot().phase == 0 and op.snapshot().events == 0)
	_pass("B13","closed paid perimeter and drone overflight")
	var gun := _at(GUN,post)
	var original: Vector3 = watch.observer.position
	watch.observer.position = Vector3(2,0,0)
	await _frames(3)
	assert(defense.target_for(gun) == null)
	watch.observer.position = original
	await _frames(3)
	assert(defense.target_for(gun) == watch.observer)
	# The starter observer remains a legitimate turret target behind walls.
	var mag := gun.get_node("AmmunitionInventory") as InventoryComponent
	assert(mag.add_item(AMMO,3) == 3)
	assert(await _wait(func(): return defense.kills == 1,"through wall",300))
	assert(defense.shots == 3 and mag.get_total_amount() == 0)
	_pass("B14","terrain blocks fire and friendly walls permit physical turret fire")
	await _place_actor(Vector3(-3,0,2))
	assert(f.command(gate,1))
	await _place_actor(HOME)
	await _frames(60)
	assert(f.is_open(gate))
	var scout := preload("res://scenes/enemies/prototype_moving_zombie.tscn").instantiate() as Node3D
	scout.name = "PrototypeMovingZombie"
	scout.position = Vector3(-3,0,-3)
	world.add_child(scout)
	assert(await _wait(func(): return scout.position.distance_to(gate.position) < 0.2,"detour",420))
	print("DOORWAY ",scout.position)
	assert(f.occupied(gate.position))
	assert(scout.get_node("MovementComponent").current_target == gun and scout.get_node("MeleeComponent").attacks_landed == 0)
	await _place_actor(Vector3(-3,0,2.3))
	assert(f.command(gate,2))
	await _frames(5)
	assert(f.is_open(gate) and f.gates[gate].status == "Occupied")
	scout.queue_free()
	await _frames(60)
	assert(not f.is_open(gate))
	await _place_actor(HOME)
	_pass("B15","longer open route preferred and hostile occupancy protected")
	var previous: int = f.router.builds

	var enemy := preload("res://scenes/enemies/prototype_moving_zombie.tscn").instantiate() as Node3D
	enemy.name = "PrototypeMovingZombie"
	enemy.position = Vector3(-3,0,3)
	world.add_child(enemy)
	var ai: Node = enemy.get_node("MovementComponent")
	var melee: Node = enemy.get_node("MeleeComponent")
	assert(await _wait(func(): return melee.attacks_landed == 1,"attack blocking gate",160))
	assert(ai.current_target == gate and enemy.position.z > 1.5 and gate.get_node("BuildingHealthComponent").total_damage_taken == 10)
	assert(f.router.builds == previous+1)
	_pass("B16","closed ring forces barrier melee and damage")
	assert(await _wait(func(): return not f.pieces.has(Vector3(-3,0,1)),"breach",540))
	assert(await _wait(func(): return enemy.position.z <= 1.1,"through breach",120))
	assert(ai.current_target == gun and not f.debris.is_empty() and op.snapshot().phase == 0)
	enemy.queue_free()
	await _frames(4)
	assert(ledger.valid_ledger() and not authority._quarantined)
	_pass("B17","gate destruction, passable breach and salvage custody")

	var segment: Node3D = f.pieces[Vector3(-4,0,1)]
	var hp := segment.get_node("BuildingHealthComponent") as BuildingHealthComponent
	hp.take_damage(30)
	await _frames(4)
	assert(segment.get_node("Integrity").text.contains("10/40"))
	await _place_actor(Vector3(-4,0,2))
	await _travel(Vector3.FORWARD,2)
	assert(actor.position.z > 1.5)
	hp.take_damage(10)
	await _frames(8)
	assert(not is_instance_valid(segment) and f.debris.has(Vector3(-4,0,1)))
	# The northern neighbor remains solid. Cross east through both breaches.
	await _place_actor(Vector3(-5,0,1))
	await _travel(Vector3.RIGHT,2)
	print("CROSSED ",[actor.position,ledger.valid_ledger(),stock.get_total_amount()])
	assert(actor.position.x > -3.4 and ledger.valid_ledger() and stock.get_total_amount() == 0)
	_pass("B18","damaged wall remains solid until passable destruction")

func _run() -> void:
	get_tree().create_timer(210).timeout.connect(func(): get_tree().quit(2))
	await _perimeter_build()
	if passes != 8:
		get_tree().quit(2)
		return
	await _gates_live()
	if passes != 12:
		get_tree().quit(2)
		return
	await _ring_test()
	if passes != 18:
		get_tree().quit(2)
		return
	world.queue_free()
	await _frames(5)
	print("PERIMETER VERIFIED 18")
	get_tree().quit()
