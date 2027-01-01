extends "res://tests/perimeter_checks.gd"

const LINK_A := Vector3(1,0,4)
const LINK_B := Vector3(6,0,4)
const ARRAY_AT := Vector3(6,0,6)
const DOOR := Vector3(6,0,3)
var net: Node
var expansion_frames: Array[int] = []
var stamp := 0

func _fresh() -> bool:
	if not await preload("res://tests/electric_fixture.gd").open(self):
		return false
	watch = hud.watch
	f = world.get_node("Perimeter")
	pen = f.tool
	net = world.get_node("Distribution")
	return true

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if not is_instance_valid(net) or not is_instance_valid(world) or world.is_queued_for_deletion():
		return
	for c in net.circuits.values():
		assert(c.free >= 0 and c.served <= c.supply and c.served+c.free == c.supply)

func _process(_delta: float) -> void:
	var now := Time.get_ticks_usec()
	if stamp:
		expansion_frames.append(now-stamp)
	stamp = now

func _choose(solar := false) -> void:
	if not adapter.placement_mode_active:
		_action(&"toggle_placement_mode")
	_press_tool(KEY_PERIOD if solar else KEY_COMMA)
	await _frames(5)
	assert(adapter._get_selected_building_definition() == (net.PANEL if solar else net.POLE))

func _put_node(at: Vector3, solar := false) -> bool:
	await _choose(solar)
	assert(await _settled(at))
	print("PREVIEW ",[at,adapter.placement_feedback,adapter.placement_is_valid])
	return await _stable_put(at)

func _check() -> void:
	assert(await _fresh())
	get_window().grab_focus()
	assert(net.circuits.size() == 1 and net.circuits[0].supply == 12 and plans.radius() == 9)
	assert(not plans.preview(net.POLE,Transform3D(Basis.IDENTITY,LINK_B)))
	assert(await _put_node(LINK_A))
	assert(not plans.preview(net.POLE,Transform3D(Basis.IDENTITY,LINK_B)) and net.members.is_empty())
	_pass("EL01","station boot and unfinished relay isolation")
	_key(KEY_E)
	assert(await _wait(func(): return _snap().elapsed > 0.1,"paid relay",1100))
	assert(net.members.is_empty() and grid.budget.build == 7)
	assert(await _settled(LINK_A))
	_key(KEY_X)
	assert(await _wait(_idle,"relay recovery",950))
	assert(stock.get_amount(INGOT) == 15 and not ledger.has_claim())
	_pass("EL02","cancel returns actual ingot")
	assert(await _put_node(LINK_A))
	assert(await _finish_queue())
	print("RELAY ",[net.members.size(),net.links.size(),stock.get_total_amount()])
	assert(net.links.size() == 1 and net.circuits[0].supply == 12 and stock.get_amount(INGOT) == 14)
	assert(net.covered(Rect2(Vector2(5.5,3.5),Vector2.ONE)))
	_pass("EL03","paid relay extends construction without generation")
	assert(await _put_node(LINK_B))
	assert(await _finish_queue())
	assert(net.links.size() == 2 and net.circuits.size() == 1)
	assert(not net.covered(Rect2(Vector2(7.5,3.5),Vector2.ONE)))
	assert(not net.reachable(Rect2(Vector2(7.5,3.5),Vector2.ONE)))
	_pass("EL04","second pole and finite station reach")
	assert(await _put_node(ARRAY_AT,true))
	_key(KEY_E)
	assert(await _wait(func(): return _snap().elapsed > 0.15,"solar work",1250))
	assert(grid.budget.supply == 12 and net.members.size() == 2)
	_action(&"toggle_placement_mode")
	assert(await _wait(_idle,"solar retirement",1400))
	assert(net.links.size() == 4 and net.circuits[0].supply == 20 and stock.get_amount(INGOT) == 9)
	assert(op.snapshot().events == 0)
	_pass("EL05","daylight solar cycle contributes once after completion")
	var panel := _at(net.PANEL,ARRAY_AT)
	await _place_actor(Vector3(6,0,7))
	_press_tool(KEY_I)
	await _frames(4)
	assert(grid.budget.supply == 12)
	_press_tool(KEY_I)
	await _frames(4)
	assert(grid.budget.supply == 20)
	panel.get_node("BuildingHealthComponent").take_damage(15)
	await _frames(4)
	assert(grid.budget.supply == 18)
	net.sun.light_energy = 0
	await _frames(4)
	assert(grid.budget.supply == 12)
	net.sun.light_energy = 1
	await _frames(4)
	assert(grid.budget.supply == 18)
	_pass("EL06","manual disable darkness and damage derating")
	await _place_actor(HOME)
	await _stroke([DOOR],true)
	assert(await _finish_queue())
	assert(f.pieces.has(DOOR))
	var gate: Node3D = f.pieces[DOOR]
	var bridge := _at(net.POLE,LINK_A)
	bridge.get_node("BuildingHealthComponent").take_damage(30)
	await _frames(9)
	var island: int = net.consumer(gate)
	assert(island != 0 and net.circuits.size() == 2 and net.circuits[island].supply == 6 and net.circuits[0].supply == 12)
	assert(not net.covered(Rect2(Vector2(5.5,3.5),Vector2.ONE)))
	_pass("EL07","bridge destruction and independent supply")
	await _place_actor(Vector3(6,0,2))
	await _frames(6)
	assert(grid.budget.gates == 1 and net.circuits[island].free == 5 and net.circuits[0].free == 12)
	await _frames(55)
	assert(f.is_open(gate))
	net.sun.light_energy = 0
	await _frames(4)
	assert(f.command(gate,2))
	await _frames(10)
	assert(f.is_open(gate) and grid.budget.gates == 0)
	assert(f.command(gate,3,false))
	await _frames(195)
	assert(not f.is_open(gate))
	_pass("EL08","island gate cannot borrow Hub power and closes by hand")
	await _place_actor(HOME)
	assert(await _put_node(Vector3(1,0,3)))
	assert(await _finish_queue())
	assert(net.circuits.size() == 1 and net.consumer(gate) == 0 and grid.budget.supply == 12)
	net.sun.light_energy = 1
	await _frames(4)
	assert(grid.budget.supply == 18 and ledger.valid_ledger() and stock.get_amount(INGOT) == 6)
	_pass("EL09","paid alternate link restores a single grid")
	await _choose()
	assert(net.overlay.visible and net.overlay.rings.size() == 4)
	_press_tool(KEY_O)
	await _frames(4)
	assert(not net.overlay.visible)
	_press_tool(KEY_O)
	await _frames(4)
	assert(net.overlay.visible)
	var count: int = net.builds
	await _frames(90)
	assert(net.builds == count)
	_pass("EL10","overlay source count toggle and stable topology")

	# A second panel in overlapping coverage still contributes exactly once.
	var extra := Vector3(-2,0,5)
	assert(await _put_node(extra,true))
	assert(await _finish_queue())
	assert(net.circuits.size() == 1 and grid.budget.supply == 26 and grid.budget.free == 26)
	assert(op.snapshot().phase == 0 and op.snapshot().events == 0)
	_pass("EL11","two generators aggregate once and never qualify the opening")
	var other := _at(net.PANEL,extra)
	await _choose()
	_action(&"demolish_selected")
	assert(adapter.demolition_mode_active and adapter._handle_guarded_player_demolition(other))
	await _frames(8)
	assert(not is_instance_valid(other) and grid.budget.supply == 18)
	panel.get_node("BuildingHealthComponent").take_damage(45)
	await _frames(8)
	assert(not is_instance_valid(panel) and grid.budget.supply == 12 and stock.get_amount(INGOT) == 2)
	assert(ledger.valid_ledger() and not authority._quarantined)
	_pass("EL12","guarded dismantling and generator destruction remove supply")

func _run() -> void:
	get_tree().create_timer(245).timeout.connect(func(): get_tree().quit(2))
	await _check()
	if passes != 12:
		get_tree().quit(2)
		return
	expansion_frames.sort()
	print("GRID US ",[net.builds,net.topology_us,net.ticks,net.settle_us,net.settle_max,expansion_frames.size(),expansion_frames.back()])
	world.queue_free()
	await _frames(5)
	print("ELECTRIC VERIFIED 12")
	get_tree().quit()
