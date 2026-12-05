extends "res://tests/power_extension_builder_e3d5c6f_c5p_b3b2_test.gd"

func _completion_fixture() -> Dictionary:
	var x: Dictionary = _fixture()
	var owner: PowerExtensionOwnerC5PB3B = x.owner
	var stock := x.hub.get_node("InventoryComponent") as InventoryComponent
	assert(stock.add_item(INGOT, 10) == 10)
	assert(not owner.enable_extension_completion)
	owner.enable_extension_logistics = true
	owner.enable_extension_construction = true
	owner.enable_extension_completion = true
	assert(owner.configure_logistics())
	x["stock"] = stock
	x["buffer"] = owner._buffer
	x["drone"] = owner._drone
	x["builder"] = owner._builder
	x["escrow"] = owner._escrow
	x["scheduler"] = owner._scheduler
	assert(owner.completion_latched())
	return x

func _build_pole(x: Dictionary) -> PrototypePowerStructure:
	_handoff(x)
	_arrive_builder(x)
	assert(_builder_tick(x) == &"worker_admitted")
	for i: int in range(12):
		_builder_tick(x)
	assert(x.owner.phase == &"built_pending_link" and x.owner.job.state == ConstructionJob.State.COMPLETE)
	assert(x.escrow.held_amount() == 0 and x.escrow.committed_amount() == 2)
	var pole: PrototypePowerStructure = x.owner.completed_pole
	assert(is_instance_valid(pole))
	return pole

func _terminal_tick(x: Dictionary, delta: float = 0.5) -> StringName:
	var before: Vector3 = x.builder.global_position
	var result: StringName = x.owner.step_completion(delta)
	assert(result != &"rejected", "phase=%s diagnostic=%s" % [x.owner.phase, x.owner.diagnostic])
	assert(x.builder.global_position.distance_to(before) <= 2.0 * delta + 0.0001)
	assert(x.stock.get_amount(INGOT) == 8 and x.buffer.get_total_amount() == 0 and x.escrow.committed_amount() == 2 and x.escrow.held_amount() == 0)
	assert(x.drone.global_position == x.owner._home and x.drone.cargo_amount() == 0)
	assert(x.scheduler.active_count() == 0 and x.owner.job.get_progress() == 1.0)
	return result

func _dock_terminal(x: Dictionary) -> void:
	for i: int in range(50):
		if x.owner.phase in [&"completed_docked", &"built_wait_link"]:
			break
		_terminal_tick(x)
	assert(x.owner.phase in [&"completed_docked", &"built_wait_link"])
	assert(x.builder.global_position == x.owner._builder_home)

func _checks() -> void:
	print("START C5P-B3-C1 completed extension and terminal return: 9 labeled sections")
	var x: Dictionary = _builder_fixture()
	await _sync_physics()
	x.owner.enable_extension_completion = true
	assert(not x.owner.completion_latched())
	var pole: PrototypePowerStructure = _build_pole(x)
	await _sync_physics()
	assert(x.owner.step_completion(0.5) == &"rejected" and not x.network._registered(pole.get_power_node()))
	x.scope.free()
	await _sync_physics()
	print("PASS A: default-off completion lane preserves accepted B3-B2 boundary")

	x = _completion_fixture()
	await _sync_physics()
	x.owner.enable_extension_completion = false
	assert(x.owner.completion_latched())
	pole = _build_pole(x)
	var node: ConstructionPowerNetworkNode = pole.get_power_node()
	assert(not x.network._registered(node))
	assert(x.owner.step_completion(0.0) == &"rejected" and x.owner.step_completion(1.1) == &"rejected")
	var before: Vector3 = x.builder.global_position
	assert(_terminal_tick(x) == &"site_exit_wait")
	assert(x.builder.global_position == before and not x.network._registered(node))
	await _sync_physics()
	assert(_terminal_tick(x) == &"builder_return")
	assert(x.network._registered(node) and x.network.is_energized(node) and x.network._nodes.size() == 2 and x.network._edges.size() == 1)
	_dock_terminal(x)
	assert(x.owner.phase == &"completed_docked")
	assert(x.owner.step_completion(0.5) == &"rejected" and x.owner.step(0.5) == &"rejected")
	assert(not x.escrow.commit(x.owner, x.owner._receipt, pole))
	var preview: Dictionary = _preview(x, _at(14.0))
	assert(preview.allowed and preview.anchor == pole)
	assert(not _preview(x, _at(15.0)).allowed)
	x.scope.free()
	await _sync_physics()
	print("PASS B: original site deletion, exactly one registration and link, physical docking and new rooted reach")

	x = _completion_fixture()
	await _sync_physics()
	x.hub.set_service_enabled(false)
	pole = _build_pole(x)
	node = pole.get_power_node()
	await _sync_physics()
	_dock_terminal(x)
	assert(x.owner.phase == &"built_wait_link" and x.network._registered(node) and x.network._nodes.size() == 2 and x.network._edges.is_empty())
	assert(x.network.get_energized_nodes().is_empty() and not _preview(x, _at(14.0)).allowed)
	for i: int in range(4):
		assert(_terminal_tick(x) == &"link_wait")
		assert(x.network._edges.is_empty() and x.builder.global_position == x.owner._builder_home)
	x.hub.set_service_enabled(true)
	assert(_terminal_tick(x) == &"completed_docked")
	assert(x.network._edges.size() == 1 and x.network.is_energized(node) and _preview(x, _at(14.0)).anchor == pole)
	x.scope.free()
	await _sync_physics()
	print("PASS C: service-off registration and empty return; deferred edge retries only after service restoration")

	x = _completion_fixture()
	await _sync_physics()
	assert(x.hub.set_generator_enabled(false))
	pole = _build_pole(x)
	node = pole.get_power_node()
	await _sync_physics()
	_dock_terminal(x)
	assert(x.owner.phase == &"completed_docked" and x.network._edges.size() == 1 and x.network.get_energized_nodes().is_empty())
	assert(_preview(x, _at(14.0)).anchor == pole)
	assert(x.hub.set_generator_enabled(true) and x.network.is_energized(node))
	x.scope.free()
	await _sync_physics()
	print("PASS D: generator outage permits a real operational link but never fabricates generation")

	x = _completion_fixture()
	await _sync_physics()
	x.hub.set_service_enabled(false)
	pole = _build_pole(x)
	await _sync_physics()
	_dock_terminal(x)
	var blocked: ConstructionSite = _site(x, POLE, _at(6.0))
	x.hub.set_service_enabled(true)
	assert(x.owner.step_completion(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.network._edges.is_empty() and x.escrow.committed_amount() == 2)
	assert(is_instance_valid(blocked))
	x.scope.free()
	await _sync_physics()
	print("PASS E: a new overlapping foreign footprint prevents deferred connection")

	x = _completion_fixture()
	await _sync_physics()
	x.hub.set_service_enabled(false)
	pole = _build_pole(x)
	await _sync_physics()
	_dock_terminal(x)
	x.hub.get_power_node().link_range = 5.0
	x.hub.set_service_enabled(true)
	assert(x.owner.step_completion(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.network._edges.is_empty() and x.escrow.committed_amount() == 2)
	x.scope.free()
	await _sync_physics()
	print("PASS F: changed anchor range invalidates pending link without reversing consumed construction")

	x = _completion_fixture()
	await _sync_physics()
	pole = _build_pole(x)
	node = pole.get_power_node()
	await _sync_physics()
	assert(x.network.register_node(node))
	before = x.builder.global_position
	assert(x.owner.step_completion(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.builder.global_position == before and x.network._edges.is_empty() and x.escrow.committed_amount() == 2)
	x.scope.free()
	await _sync_physics()
	print("PASS G: externally registered pole cannot forge the original completion transaction")

	x = _completion_fixture()
	await _sync_physics()
	pole = _build_pole(x)
	await _sync_physics()
	assert(_terminal_tick(x) == &"builder_return")
	x.builder.global_position += Vector3.RIGHT
	before = x.builder.global_position
	assert(x.owner.step_completion(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.builder.global_position == before and x.escrow.committed_amount() == 2 and x.network._edges.size() == 1)
	x.scope.free()
	await _sync_physics()
	print("PASS H: external builder displacement prevents invented terminal docking")

	x = _completion_fixture()
	await _sync_physics()
	x.hub.set_service_enabled(false)
	pole = _build_pole(x)
	await _sync_physics()
	_dock_terminal(x)
	var health: BuildingHealthComponent = pole.get_health()
	assert(health.take_damage(health.current_health) > 0)
	x.hub.set_service_enabled(true)
	assert(x.owner.step_completion(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.network._edges.is_empty() and x.escrow.committed_amount() == 2 and not _preview(x, _at(14.0)).allowed)
	x.scope.free()
	print("PASS I: destroyed completed pole never gains pending link or new expansion authority")
	print("C5P-B3-C1 COMPLETION PASSED: 9/9 labeled sections")
