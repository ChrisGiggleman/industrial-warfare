extends "res://tests/p5c_checks.gd"

const INSIDE := Vector3(3, 0, 0)
const EDGE := Vector3(3, 0, -1)
var overlay: Node3D

func _toggle() -> void:
	var event := InputEventKey.new()
	event.physical_keycode = KEY_O
	event.pressed = true
	get_viewport().push_input(event, true)
	await _frames(3)

func _look(point: Vector3) -> void:
	_target(point)
	await _frames(4)
	assert(adapter.placement_ghost.global_position.is_equal_approx(point))
	assert(plans.status.text.contains(adapter.placement_feedback))

func _capture(label: String) -> void:
	await RenderingServer.frame_post_draw
	assert(get_viewport().get_texture().get_image().save_png("user://op05_" + label + ".png") == OK)

func _boundary() -> void:
	var net := ConstructionPowerCoverageNetwork.new()
	add_child(net)
	var detail := {}
	var pose := Transform3D(Basis(Vector3.UP, PI / 2), Vector3.ZERO)
	for side in [-1, 1]:
		var node := ConstructionPowerNetworkNode.new()
		net.add_child(node)
		node.position.x = side
		node.operational = true
		node.is_source = true
		node.source_online = true
		node.coverage_radius = 1.2
		assert(net.register_node(node))
	assert(net.footprint_covered_corners(pose, Vector2i(2, 1), detail) == 2)
	assert(detail.source == net.get_child(0).get_instance_id() and detail.mask in [5, 10])
	var first := net.get_child(0) as ConstructionPowerNetworkNode
	first.coverage_radius = sqrt(3.25) - 0.00005
	assert(net.footprint_covered_corners(pose, Vector2i(2, 1), detail) == 4)
	first.coverage_radius -= 0.0002
	assert(net.footprint_covered_corners(pose, Vector2i(2, 1)) == 2)
	net.free()
	_pass("O01", "rotated footprint tolerance and single source without pooled corners")

func _run() -> void:
	get_tree().create_timer(65).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	_boundary()
	assert(await _fresh())
	overlay = world.get_node("ElectricalCoverage")
	assert(not overlay.visible)
	await _open(KEY_5, true, 3)
	assert(overlay.visible and overlay.rings.size() == 1)
	var source: Node3D = world.get_node("MainHub").get_power_node()
	assert(plans.radius() == 9.0 and not plans.expanded_testing and source.coverage_radius == 9.0 and source.link_range == 8.0)
	assert(driver.enemy_preparation_seconds == 120.0 and world.get_node("PrototypeMovingZombie").can_process())
	assert(defense.attack_radius == 7.0 and supply.probe == null and actor.reach == 1.5 and grid.budget.supply == 12)
	var logistics := world.get_node("LogisticsDrone") as Node3D
	var builder := world.get_node("ConstructionDrone") as Node3D
	var dock_a := logistics.global_position
	var dock_b := builder.global_position
	var ring: Dictionary = overlay.rings[source.get_instance_id()]
	assert(ring.line.scale.x == 9.0 and ring.line.mesh == overlay._solid)
	assert(ring.line.global_position.is_equal_approx(Vector3(-4.5, 0.035, 3.5)))
	_pass("O02", "Build opens actual energized Hub boundary")
	await _open(KEY_8, true)
	await _look(Vector3(2.5, 0, -0.5))
	assert(not adapter.placement_is_valid and adapter.placement_feedback == "Outside power coverage")
	var press_misses := 0
	for marker: Label3D in overlay.markers:
		if marker.text == "×":
			press_misses += 1
			assert(marker.global_position.is_equal_approx(Vector3(3.5, 0.07, -1.5)))
	assert(press_misses == 1)
	await _capture("press_edge")
	_click()
	assert(plans.pending.is_empty() and stock.get_total_amount() == 15)
	await _look(Vector3(2.5, 0, 0.5))
	assert(adapter.placement_is_valid and overlay.mask == 15)
	await _capture("press_inside")
	await _open(KEY_5, true, 3)
	await _look(EDGE)
	assert(not adapter.placement_is_valid and adapter.placement_feedback == "Outside power coverage")
	var misses := 0
	for mark: Label3D in overlay.markers:
		assert(mark.is_visible_in_tree())
		if mark.text == "×":
			misses += 1
			assert(mark.global_position.is_equal_approx(Vector3(3.5, 0.07, -1.5)))
	assert(misses == 1)
	await _capture("edge")
	_click()
	assert(plans.pending.is_empty() and stock.get_amount(INGOT) == 15)
	_pass("O03", "one actual missed corner and unpaid rejection")
	await _look(INSIDE)
	assert(adapter.placement_is_valid and overlay.mask == 15 and adapter.placement_feedback.begins_with("Covered"))
	await _capture("valid")
	await _toggle()
	assert(not overlay.visible and adapter.placement_is_valid)
	await _look(EDGE)
	assert(not adapter.placement_is_valid)
	await _toggle()
	assert(overlay.visible and not adapter.placement_is_valid)
	_pass("O04", "hidden and shown placement agree and stale denial clears")
	var rig := world.get_node("CameraRig") as Node3D
	var camera := rig.get_node("Camera3D") as Camera3D
	var pixel := camera.unproject_position(ring.line.global_position)
	rig.position.x += 1
	rig._zoom_camera(-2)
	await _look(INSIDE)
	assert(pixel.distance_to(camera.unproject_position(ring.line.global_position)) > 2 and overlay.mask == 15)
	await _capture("camera")
	rig._zoom_camera(2)
	rig.position.x -= 1
	_pass("O05", "pan and zoom retain ground registration")
	generator.pressed.emit()
	await _look(INSIDE)
	assert(grid.budget.supply == 0 and ring.line.mesh == overlay._dashed and overlay.mask == 0 and adapter.placement_is_valid)
	await _capture("inactive")
	generator.pressed.emit()
	await _look(INSIDE)
	assert(grid.budget.free == 12 and ring.line.mesh == overlay._solid and overlay.mask == 15)
	_pass("O06", "inactive reach and recovery preserve planning")
	assert(await _put(INSIDE))
	await _look(EDGE)
	await _look(INSIDE)
	assert(not adapter.placement_is_valid and adapter.placement_feedback.begins_with("Plan #"))
	await _look(Vector3(2, 0, 0))
	assert(adapter.placement_is_valid and not plans.status.text.contains("Outside"))
	_pass("O07", "current plan overlap replaces outside and clears at free cell")
	_key(KEY_E, true)
	_action(&"toggle_placement_mode")
	await _frames(4)
	assert(overlay.visible and not overlay.markers[0].visible)
	await _toggle()
	assert(not overlay.visible)
	await _toggle()
	assert(overlay.visible)
	await _toggle()
	_action(&"toggle_placement_mode")
	await _frames(3)
	assert(overlay.visible)
	_action(&"toggle_placement_mode")
	await _frames(3)
	assert(not overlay.visible)
	_pass("O08", "manual pin outside Build and automatic entry and exit")
	assert(await _wait(func() -> bool: return logistics.global_position.distance_to(INSIDE + Vector3.UP * 2) < 0.1, "logistics reaches expanded area", 1200))
	print("RADIUS9 cargo arrival ", logistics.global_position, " tick ", Engine.get_physics_frames(), " draw ", grid.budget.build)
	assert(await _wait(func() -> bool: return grid.budget.build == 7, "grant"))
	print("RADIUS9 grant ", Engine.get_physics_frames(), " logistics ", logistics.global_position)
	assert(await _wait(func() -> bool: return _snap().elapsed > 0.1, "powered assembly", 1200))
	print("RADIUS9 assembly ", builder.global_position, " tick ", Engine.get_physics_frames())
	assert(builder.global_position.distance_to(INSIDE + Vector3.UP * 2) < 0.1)
	assert(await _wait(_idle, "paid completion", 1200))
	assert(logistics.global_position.is_equal_approx(dock_a) and builder.global_position.is_equal_approx(dock_b))
	print("RADIUS9 both home ", dock_a, " ", dock_b)
	assert(stock.get_amount(INGOT) == 14 and is_instance_valid(_at(BELT, INSIDE)))
	assert(_snap().accounted == 15 and _snap().committed == 1 and ledger.valid_ledger())
	_pass("O09", "unchanged paid work grant and conservation")
	var line: WeakRef = weakref(ring.line)
	world.queue_free()
	await _frames(5)
	assert(line.get_ref() == null and not is_instance_valid(overlay))
	_pass("O10", "scene teardown frees overlay and pooled visuals")
	assert(passes == 10)
	print("OP05 VERIFIED ", passes)
	get_tree().quit()
