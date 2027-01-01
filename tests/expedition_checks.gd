extends "res://tests/exploration_checks.gd"

var hud: Node

func _fresh() -> bool:
	if not await preload("res://tests/expedition_fixture.gd").open(self):
		return false
	watch = hud.watch
	return true

func _toggle() -> void:
	var event := InputEventKey.new()
	event.keycode = KEY_F3
	event.pressed = true
	get_viewport().push_input(event,true)
	await _frames(4)

func _display() -> void:
	assert(await _fresh())
	get_window().grab_focus()
	var initial: int = hud.changes
	op.advance(180)
	await _frames(10)
	assert(op.snapshot().phase == 0 and response.release_count == 0 and hud.changes == initial)
	assert(hud.remaining.text.is_empty() and not watch._label.visible)
	var card: Control = hud.get_node("Card")
	var queue: Control = actor.get_node("Display/QueueStatus")
	assert(card.is_visible_in_tree() and not card.get_global_rect().intersects(queue.get_global_rect()))
	assert(not card.get_global_rect().intersects(driver._label.get_global_rect()))
	var panel: Control = hud.production.get_node("InfoPanel")
	assert(not hud.production.visible)
	hud.production.set_selected_building(world.get_node("MainHub"))
	await _frames(5)
	assert(hud.production.visible and not panel.get_global_rect().intersects(driver._label.get_global_rect()))
	hud.production.clear_selection()
	await _frames(3)
	assert(not hud.production.visible)
	_pass("EF01","idle beyond legacy delay, quiet display and separate panels")
	await _toggle()
	assert(hud.details.visible and watch._label.visible and hud.details.text.contains("waiting for progression"))
	assert(not card.get_global_rect().intersects(watch._label.get_global_rect()))
	assert(not hud.details.get_global_rect().intersects(watch._label.get_global_rect()))
	await _toggle()
	assert(not hud.details.visible and not watch._label.visible)
	_pass("EF02","development details toggle independently")
	var start: Vector3 = actor.position
	await _open(KEY_8,true)
	Input.action_press("move_right")
	var moved := await _wait(func(): return world.get_node("CameraRig").position.x > 5,"pan",180)
	Input.action_release("move_right")
	assert(moved and await _settled(Vector3(5,0,4)))
	assert(actor.position == start and op.snapshot().events == 0 and hud.changes == initial)
	_action(&"toggle_placement_mode")
	_pass("EF03","Build pan and preview leave threat state alone")
	assert(await _walk(Vector3(-6.6,0,5.5)) and await _walk(Vector3(0,0,5.5)))
	assert(await _walk(Vector3(5,0,5.5)))
	await _frames(3)
	assert(hud.nearby.text.contains("Inside") and hud.remaining.text == "02:00")
	assert(hud.phase.text.contains("response in") and op.snapshot().first.kind == "territory")
	assert(not hud.phase.get_global_rect().intersects(hud.remaining.get_global_rect()))
	var due: float = op.snapshot().deadline
	await _step(Vector3.LEFT,2)
	assert(hud.nearby.text.contains("No nearby"))
	await _step(Vector3.RIGHT,2)
	assert(op.snapshot().deadline == due and op.snapshot().events == 1)
	_pass("EF04","territory warning, retreat and identical countdown")
	var saved: Dictionary = op.capture()
	var restored = OWNER.restore(saved)
	assert(restored.snapshot() == op.snapshot())
	get_tree().paused = true
	await get_tree().create_timer(0.3,true,false,true).timeout
	get_tree().paused = false
	assert(restored.snapshot() == op.snapshot() and hud.remaining.text == "02:00")
	op.advance(due-op.snapshot().time-12.5)
	await _frames(3)
	assert(restored.snapshot().time < op.snapshot().time and hud.remaining.text == "00:13")
	assert(hud.remaining.modulate == hud.DANGER)
	restored.free()
	_pass("EF05","pause, isolated replay and late warning")
	var prior: String = op.snapshot().session
	assert(await _fresh() and op.snapshot().session != prior)
	await _warp(-9.5,-6)
	assert(hud.nearby.text.contains("nearby") and not hud.nearby.text.contains("No nearby"))
	await _warp(-8,-6)
	assert(hud.nearby.text.contains("In sight") and hud.remaining.text.is_empty())
	var cover := _block(Vector3(-7,0.65,-6))
	await _frames(8)
	assert(hud.nearby.text.contains("in cover") and watch.contact == 0)
	cover.queue_free()
	assert(await _wait(func(): return op.snapshot().phase == 1,"detection",100))
	assert(hud.nearby.text.contains("Detected") and op.snapshot().first.kind == "detection")
	assert(hud.remaining.text == "02:00")
	_pass("EF06","local proximity, cover and independent detection")
	op.advance(121)
	await _frames(6)
	assert(response.release_count == 1 and hud.remaining.text.is_empty() and hud.phase.text.contains("deployed"))
	assert(hud.nearby.text.contains("Detected"))
	response.released.get_node("HealthComponent").take_damage(30)
	await _frames(5)
	assert(hud.phase.text.contains("defeated"))
	op.advance(200)
	assert(response.release_count == 1 and op.snapshot().phase == 2)
	_pass("EF07","local contact coexists with single organized deployment and defeat")
	assert(await _fresh())
	response.unavailable = true
	await _warp(3,4)
	await _step(Vector3.RIGHT,2)
	op.advance(121)
	await _frames(5)
	assert(hud.phase.text.contains("unavailable") and response.release_count == 0)
	assert(hud.remaining.text.is_empty() and not hud.details.visible)
	_pass("EF08","unavailable response and clean session state")

func _run() -> void:
	get_tree().create_timer(60).timeout.connect(func(): get_tree().quit(2))
	await _display()
	world.queue_free()
	await _frames(6)
	if passes != 8:
		get_tree().quit(2)
		return
	print("EXPEDITION VERIFIED 8")
	get_tree().quit()
