extends "res://tests/organized_factory.gd"
## Timing and missing-actor fixtures use isolated facts. Industrial checks
## below use real paid jobs and machine commits, never synthetic completions.
const RESPONSE := preload("res://scripts/organized_response.gd")
const OWNER := preload("res://scripts/opening_progression.gd")

func _physics_process(_delta: float) -> void:
	if is_instance_valid(world) and is_instance_valid(grid) and not world.is_queued_for_deletion():
		assert(ledger.valid_ledger() and not authority._quarantined)
		assert(grid.budget.firing == 0 and defense.shots == 0)

func _close_world() -> void:
	get_tree().current_scene = null
	world.queue_free()
	await _frames(6)

func _gates() -> void:
	var launcher := preload("res://scenes/core/opening_candidate.tscn").instantiate()
	get_tree().root.add_child(launcher)
	await _frames(10)
	world = get_tree().current_scene
	assert(world.scene_file_path == DEFENDED)
	response = world.get_node("OrganizedResponse")
	op = response.progression
	driver = world.get_node("InteractiveConstructionDriver")
	assert(world.get_node("OrdinaryConstructionAuthority").u1b_context())
	assert(world.get_node("ReservationVerification").valid_ledger())
	op.advance(180)
	await _frames(6)
	assert(op.snapshot().phase == 0 and not world.has_node("PrototypeMovingZombie"))
	assert(driver._label.text.contains("waiting for progression") and not driver._label.text.contains("Enemy phase"))
	var session: String = op.snapshot().session
	assert(op._record("silo",1) and op._record("receipt",1,1))
	var due: float = op.snapshot().deadline
	assert(not op._record("receipt",1,1) and op._record("receipt",1,2))
	assert(op.snapshot().deadline == due)
	await _frames(3)
	assert(driver._label.text.contains("Preparation:"))
	var now: float = op.snapshot().time
	get_tree().paused = true
	await get_tree().create_timer(0.4,true,false,true).timeout
	assert(op.snapshot().time == now)
	get_tree().paused = false
	var detached = OWNER.restore(op.capture())
	await _frames(8)
	assert(detached.snapshot().time == now and op.snapshot().time > now)
	detached.free()
	_pass("OC01","launcher, idle beyond legacy delay, pause and detached time")
	op.advance(due - op.snapshot().time - 0.1)
	assert(not world.has_node("PrototypeMovingZombie"))
	await _frames(14)
	assert(op.snapshot().phase == 2 and response.release_count == 1)
	var mover: Node = response.released.get_node("MovementComponent")
	assert(mover.current_target == null and mover.movement_status == "No Target")
	assert(driver._label.text.contains("Organized response active"))
	var hp := response.released.get_node("HealthComponent") as CombatHealthComponent
	assert(hp.take_damage(30) == 30)
	response.released.queue_free()
	await _frames(4)
	op.advance(200)
	response._activate(op.snapshot().activation,due)
	assert(op.snapshot().phase == 2 and response.release_count == 1 and not world.has_node("PrototypeMovingZombie"))
	_pass("OC02","targetless release once and no replacement after death")
	await _close_world()
	for missing in ["PrototypeMovingZombie/MovementComponent","PrototypeMovingZombie"]:
		world = load(DEFENDED).instantiate()
		world.get_node(missing).free()
		response = RESPONSE.new()
		response.install(world)
		get_tree().root.add_child(world)
		get_tree().current_scene = world
		await _frames(6)
		op = response.progression
		assert(op.snapshot().session != session and op.snapshot().events == 0 and op.snapshot().phase == 0)
		assert(op._record("smelter",1) and op._record("output",1,1,40))
		op.advance(121)
		await _frames(4)
		assert(op.snapshot().phase == 2 and response.unavailable and response.release_count == 0)
		assert(response.status_text().contains("unavailable") and not world.has_node("PrototypeMovingZombie"))
		await _close_world()
	_pass("OC03","new sessions, missing movement and missing actor fail closed")

func _mill() -> ProducerComponent:
	assert(await _fresh())
	get_window().grab_focus()
	_supply(2)
	await _open(KEY_4,true)
	assert(await _stable_put(MILL) and await _finish_queue())
	assert(op.snapshot().current == 1 and op.snapshot().phase == 0)
	return _at(SM,MILL).get_node("ProducerComponent")

func _output_path() -> void:
	var mill := await _mill()
	# A distinct, fixture-only local enemy can attack while the response waits.
	var local := RESPONSE.ZOMBIE.instantiate() as Node3D
	local.name = "LocalFixture"
	local.position = MILL + Vector3.RIGHT * 2
	world.add_child(local)
	assert(await _wait(func(): return local.get_node("MeleeComponent").attacks_landed == 1,"local melee",150))
	assert(local.position.x < MILL.x+2 and op.snapshot().phase == 0 and not world.has_node("PrototypeMovingZombie"))
	local.queue_free()
	_pass("OC04","local movement and melee remain independent")
	# Feed only the isolated machine input. The real allocator and recipe run.
	assert(mill.input_inventory.add_item(ORE,50) == 50)
	assert(await _wait(func(): return op.snapshot().ingots == 25,"first lot",3400))
	assert(mill.input_inventory.add_item(ORE,30) == 30)
	assert(await _wait(func(): return op.snapshot().ingots == 39,"below threshold",2200))
	assert(op.snapshot().phase == 0 and op.snapshot().deliveries == 0 and op.snapshot().peak == 1)
	assert(await _wait(func(): return op.snapshot().ingots == 40,"forty",180))
	assert(op.snapshot().first.kind == "output" and op.snapshot().phase == 1 and mill.output_inventory.get_amount(INGOT) == 40)
	var due: float = op.snapshot().deadline
	assert(due == op.snapshot().first.at + 120)
	_pass("OC05","forty committed grid outputs alone start preparation")
	generator.pressed.emit()
	await _frames(5)
	assert(grid.budget.supply == 0)
	await _open(KEY_8,true)
	# The old radius-12 fixture's FAR pose misses the radius-9 footprint.
	assert(await _stable_put(SECOND) and await _stable_key(SECOND,KEY_X))
	assert(plans.pending.is_empty() and op.snapshot().deadline == due)
	generator.pressed.emit()
	await _frames(6)
	assert(grid.budget.supply == 12)
	var hp := mill.get_parent().get_node("BuildingHealthComponent") as BuildingHealthComponent
	assert(hp.take_damage(hp.max_health) > 0)
	await _frames(6)
	assert(op.snapshot().current == 0 and op.snapshot().phase == 1 and op.snapshot().deadline == due)
	_pass("OC06","blackout, cancellation, restoration and destruction preserve deadline")
	await _close_world()

func _building_path() -> void:
	var mill := await _mill()
	assert(mill.input_inventory.add_item(ORE,32) == 32)
	for trip in 2:
		assert(await _wait(func(): return mill.output_inventory.get_amount(INGOT) >= 8,"ingots",1250))
		assert(await _north())
		_take()
		assert(actor.carried == 8 and await _home())
		_transfer()
	assert(stock.get_amount(INGOT) == 27)
	var points := [Vector3(-1.5,0,1.5),Vector3(1.5,0,1.5),Vector3(-1.5,0,4.5),Vector3(1.5,0,4.5),SECOND_MILL]
	await _open(KEY_8,true)
	for point in points:
		assert(await _stable_put(point))
	_key(KEY_E,true)
	_action(&"toggle_placement_mode")
	assert(await _wait(func(): return op.snapshot().current == 5,"five",7500))
	assert(op.snapshot().phase == 0 and op.snapshot().peak == 5)
	assert(await _wait(func(): return op.snapshot().current == 6 and _idle(),"six",2500))
	var state: Dictionary = op.snapshot()
	print("SIX ",state)
	assert(state.ingots == 16 and state.deliveries == 0 and state.first.kind == "press" and state.phase == 1)
	assert(state.deadline == state.first.at + 120 and state.peak == 6 and stock.get_amount(INGOT) == 2)
	_pass("OC07","six paid completed machines alone start preparation")
	await _open(KEY_8,true)
	_action(&"demolish_selected")
	assert(adapter._handle_guarded_player_demolition(_at(PRESS,SECOND_MILL)))
	assert(op.snapshot().current == 5 and op.snapshot().peak == 6 and op.snapshot().deadline == state.deadline)
	_action(&"secondary_action")
	op.advance(state.deadline - op.snapshot().time - 0.2)
	assert(await _wait(func(): return response.release_count == 1,"release",60))
	assert(await _wait(func(): return response.released.get_node("MeleeComponent").attacks_landed == 1,"organized melee",850))
	assert(response.released.get_node("MeleeComponent").total_damage_dealt == 10 and op.snapshot().phase == 2)
	_pass("OC08","dismantling retains peak, released organized melee lands ten")
	await _close_world()

func _run() -> void:
	get_tree().create_timer(430).timeout.connect(func(): get_tree().quit(2))
	await _gates()
	if passes != 3:
		get_tree().quit(2)
		return
	await _output_path()
	if passes != 6:
		get_tree().quit(2)
		return
	await _building_path()
	if passes != 8:
		get_tree().quit(2)
		return
	assert(passes == 8)
	print("ORGANIZED VERIFIED 8")
	get_tree().quit()
