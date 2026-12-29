extends "res://tests/op05_radius9.gd"

var rig: Node3D
var lens: Camera3D

func _wheel(button: MouseButton) -> void:
	var scroll := InputEventMouseButton.new()
	scroll.button_index = button
	scroll.pressed = true
	scroll.position = get_viewport().get_visible_rect().size / 2
	get_viewport().push_input(scroll, true)

func _mode() -> void:
	var press := InputEventKey.new()
	press.keycode = KEY_B
	press.physical_keycode = KEY_B
	press.pressed = true
	get_viewport().push_input(press, true)
	press.pressed = false
	get_viewport().push_input(press, true)
	await _frames(3)
	assert(adapter.placement_mode_active == rig.building)

func _run() -> void:
	get_tree().create_timer(80).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	assert(await _fresh())
	overlay = world.get_node("ElectricalCoverage")
	rig = world.get_node("CameraRig")
	lens = rig.get_node("Camera3D")
	var start: Vector3 = actor.position
	assert(rig.global_position.distance_to(start) < 0.01 and not rig.building)
	rig.rotation.y = PI / 2
	Input.action_press("move_forward")
	assert(rig.commander_direction().is_equal_approx(Vector3.LEFT))
	Input.action_release("move_forward")
	rig.rotation.y = 0
	Input.action_press("move_left")
	await _frames(12)
	assert(actor.position.x < start.x - 0.3 and rig.position.x < start.x)
	assert(rig.position.x > actor.position.x and rig.position.x - actor.position.x < 0.6)
	_pass("K01", "camera relative input and smooth physical follow")
	Input.action_release("move_left")
	await _frames(32)
	assert(rig.position.distance_to(actor.position) < 0.02)
	for i in 9:
		_wheel(MOUSE_BUTTON_WHEEL_UP)
	assert(is_equal_approx(lens.position.length(), 8))
	for i in 9:
		_wheel(MOUSE_BUTTON_WHEEL_DOWN)
	assert(is_equal_approx(lens.position.length(), 20))
	rig._zoom_camera(-6)
	_pass("K02", "wheel respects independent normal limits")
	Input.action_press("move_right")
	await _mode()
	var anchor: Vector3 = actor.global_position
	var center := rig.global_position
	await _frames(8)
	assert(overlay.visible and rig.building and actor.position == anchor and rig.position == center)
	Input.action_release("move_right")
	await _frames(2)
	_pass("K03", "B enters RTS with automatic overlay and held direction suppressed")
	Input.action_press("move_right")
	Input.action_press("move_forward")
	await _frames(85)
	var offset := rig.global_position - anchor
	assert(is_equal_approx(offset.length(), 13.5) and offset.x > 8 and offset.z < -8)
	assert(actor.global_position == anchor and not actor.available() and plans.radius() == 9.0)
	Input.action_release("move_forward")
	await _frames(50)
	assert(rig.position.distance_to(anchor) <= 13.501 and actor.position == anchor)
	_pass("K04", "diagonal pan clamps to independent circular tether")
	await _mode()
	assert(not rig.building and not overlay.visible and actor.position == anchor)
	assert(rig.position.distance_to(anchor) > 0.1 and rig.position.distance_to(anchor) < 13.5)
	await _frames(26)
	assert(rig.position.distance_to(anchor) < 0.01 and actor.position == anchor)
	Input.action_release("move_right")
	await _frames(2)
	Input.action_press("move_right")
	await _frames(6)
	Input.action_release("move_right")
	assert(actor.position.x > anchor.x + 0.15)
	_pass("K05", "held exit recenter and fresh movement")
	await _frames(25)
	await _mode()
	for i in 12:
		_wheel(MOUSE_BUTTON_WHEEL_UP)
	assert(is_equal_approx(lens.position.length(), 10))
	for i in 15:
		_wheel(MOUSE_BUTTON_WHEEL_DOWN)
	assert(is_equal_approx(lens.position.length(), 28))
	rig._zoom_camera(-10)
	anchor = actor.position
	Input.action_press("move_right")
	await _frames(28)
	Input.action_release("move_right")
	assert(rig.position.x > anchor.x + 4 and actor.position == anchor)
	_pass("K06", "Build zoom and camera pan preserve physical commander")
	await _open(KEY_8, true, 1)
	await _look(Vector3(2.5, 0, -0.5))
	assert(not adapter.placement_is_valid and adapter.placement_feedback == "Outside power coverage")
	assert(absf(adapter.placement_ghost.global_basis.x.z) > 0.99)
	var missed := 0
	for marker: Label3D in overlay.markers:
		if marker.text == "×":
			missed += 1
			assert(marker.global_position.is_equal_approx(Vector3(3.5, 0.07, -1.5)))
	assert(missed == 1)
	await _capture("camera_edge")
	_click()
	assert(plans.pending.is_empty() and stock.get_amount(INGOT) == 15)
	_wheel(MOUSE_BUTTON_WHEEL_UP)
	await _look(Vector3(2.5, 0, 0.5))
	assert(adapter.placement_is_valid and overlay.mask == 15 and not plans.status.text.contains("Outside"))
	_pass("K07", "rotated Press ray alignment and unpaid edge denial after pan and zoom")
	await _toggle()
	assert(not overlay.visible and adapter.placement_is_valid)
	await _toggle()
	await _mode()
	assert(overlay.visible)
	await _toggle()
	assert(not overlay.visible)
	for i in 3:
		await _mode()
		await _mode()
	assert(not overlay.visible and not rig.building and plans.pending.is_empty() and actor.position == anchor)
	_pass("K08", "manual overlay pin and repeated transitions without placement")
	await _frames(25)
	await _open(KEY_5, true, 3)
	assert(await _put(Vector3(-2, 0, 1)))
	await _frames(5)
	assert(_idle() and not ledger.has_claim() and plans.pending.size() == 1)
	_target(Vector3(-2, 0, 1))
	_key(KEY_E)
	assert(await _wait(func() -> bool: return grid.budget.build == 7 and _snap().elapsed > 0.1, "work"))
	generator.pressed.emit()
	await _frames(6)
	var frozen: float = _snap().elapsed
	Input.action_press("move_forward")
	await _frames(5)
	Input.action_release("move_forward")
	assert(grid.budget.supply == 0 and _snap().elapsed == frozen and overlay.mask == 0)
	generator.pressed.emit()
	assert(await _wait(_idle, "resume and complete"))
	assert(_snap().committed == 1 and ledger.valid_ledger() and actor.position == anchor)
	_pass("K09", "individual E outage freeze and resumed construction during Build")
	await _open(KEY_5, true, 3)
	for x in [-4, -3]:
		assert(await _put(Vector3(x, 0, 1)))
	_key(KEY_E, true)
	await _mode()
	assert(await _wait(func() -> bool: return plans.pending.is_empty() and _idle(), "bulk", 2400))
	assert(stock.get_amount(INGOT) == 12 and _snap().accounted == 15 and _snap().committed == 3 and started.size() == 3)
	_pass("K10", "bulk authorization three paid retirements and conservation")
	await _mode()
	assert(actor.get_node_or_null("HealthComponent") == null)
	var other := CombatHealthComponent.new()
	world.add_child(other)
	other.take_damage(2)
	await _frames(3)
	assert(rig.building and not rig.warning.visible)
	# Component isolated to this test. Normal gameplay has no commander damage path.
	var hp := CombatHealthComponent.new()
	hp.name = "HealthComponent"
	actor.add_child(hp)
	hp.take_damage(3)
	await _frames(3)
	assert(rig.warning.visible and rig.building and rig.warning.text.contains("3"))
	await _capture("isolated_hit")
	rig.exit_on_damage = true
	hp.take_damage(1)
	await _frames(4)
	assert(not rig.building and not adapter.placement_mode_active and rig.warning.visible)
	await _frames(160)
	assert(not rig.warning.visible and not overlay.visible)
	_pass("K11", "isolated commander damage warning expiry opt-in exit and unrelated target")
	var ref := weakref(rig) as WeakRef
	world.queue_free()
	await _frames(5)
	assert(ref.get_ref() == null and not is_instance_valid(lens) and not is_instance_valid(hp))
	_pass("K12", "rig camera and damage listener teardown")
	assert(passes == 12)
	print("CAMERA VERIFIED ", passes)
	get_tree().quit()
