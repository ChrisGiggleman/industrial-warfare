extends "res://tests/main_universal_timed_construction_u1a_test.gd"

const SUCCESSOR := "res://scenes/core/main_gameplay_u1b.tscn"
const LARGE := preload("res://data/buildings/test_building_large.tres")
const MERGER := preload("res://data/buildings/conveyor_merger.tres")
const SPLITTER := preload("res://data/buildings/conveyor_splitter.tres")
const KEYS := {LARGE: KEY_2, BELT: KEY_5, MERGER: KEY_6, SPLITTER: KEY_7}

func _setup() -> void:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = packed.instantiate() as Node3D
	get_tree().root.add_child(world)
	get_tree().current_scene = world
	authority = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	adapter = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B
	driver = world.get_node("InteractiveConstructionDriver")
	stock = world.get_node("MainHub/InventoryComponent") as InventoryComponent
	await _frames(8)
	assert(world.scene_file_path == SUCCESSOR and authority.u1b_context() and authority._latched and _idle(), str(authority.preflight_snapshot()))
	assert(stock.max_capacity == 40 and stock.get_total_amount() == 15 and stock.get_mutation_revision() == 1)
	# Test-only isolation after genuine authored startup; natural health
	# loss is exercised separately. F5 must retain the actual enemy.
	assert(world.get_node("PrototypeMovingZombie").can_process())
	world.get_node("PrototypeMovingZombie").process_mode = Node.PROCESS_MODE_DISABLED

func _place(definition: BuildingDefinition, point: Vector3, plan: bool, turns: int = 0) -> ConstructionSite:
	await _open(KEYS[definition], plan, turns)
	await _aim(point)
	assert(adapter._get_selected_building_definition() == definition)
	assert(adapter.placement_is_valid, str([point, adapter.placement_ghost.global_transform, adapter.i2_last_result, authority.preflight_snapshot()]))
	_click()
	var site := authority._original_site()
	assert(is_instance_valid(site) and site.target_definition == definition, str(adapter.i2_last_result))
	assert(_at(definition, site.global_position) == null)
	if plan:
		await _frames(6)
		assert(site.job.state == ConstructionJob.State.PLANNED and _snap().reserved == 0 and _snap().elapsed == 0)
	else:
		assert(not adapter._authorize_blueprint_site(site))
	return site

func _build(definition: BuildingDefinition, point: Vector3, plan: bool, turns: int = 0, blackout: bool = false) -> Node3D:
	var before := stock.get_amount(INGOT)
	var bill := definition.construction_materials[0].amount
	var site := await _place(definition, point, plan, turns)
	assert(is_instance_valid(site))
	var pose := site.global_transform
	var job := site.job
	var generation := authority._guard_token
	if plan:
		_authorize(site)
	assert(await _wait(func() -> bool: return _snap().cargo == bill, "pickup", 1200))
	assert(_snap().stock == before - bill and _snap().accounted == 15)
	assert(await _wait(func() -> bool: return _snap().stage == bill, "delivery", 1200))
	assert(await _wait(func() -> bool: return _snap().sealed == bill and _snap().elapsed >= 0.5, "work", 1500))
	assert(_snap().grant == 7 and _at(definition, pose.origin) == null)
	if blackout:
		var button := world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator") as Button
		button.pressed.emit()
		assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"i2c_parked", "park"))
		var elapsed := job._lifecycle.elapsed_seconds
		await _frames(30)
		assert(job.state == ConstructionJob.State.PAUSED and job._lifecycle.elapsed_seconds == elapsed and _snap().grant == 0)
		button.pressed.emit()
		assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "resume"))
		assert(authority._guard_token == generation and site.job == job and job._lifecycle.elapsed_seconds >= elapsed)
	assert(await _wait(_idle, "retirement", 3000))
	assert(job.is_complete() and job._lifecycle.elapsed_seconds == definition.construction_seconds)
	assert(_snap().stock == before - bill and _snap().accounted == 15 and authority.i2c_history_snapshot().valid)
	var result := _at(definition, pose.origin)
	assert(is_instance_valid(result) and result.global_transform.is_equal_approx(pose))
	return result

func _verify() -> bool:
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == SUCCESSOR)
	packed = load(SUCCESSOR)
	match scene_file_path.get_file():
		"u1b_recovery_test.tscn": return await _recovery_checks()
		"u1b_factory_test.tscn": return await _factory_checks()
		"u1b_routes_test.tscn": return await _routes()
		"u1b_connections_test.tscn": return await _connections()
	await _setup()
	for row: Array in [[BELT, 1, 2.0], [MERGER, 2, 5.0], [SPLITTER, 2, 5.0], [LARGE, 8, 20.0]]:
		var spec := authority.mission_spec(row[0])
		assert(spec.item == INGOT and spec.amount == row[1] and spec.duration == row[2] and spec.demand == 7 and spec.scene == row[0].building_scene)
		assert(authority.mission_spec(row[0].duplicate()).is_empty())
	_pass("B01", "canonical recipes and alias denial")
	assert(await _build(BELT, FIRST, false) is ConveyorSegment)
	_pass("B02", "direct belt")
	assert(is_instance_valid(await _build(MERGER, THIRD, true, 1)))
	_pass("B03", "planned merger")
	assert(is_instance_valid(await _build(SPLITTER, Vector3(-2, 0, 1), false, 2)))
	_pass("B04", "direct splitter")
	assert(is_instance_valid(await _build(LARGE, Vector3(-2, 0, 4), true, 0, true)))
	assert(_ledger(2, 13, 0, 0))
	_pass("B05", "Large eight-ingot custody and power interruption")
	var shortage := await _place(LARGE, Vector3(-7, 0, 3), true)
	_authorize(shortage)
	assert(await _wait(func() -> bool: return authority.b_last_result == &"insufficient_stock", "shortage", 240))
	assert(shortage.job.state == ConstructionJob.State.PLANNED and not authority._b_helper().has_claim() and stock.get_total_amount() == 2)
	assert(adapter._cancel_blueprint_site(shortage))
	assert(await _wait(_idle, "shortage cancellation"))
	_pass("B06", "shortage denies authorization without debit")
	return passes == 6

func _recovery_checks() -> bool:
	await _setup()
	await _open(KEY_2, false)
	await _aim(HUB)
	_click()
	assert(authority._original_site() == null and not adapter.placement_is_valid)
	for phase: StringName in [&"planned", &"reserved", &"unpicked", &"loaded", &"staged", &"sealed", &"active"]:
		var site := await _place(LARGE, FIRST, true)
		assert(is_instance_valid(site))
		if phase != &"planned":
			_key(KEY_E)
			assert(adapter.i2_last_result == &"authorization_requested", str(adapter.i2_last_result))
			match phase:
				&"reserved": assert(await _wait(func() -> bool: return authority._authorized_unclaimed, "reserved"))
				&"unpicked": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"pickup_outbound", "unpicked"))
				&"loaded": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "loaded"))
				&"staged": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"staged_hold", "staged"))
				&"sealed": assert(await _wait(func() -> bool: return authority._a_token != null, "sealed"))
				&"active": assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "active"))
		_key(KEY_X)
		assert(await _wait(_idle, "cancel " + str(phase), 2100))
		assert(_ledger(15, 0, 0, 0))
		print("Returned ", phase)
	_pass("B07", "Hub overlap denied and seven Large E/X custody stages")
	await _setup()
	var loaded := await _place(LARGE, FIRST, false)
	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "pickup"))
	assert(bool(driver.call("request_u1a_capacity_fixture", self, loaded, &"cancel_capacity_fill")))
	assert(await _wait(func() -> bool: return authority._b_helper()._d_aux_added, "external capacity fixture", 180))
	assert(stock.get_available_space() == 7 and adapter._cancel_blueprint_site(loaded))
	assert(await _wait(func() -> bool: return authority._i2c_cancel_phase == &"capacity_wait", "physical capacity wait"))
	await _frames(20)
	assert(_snap().cargo == 8 and _snap().accounted == 41 and authority._b_helper()._d_return_token == null)
	assert(bool(driver.call("request_u1a_capacity_fixture", self, loaded, &"cancel_capacity_drain")))
	assert(await _wait(_idle, "eight-ingot retry", 1500))
	var history := authority.i2c_history_snapshot()
	assert(history.external == 25 and history.valid and stock.get_total_amount() == 40 and history.missions.back()["return"].amount == 8)
	_pass("B08", "capacity wait and exact physical return with audited external fixture")
	return passes == 2

func _factory_checks() -> bool:
	await _setup()
	var first := await _build(BELT, FIRST, true)
	assert(is_instance_valid(first))
	var id := first.get_instance_id()
	if not adapter.placement_mode_active:
		_action(&"toggle_placement_mode")
	if not adapter.demolition_mode_active:
		_action(&"demolish_selected")
	await _aim(first.global_position + Vector3(0, 0.5, 0))
	_click()
	await _frames(5)
	assert(authority._i2c_c_losses.has(id) and _ledger(14, 1, 0, 0), str(_snap()))
	# Destruction leaves a physical wreckage cache even when no cargo
	# was recovered. Rebuilding must not bypass that collision or erase
	# stocked salvage. Exercise the existing empty-wreckage player route.
	var demolished_receipt: Dictionary = authority._i2c_c_losses[id]
	var wreckage := demolished_receipt.cache.get_ref() as WorldSalvageCache
	assert(is_instance_valid(wreckage) and wreckage.global_position.is_equal_approx(FIRST) and demolished_receipt.cargo.is_empty() and wreckage.can_clear_safely())
	var rebuild_transform := Transform3D(Basis.IDENTITY, FIRST)
	assert(not authority._plan_geometry(rebuild_transform, null, BELT), "Wreckage must block rebuilding")
	assert(adapter.demolition_mode_active)
	var wreckage_id := wreckage.get_instance_id()
	await _aim(wreckage.global_position + Vector3(0, 0.25, 0))
	_click()
	assert(await _wait(func() -> bool: return not is_instance_id_valid(wreckage_id), "empty wreckage player cleanup"))
	await _frames(5)
	_action(&"secondary_action")
	await _frames(4)
	assert(is_instance_valid(await _build(BELT, FIRST, false)))
	assert(_ledger(13, 2, 0, 0))
	_pass("B09", "demolition, wreckage collision, cleanup and paid rebuild")
	await _setup()
	var outside := await _place(BELT, Vector3(-1, 0, 1), true, 3)
	_authorize(outside)
	assert(await _wait(func() -> bool: return authority.c1r_admission_detail == &"footprint_outside_power_coverage", "coverage denied", 180))
	assert(_snap().stock == 15 and _snap().reserved == 0 and adapter._cancel_blueprint_site(outside))
	assert(await _wait(_idle, "cancel uncovered"))
	var incoming := await _build(BELT, Vector3(-5, 0, 2), false, 3) as ConveyorSegment
	var outgoing := await _build(BELT, Vector3(-1, 0, 2), true, 3) as ConveyorSegment
	assert(is_instance_valid(incoming) and is_instance_valid(outgoing))
	var press := await _complete(Vector3(-6.5, 0, 2.5), PRESS)
	var storage := await _complete(Vector3(-3, 0, 2), STORAGE, 3)
	assert(press.get_node("OutputPort").connected_conveyor == incoming and incoming.input_building_port == press.get_node("OutputPort"))
	assert(storage.get_node("InputPort").connected_conveyor == incoming and incoming.output_building_port == storage.get_node("InputPort"))
	assert(storage.get_node("OutputPort").connected_conveyor == outgoing and outgoing.input_building_port == storage.get_node("OutputPort"))
	assert(press.get_node("InputInventory").add_item(INGOT, 2) == 2)
	assert(await _wait(func() -> bool: return outgoing.get_node("CargoInventory").get_amount(AMMO) > 0, "Press through Storage"))
	await _open(KEY_8, false)
	await _aim(SECOND)
	_click()
	assert(authority._original_site() == null and adapter.i2_last_result == &"press_requires_blueprint_mode_P")
	assert(_ledger(5, 10, 1, 1))
	_pass("B10", "Press to Storage to output, reciprocal ports and Press policy")
	return passes == 2

# Test-only endpoint setup for gaps that cannot originate on an integer
# grid. Place the exact ghost through the guarded Direct Build adapter.
func _endpoint(point: Vector3, turns: int) -> ConveyorSegment:
	await _open(KEY_5, false, turns)
	await _aim(Vector3(-7, 0, 5))
	var pose := Transform3D(Basis(Vector3.UP, turns * PI / 2.0), point)
	adapter.placement_ghost.global_transform = pose
	var site := adapter._direct_build_site_at(BELT, pose)
	assert(is_instance_valid(site), str(adapter.i2_last_result))
	assert(await _wait(_idle, "endpoint"))
	return _at(BELT, point) as ConveyorSegment

func _bridge(kind: String, receiver: Vector3, turns: int, center: Vector3) -> bool:
	await _setup()
	var source := await _endpoint(Vector3(-5, 0, 2) if kind == "offset_corner" else FIRST, 3)
	var target := await _endpoint(receiver, turns)
	assert(is_instance_valid(source) and is_instance_valid(target))
	var source_id := source.get_instance_id()
	var cargo := source.get_node("CargoInventory") as InventoryComponent
	assert(cargo.add_item(INGOT, 1) == 1)
	var site := await _place(BELT, center, true, 3)
	assert(is_instance_valid(site))
	var pose := site.global_transform
	var route: Dictionary = authority._u1a_mission_contract.route
	assert(route.kind == kind, str(route))
	assert(source.next_segment == null and target.previous_segment == null)
	_authorize(site)
	assert(await _wait(func() -> bool: return _snap().sealed == 1, "sealed bridge"))
	assert(source.next_segment == null and target.previous_segment == null and cargo.get_amount(INGOT) == 1)
	assert(await _wait(_idle, "paid bridge"))
	var middle := _at(BELT, pose.origin) as ConveyorSegment
	assert(is_instance_valid(middle) and middle.global_transform.is_equal_approx(pose))
	assert(source.get_instance_id() == source_id and source.next_segment == middle and middle.previous_segment == source)
	assert(middle.next_segment == target and target.previous_segment == middle)
	assert(middle.get_node("ConveyorBody/ConveyorBody").disabled == false)
	assert(await _wait(func() -> bool: return target.get_node("CargoInventory").get_amount(INGOT) == 1, "cargo across bridge", 600))
	assert(cargo.get_total_amount() == 0 and _ledger(12, 3, 0, 0))
	return true

func _routes() -> bool:
	assert(await _bridge("bridge", Vector3(-2, 0, 1), 3, Vector3(-3, 0, 1)))
	_pass("B11", "dual-ended bridge and physical cargo")
	assert(await _bridge("fractional_straight", Vector3(-2.4, 0, 1), 3, Vector3(-3.2, 0, 1)))
	_pass("B12", "fractional straight bridge")
	assert(await _bridge("missing", Vector3(-3, 0, 0), 0, Vector3(-3, 0, 1)))
	_pass("B13", "missing corner")
	assert(await _bridge("offset_corner", Vector3(-3.75, 0, 0.75), 0, Vector3(-3.75, 0, 2)))
	_pass("B14", "offset corner")
	return passes == 4

func _connections() -> bool:
	await _setup()
	var original := await _build(BELT, FIRST, false) as ConveyorSegment
	var id := original.get_instance_id()
	var cargo := original.get_node("CargoInventory") as InventoryComponent
	assert(cargo.add_item(INGOT, 1) == 1)
	var shift := InputEventKey.new()
	shift.physical_keycode = KEY_SHIFT
	shift.pressed = true
	Input.parse_input_event(shift)
	await _frames()
	assert(Input.is_physical_key_pressed(KEY_SHIFT))
	var receiver := await _build(BELT, FIRST + Vector3.RIGHT, true, 3) as ConveyorSegment
	shift.pressed = false
	Input.parse_input_event(shift)
	await _frames()
	assert(original.next_segment == null and receiver.previous_segment == null)
	await _aim(FIRST)
	assert(adapter._conversion_only())
	_click()
	assert(adapter.i2_last_result == &"reconnected" and original.get_instance_id() == id and original.next_segment == receiver and receiver.previous_segment == original)
	assert(cargo.get_amount(INGOT) == 1 and _idle() and _ledger(13, 2, 0, 0))
	assert(await _wait(func() -> bool: return receiver.get_node("CargoInventory").get_amount(INGOT) == 1, "converted cargo", 360))
	_pass("B15", "manual placement, free in-place conversion and preserved cargo")
	await _setup()
	original = await _build(BELT, FIRST, true) as ConveyorSegment
	id = original.get_instance_id()
	receiver = await _build(BELT, FIRST + Vector3.RIGHT, false, 3) as ConveyorSegment
	assert(original.get_instance_id() == id and original.next_segment == receiver and receiver.previous_segment == original and _ledger(13, 2, 0, 0))
	_pass("B16", "automatic corner conversion charges only the new segment")
	await _setup()
	var merger := await _build(MERGER, Vector3(-6, 0, 1), false)
	var link := await _build(BELT, Vector3(-5, 0, 1), false, 3) as ConveyorSegment
	var splitter := await _build(SPLITTER, FIRST, true)
	var exit_belt := await _build(BELT, Vector3(-3, 0, 1), false, 3) as ConveyorSegment
	assert(merger.get_node("OutputPort").connected_conveyor == link and link.input_building_port == merger.get_node("OutputPort"))
	assert(splitter.get_node("InputPort").connected_conveyor == link and link.output_building_port == splitter.get_node("InputPort"))
	assert(splitter.get_node("OutputPortA").connected_conveyor == exit_belt and exit_belt.input_building_port == splitter.get_node("OutputPortA"))
	assert(merger.get_node("InputAInventory").add_item(INGOT, 1) == 1)
	assert(await _wait(func() -> bool: return exit_belt.get_node("CargoInventory").get_amount(INGOT) == 1, "working junctions", 600))
	assert(_ledger(9, 6, 0, 0))
	_pass("B17", "working merger and splitter through reciprocal belt ports")
	var loss_id := exit_belt.get_instance_id()
	var health := exit_belt.get_node("ConveyorHealthComponent") as ConveyorHealthComponent
	health.take_damage(health.current_health)
	await _frames(6)
	assert(authority._i2c_c_losses.has(loss_id) and authority._i2c_c_losses[loss_id].cargo.get(INGOT) == 1)
	assert(not is_instance_valid(splitter.get_node("OutputPortA").connected_conveyor) and _ledger(9, 6, 0, 0))
	_pass("B18", "combat loss recovers cargo and retires links without refund")
	return passes == 4

func _run() -> void:
	await get_tree().create_timer(1.5).timeout
	var verified := await _verify()
	if verified:
		print("U1B VERIFIED ", passes)
	elif is_instance_valid(authority):
		print("U1B FAILED ", _snap())
	get_tree().quit(0 if verified else 1)
