extends "res://tests/expedition_factory.gd"

var fort: Node

func _fresh() -> bool:
	if not await preload("res://tests/electric_fixture.gd").open(self):
		return false
	watch = hud.watch
	fort = world.get_node("Perimeter")
	return true

func _at_second(second: int) -> void:
	if second == 180:
		assert(await _trip(8))
	if second == 290:
		var due: float = op.snapshot().deadline
		for i in 4:
			_tap(KEY_C)
			assert(await _wait(func(): return ledger.crafted == 3+i,"defensive craft",520))
		print("FORT BILL ",[tick,stock.get_amount(INGOT)])
		await _open(KEY_8,true)
		for z in [1,2]:
			adapter._select_building(11 if z == 2 else 10)
			await _frames(4)
			var point := Vector3(0,0,z)
			assert(await _settled(point))
			print("WALL PREVIEW ",[adapter.placement_feedback,fort.tool.valid(point)])
			var click := InputEventMouseButton.new()
			click.button_index = MOUSE_BUTTON_LEFT
			click.position = (adapter.camera as Camera3D).unproject_position(point)
			click.pressed = true
			get_viewport().push_input(click,true)
			click.pressed = false
			get_viewport().push_input(click,true)
			await _frames(4)
			assert(plans.pending.size() == z and plans.pending.back().pose.origin == point)
		adapter._select_building(12)
		await _frames(4)
		assert(await _stable_put(Vector3(1,0,4)))
		assert(await _finish_queue())
		print("FORT DONE ",[tick,fort.pieces.size(),op.snapshot().time,due])
		assert(fort.pieces.size() == 2 and world.get_node("Distribution").members.size() == 1 and fort.gates.size() == 1 and stock.get_amount(INGOT) == 0)
		assert(op.snapshot().deadline == due and response.release_count == 0)
	await super._at_second(second)

func _audit() -> void:
	super._audit()
	if tick == 17400:
		assert(fort.router.builds >= 1 and fort.pieces.size() == 2 and world.get_node("Distribution").members.size() == 1)
		var net: Node = world.get_node("Distribution")
		assert(net.covered(Rect2(Vector2(5.5,3.5),Vector2.ONE)) and net.links.size() == 1)
		print("GRID US ",[net.builds,net.topology_us,net.ticks,net.settle_us,net.settle_max])
		print("FORTIFIED ",[fort.router.builds,defense.shots,defense.kills])
