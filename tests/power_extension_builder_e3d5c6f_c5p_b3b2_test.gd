extends "res://tests/power_extension_logistics_e3d5c6f_c5p_b3b1_test.gd"

func _builder_fixture() -> Dictionary:
	var x: Dictionary = _fixture()
	var owner: PowerExtensionOwnerC5PB3B = x.owner
	var stock := x.hub.get_node("InventoryComponent") as InventoryComponent
	assert(stock.add_item(INGOT, 10) == 10)
	assert(not owner.enable_extension_construction)
	owner.enable_extension_logistics = true
	owner.enable_extension_construction = true
	assert(owner.configure_logistics())
	x["stock"] = stock
	x["buffer"] = owner._buffer
	x["drone"] = owner._drone
	x["builder"] = owner._builder
	x["escrow"] = owner._escrow
	x["scheduler"] = owner._scheduler
	assert(owner.construction_latched())
	return x

func _builder_tick(x: Dictionary, delta: float = 0.5) -> StringName:
	var before: Vector3 = x.builder.global_position
	var result: StringName = x.owner.step(delta)
	assert(result != &"rejected", "phase=%s diagnostic=%s" % [x.owner.phase, x.owner.diagnostic])
	assert(x.builder.global_position.distance_to(before) <= 2.0 * delta + 0.0001)
	assert(x.stock.get_amount(INGOT) + x.buffer.get_amount(INGOT) + x.drone.cargo_amount() + x.escrow.held_amount() + x.escrow.committed_amount() == 10)
	return result

func _handoff(x: Dictionary) -> void:
	assert(x.owner.begin(_at(6.0)))
	_deliver_and_dock(x)
	assert(_builder_tick(x) == &"builder_handoff")

func _arrive_builder(x: Dictionary) -> void:
	for i: int in range(50):
		if x.owner.phase == &"builder_at_site":
			break
		assert(_builder_tick(x) == &"builder_flight")
	assert(x.owner.phase == &"builder_at_site" and x.builder.global_position == x.owner._hover)
	assert(x.scheduler.active_count() == 0 and x.owner.job.get_progress() == 0.0)

func _checks() -> void:
	print("START C5P-B3-B2 guarded extension builder: 10 labeled sections")
	var x: Dictionary = _logistics_fixture()
	await _sync_physics()
	x.owner.enable_extension_construction = true
	assert(not x.owner.construction_latched())
	assert(x.owner.begin(_at(6.0)))
	_deliver_and_dock(x)
	assert(x.owner.step(0.5) == &"await_builder")
	assert(not x.owner.job.grant_extension_slot(x.owner, x.scope))
	x.scope.free()
	await _sync_physics()
	print("PASS A: default-off construction lane and immutable logistics-only compatibility")

	x = _builder_fixture()
	await _sync_physics()
	x.owner.enable_extension_construction = false
	assert(x.owner.construction_latched())
	assert(x.owner.begin(_at(6.0)))
	assert(x.escrow.seal(x.owner, x.owner.site, x.buffer) == null)
	assert(not x.scheduler.grant(x.owner, x.owner.job, x.builder))
	assert(not x.owner.job.grant_extension_slot(x.owner, x.scheduler))
	assert(not x.owner.job.advance_extension(x.owner, 0.5))
	assert(_bounded_tick(x) == &"picked_up")
	assert(x.escrow.held_amount() == 0 and x.builder.global_position == x.owner._builder_home)
	_deliver_and_dock(x)
	assert(x.buffer.get_amount(INGOT) == 2 and x.escrow.held_amount() == 0)
	assert(_builder_tick(x) == &"builder_handoff")
	assert(x.escrow.held_amount() == 2 and x.buffer.get_total_amount() == 0 and x.stock.get_amount(INGOT) == 8)
	assert(x.escrow.seal(x.owner, x.owner.site, x.buffer) == null)
	assert(not x.escrow.commit(x.owner, x.owner._receipt, x.builder))
	print("PASS B: physical delivery and empty docking precede exact once-only escrow seal")

	x.hub.set_service_enabled(false)
	assert(x.network.get_energized_nodes().is_empty())
	assert(x.owner.step(0.0) == &"rejected" and x.owner.step(1.1) == &"rejected")
	_arrive_builder(x)
	assert(x.owner.job.state == ConstructionJob.State.QUEUED)
	assert(not x.scheduler.grant(x.owner, x.owner.job, x.builder))
	assert(not x.owner.job.set_availability(false, true, true))
	assert(not x.owner.job.grant_extension_slot(x.owner, x.scheduler))
	var observations: Array[bool] = []
	var callback := func(state: int) -> void:
		if state == ConstructionJob.State.CONSTRUCTING:
			observations.append(x.owner.step(0.5) == &"rejected")
			observations.append(not x.owner.job.grant_extension_slot(x.owner, x.scheduler))
			observations.append(not x.owner.job.advance_extension(x.owner, 0.5))
			x.owner.job.advance(0.5)
	x.owner.job.state_changed.connect(callback)
	assert(_builder_tick(x) == &"worker_admitted")
	assert(observations == [true, true, true] and x.owner.job.get_progress() == 0.0)
	x.owner.job.state_changed.disconnect(callback)
	assert(x.scheduler.active_count() == 1 and not x.owner.job._power_available)
	print("PASS C: bounded physical builder arrival and one slot grant during electrical outage; no reentry")

	assert(_builder_tick(x) == &"work")
	var progress: float = x.owner.job.get_progress()
	assert(is_equal_approx(progress, 0.5 / 6.0))
	x.owner.job.advance(2.0)
	assert(not x.owner.job.advance_extension(x.owner, 0.5) and not x.owner.job.set_work_multiplier(5.0))
	assert(is_equal_approx(x.owner.job.get_progress(), progress))
	x.hub.set_service_enabled(true)
	assert(x.hub.set_generator_enabled(false))
	assert(_builder_tick(x, 1.0) == &"work")
	assert(is_equal_approx(x.owner.job.get_progress(), 1.5 / 6.0))
	assert(x.network._nodes.size() == 1 and x.network._edges.is_empty() and x.network.get_energized_nodes().is_empty())
	print("PASS D: exact controlled elapsed work through repeated electrical outages without synthetic power")

	var original: WeakRef = weakref(x.owner.site)
	for i: int in range(20):
		if x.owner.phase == &"built_pending_link":
			break
		_builder_tick(x, 0.5)
	assert(x.owner.phase == &"built_pending_link" and x.owner.job.state == ConstructionJob.State.COMPLETE)
	assert(x.escrow.held_amount() == 0 and x.escrow.committed_amount() == 2 and x.scheduler.active_count() == 0)
	var pole: PrototypePowerStructure = x.owner.completed_pole
	assert(is_instance_valid(pole) and pole.scene_file_path == POLE.building_scene.resource_path and pole.global_transform == _at(6.0))
	assert(pole.rated_generation == 0 and not x.network._registered(pole.get_power_node()))
	assert(not x.escrow.commit(x.owner, x.owner._receipt, pole))
	assert(x.owner.step(0.5) == &"rejected")
	await _sync_physics()
	assert(original.get_ref() == null and is_instance_valid(pole))
	assert(x.network._nodes.size() == 1 and x.network._edges.is_empty())
	x.scope.free()
	await _sync_physics()
	print("PASS E: genuine six-second completion and one escrow commit; grid registration remains pending")

	x = _builder_fixture()
	await _sync_physics()
	_handoff(x)
	_arrive_builder(x)
	assert(_builder_tick(x) == &"worker_admitted")
	assert(_builder_tick(x) == &"work")
	progress = x.owner.job.get_progress()
	var before: Vector3 = x.builder.global_position
	x.hub.get_power_node().link_range = 5.0
	assert(x.owner.step(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.owner.job.state == ConstructionJob.State.PAUSED and x.scheduler.active_count() == 0)
	assert(x.builder.global_position == before and is_equal_approx(x.owner.job.get_progress(), progress))
	assert(x.escrow.held_amount() == 2 and x.stock.get_amount(INGOT) == 8)
	x.scope.free()
	await _sync_physics()
	print("PASS F: invalid anchor revokes active slot and freezes exact progress and escrow")

	x = _builder_fixture()
	await _sync_physics()
	_handoff(x)
	assert(_builder_tick(x) == &"builder_flight")
	x.builder.global_position += Vector3.RIGHT
	before = x.builder.global_position
	assert(x.owner.step(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.builder.global_position == before and x.escrow.held_amount() == 2 and x.scheduler.active_count() == 0)
	x.scope.free()
	await _sync_physics()
	print("PASS G: displaced construction drone cannot forge physical arrival or work")

	x = _builder_fixture()
	await _sync_physics()
	_handoff(x)
	_arrive_builder(x)
	assert(_builder_tick(x) == &"worker_admitted")
	assert(_builder_tick(x) == &"work")
	progress = x.owner.job.get_progress()
	assert(x.owner.cancel_builder())
	assert(x.owner.job.state == ConstructionJob.State.CANCELLED and x.scheduler.active_count() == 0)
	assert(x.owner.phase == &"cancelled_pending_recovery" and x.escrow.held_amount() == 2)
	assert(x.owner.step(0.5) == &"rejected" and not x.owner.cancel_builder())
	assert(is_equal_approx(x.owner.job.get_progress(), progress) and x.stock.get_amount(INGOT) == 8)
	assert(not is_instance_valid(x.owner.completed_pole))
	x.scope.free()
	await _sync_physics()
	print("PASS H: controlled cancellation wins, revokes slot and retains escrow for later physical recovery")

	x = _builder_fixture()
	await _sync_physics()
	_handoff(x)
	_arrive_builder(x)
	assert(_builder_tick(x) == &"worker_admitted")
	assert(_builder_tick(x) == &"work")
	progress = x.owner.job.get_progress()
	original = weakref(x.owner.site)
	x.owner.site.queue_free()
	await _sync_physics()
	assert(original.get_ref() == null)
	assert(x.owner.step(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.escrow.held_amount() == 2 and x.scheduler.active_count() == 0 and is_equal_approx(x.owner.job.get_progress(), progress))
	assert(x.owner.job.state != ConstructionJob.State.CANCELLED and x.stock.get_amount(INGOT) == 8)
	x.scope.free()
	await _sync_physics()
	print("PASS I: unexpected site loss retains sealed bill without inventing terminal recovery")

	x = _builder_fixture()
	await _sync_physics()
	_handoff(x)
	_arrive_builder(x)
	assert(_builder_tick(x) == &"worker_admitted")
	x.scheduler.revoke()
	assert(x.owner.step(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.owner.job.get_progress() == 0.0 and x.escrow.held_amount() == 2)
	assert(not x.owner.job.grant_extension_slot(x.owner, x.scheduler))
	x.scope.free()
	print("PASS J: revoked slot cannot be regranted by stale readiness or direct work")
	print("C5P-B3-B2 BUILDER PASSED: 10/10 labeled sections")
