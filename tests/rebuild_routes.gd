extends "res://tests/survival_checks.gd"

func _check() -> void:
	assert(await _fresh())
	get_window().grab_focus()
	var wall_at := Vector3(-4,0,1)
	var gate_at := Vector3(-3,0,1)
	var mid := Vector3(-3,0,-1)
	await _stroke([wall_at])
	await _stroke([gate_at],true)
	for tile in [mid+Vector3.LEFT,mid,mid+Vector3.RIGHT]:
		await _open(KEY_5,true,3)
		assert(await _settled(tile) and await _stable_put(tile))
	assert(await _finish_queue())
	var gate: Node3D = f.pieces[gate_at]
	var wall: Node3D = f.pieces[wall_at]
	var segment := _at(BELT,mid) as ConveyorSegment
	var before := segment.previous_segment
	var after := segment.next_segment
	assert(before != null and after != null and f.connections[gate_at] == 1 and stock.get_amount(INGOT) == 9)
	await _place_actor(Vector3(-3,0,2.3))
	assert(f.command(gate,2))
	var walker := preload("res://scenes/enemies/prototype_moving_zombie.tscn").instantiate() as Node3D
	walker.position = Vector3(-4,0,0.3)
	world.add_child(walker)
	await _place_actor(Vector3(-4,0,1.7))
	assert(not life.exposed(walker,1.55) and life.hp.current_health == life.hull)
	walker.queue_free()
	await _frames(6)
	_pass("SR01","standing wall obstructs mobile contact")
	var registry: Node = life.rebuild
	var ids := [gate.get_instance_id(),wall.get_instance_id(),segment.get_instance_id()]
	gate.get_node("BuildingHealthComponent").take_damage(999)
	wall.get_node("BuildingHealthComponent").take_damage(999)
	segment.get_node("ConveyorHealthComponent").take_damage(999)
	await _frames(8)
	assert(f.pieces.is_empty() and before.next_segment == null and after.previous_segment == null)
	assert(registry.records[ids[2]].spec.links.slice(0,2) == [before.get_instance_id(),after.get_instance_id()])
	await _place_actor(Vector3(-3,0,0))
	for id in ids:
		assert(registry.authorize(id))
	assert(plans.pending.size() == 3 and not registry.authorize(ids[0]))
	await _place_actor(HOME)
	assert(await _wait(func(): return plans.pending.is_empty() and _idle(),"paid restoration",5300))
	await _frames(10)
	var replacement := _at(BELT,mid) as ConveyorSegment
	assert(replacement.previous_segment == before and replacement.next_segment == after)
	assert(before.next_segment == replacement and after.previous_segment == replacement and stock.get_amount(INGOT) == 5)
	_pass("SR02","paid middle belt restores both live links")
	var restored: Node3D = f.pieces[gate_at]
	assert(f.pieces.size() == 2 and f.gates.size() == 1 and f.connections[gate_at] == 1 and f.gates[restored].mode == 2)
	await _place_actor(Vector3(-3,0,2.3))
	assert(f.command(restored,1))
	assert(await _wait(func(): return f.is_open(restored),"open",90))
	await _place_actor(gate_at)
	assert(f.command(restored,2))
	await _frames(55)
	assert(f.is_open(restored) and f.gates[restored].status == "Occupied")
	_pass("SR03","restored gate mode occupancy and wall adjacency")

func _run() -> void:
	get_tree().create_timer(210).timeout.connect(func(): get_tree().quit(2))
	await _check()
	if passes != 3:
		get_tree().quit(2)
		return
	world.queue_free()
	await _frames(5)
	print("ROUTES VERIFIED 3")
	get_tree().quit()
