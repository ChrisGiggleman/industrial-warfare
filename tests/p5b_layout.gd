extends "res://tests/p5b_checks.gd"

func _layout() -> bool:
	assert(await _fresh())
	await _open(KEY_8, true)
	assert(await _put(Vector3(1.5, 0, 1.5)) and await _put(Vector3(1.5, 0, 5.5)))
	await _open(KEY_9, true)
	assert(await _put(BIN_B) and await _put(BIN_A))
	await _open(KEY_5, true, 3)
	for plan in plans.pending:
		print("Layout ", plan.id, " ", plan.pose.origin, " ", plan.rect)
	for x in [3, -2, -1, 0]:
		var point := Vector3(x, 0, 1)
		_target(point)
		var pose: Transform3D = adapter.placement_ghost.global_transform
		print("Preview ", pose.origin, " ", plans._bounds(BELT, pose), " ", adapter.placement_is_valid, " ", plans.preview_hint, " ", adapter._is_placement_clear(), " ", plans.preview(BELT, pose))
		assert(await _put(point))
	assert(await _put(Vector3(3, 0, 5)))
	assert(plans.pending.size() == 9 and stock.get_total_amount() == 15)
	_pass("L01", "two independent Press lanes with adjacent belts and no early funding")
	return true

func _run() -> void:
	get_tree().create_timer(60).timeout.connect(func(): get_tree().quit(2))
	var ok: bool = await _layout()
	if ok:
		world.queue_free()
		await _frames(5)
		print("P5B VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
