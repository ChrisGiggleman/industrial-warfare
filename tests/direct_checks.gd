extends "res://tests/belt_checks.gd"

const PRESS_AT := Vector3(1.5,0,1.5)
const ROW := [Vector3(-4,0,1), Vector3(-1,0,1), Vector3(-1,0,4), Vector3(2,0,4)]
var home: Vector3
var last := Vector3.INF
var route := []
var visited := []
var docks := 0
var watch := false
var concurrent := false
var recovered := []
var book: RefCounted

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if not watch:
		return
	var here := authority._c2_worker().global_position
	var moved := here.distance_to(last)
	assert(moved <= 0.2001 and not authority._quarantined)
	if moved > 0.00001 and here.is_equal_approx(home):
		docks += 1
	var i := authority._direct
	if not i.is_empty() and authority._c2_phase == &"returning":
		assert(authority._job.is_complete() and authority._job._i2b2_c_released and grid.budget.build == 0)
		if moved > 0.00001:
			assert(here.is_equal_approx(last.move_toward(i.target, 0.2)))
			if route.is_empty() or route.back() != i.id:
				route.append(i.id)
			if book.mission.get("phase") == "deliver" and authority._c_worker().cargo_amount() == 1:
				concurrent = true
		if here.distance_to(i.target) < 0.00001 and not visited.has(i.id):
			visited.append(i.id)
	if book.mission.get("phase") == "refund" and authority._c_worker().cargo_amount() == 1:
		recovered.append(book.mission.record.identity.id)
	last = here

func _begin(n: int) -> void:
	assert(await _fresh())
	get_window().grab_focus()
	book = ledger.freight
	home = authority.HUB_POSITION + authority.BUILDER_OFFSET
	last = home
	docks = 0
	route.clear()
	visited.clear()
	recovered.clear()
	watch = true
	await _open(KEY_8, true)
	assert(await _put(PRESS_AT))
	await _open(KEY_5, true, 3)
	for index in n:
		assert(await _put(ROW[index]))
	_key(KEY_E, true)
	assert(await _wait(func() -> bool: return _snap().elapsed >= 16.0, "supply", 2100))
	assert(plans.pending.size() == n)
	for p in plans.pending:
		assert(book.ready(p.key))

func _finish(paid: int) -> void:
	assert(await _wait(func() -> bool: return _idle() and plans.pending.is_empty() and book.records.is_empty() and authority._park.is_empty(), "retired", 3000))
	assert(book.mission.is_empty() and book.assigned.is_empty() and ledger.valid_ledger())
	assert(stock.get_amount(INGOT) == 15 - paid and stock.get_unreserved_amount(INGOT) == 15 - paid)
	assert(_snap().committed == paid and _snap().accounted == 15 and _snap().cargo == 0 and _snap().stage == 0)
	assert(docks == 1 and last.is_equal_approx(home) and authority._i2c_history_valid())
	watch = false

func _chain() -> void:
	await _begin(3)
	assert(await _wait(func() -> bool: return route == [2], "first departure"))
	var token := authority._i2b2_b_token
	var receipt := authority._c2_receipt
	assert(last.distance_to(home) > 4 and last.distance_to(PRESS_AT + Vector3.UP * 2) > 0.1)
	_pass("Y01", "settled Press departs physically toward oldest supplied belt ahead of nearer orders")
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return not _snap().generator, "power off"))
	var frozen := last
	await _frames(36)
	assert(last == frozen and authority._i2b2_b_token == token)
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return last != frozen, "resumed"))
	_pass("Y02", "outage freezes direct movement and restoration continues the same mission")
	await _add(ROW[3], 3, false)
	assert(await _wait(func() -> bool: return concurrent, "freight overlap"))
	_pass("Y03", "loaded independent carrier flies while builder physically changes sites")
	await _finish(9)
	assert(route == [2,3,4,5] and visited == route)
	_pass("Y04", "four direct arrivals in order with no intermediate dock and one final Hub return")
	var history := authority._i2c_retired_history
	assert(history.size() == 5 and is_same(history[0].retirement.completion, receipt))
	var seen := []
	for entry: Dictionary in history:
		assert(entry.job.is_complete() and not seen.has(entry.generation))
		seen.append(entry.generation)
	assert(not authority._c2_worker().i2b2_c_return_step(authority._i2b2_b_controller(), token, receipt, 0.1))
	assert(not authority._i2b2_b_controller().i2b2_c_retire(authority, token, receipt))
	_pass("Y05", "unique paid generations reject stale movement and duplicate retirement")

func _divert() -> void:
	await _begin(3)
	assert(await _wait(func() -> bool: return route == [2], "cancel leg"))
	await _cancel_plan(ROW[0])
	assert(await _wait(func() -> bool: return route == [2,3], "divert"))
	assert(not visited.has(2))
	_pass("Y06", "in-flight cancellation diverts from current position without activating the target")
	plans.pending[0].marker.queue_free()
	assert(await _wait(func() -> bool: return route == [2,3,4], "invalid leg"))
	await _finish(6)
	assert(visited == [4] and _unit(ROW[2]) != null and _unit(ROW[0]) == null and _unit(ROW[1]) == null)
	assert(recovered.has(2) and recovered.has(3))
	_pass("Y07", "marker exit redirects again and both abandoned lots physically recover to nine free ingots")

func _blocked() -> void:
	await _begin(3)
	var obstacle := StaticBody3D.new()
	obstacle.collision_layer = 4
	var shape := CollisionShape3D.new()
	shape.shape = BoxShape3D.new()
	obstacle.add_child(shape)
	add_child(obstacle)
	obstacle.global_position = ROW[0] + Vector3.UP * 0.5
	assert(await _wait(func() -> bool: return route == [3], "bypass"))
	obstacle.queue_free()
	await _finish(8)
	assert(visited == [3,2,4] and route == visited)
	_pass("Y08", "temporary collision bypass preserves valid flight and restored priority at next departure")

func _late_cancel() -> void:
	await _begin(1)
	assert(await _wait(func() -> bool: return authority._c2_phase == &"retired", "handoff"))
	assert(visited == [2] and authority._c2_retirement.has("handoff"))
	await _cancel_plan(ROW[0])
	await _finish(5)
	assert(recovered.has(2) and _unit(ROW[0]) == null)
	_pass("Y09", "cancellation at retirement recovers the staged lot and empty worker without a new job")

func _run() -> void:
	get_tree().create_timer(270).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	await _chain()
	await _divert()
	await _blocked()
	await _late_cancel()
	assert(passes == 9)
	world.queue_free()
	await _frames(5)
	print("DIRECT VERIFIED ", passes)
	get_tree().quit()
