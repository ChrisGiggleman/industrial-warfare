extends "res://tests/power_extension_completion_e3d5c6f_c5p_b3c1_test.gd"

func _recovery_fixture() -> Dictionary:
	var x: Dictionary = _fixture()
	var owner: PowerExtensionOwnerC5PB3B = x.owner
	var stock := x.hub.get_node("InventoryComponent") as InventoryComponent
	assert(stock.add_item(INGOT, 10) == 10)
	assert(not owner.enable_extension_recovery)
	owner.enable_extension_logistics = true
	owner.enable_extension_construction = true
	owner.enable_extension_completion = true
	owner.enable_extension_recovery = true
	assert(owner.configure_logistics())
	x["stock"] = stock
	x["buffer"] = owner._buffer
	x["drone"] = owner._drone
	x["builder"] = owner._builder
	x["escrow"] = owner._escrow
	x["scheduler"] = owner._scheduler
	assert(owner.recovery_latched())
	return x

func _recovery_tick(x: Dictionary, delta: float = 0.5, total: int = 10) -> StringName:
	var old_logistics: Vector3 = x.drone.global_position
	var old_builder: Vector3 = x.builder.global_position
	var result: StringName = x.owner.step_recovery(delta)
	assert(result != &"rejected", "phase=%s diagnostic=%s" % [x.owner.phase, x.owner.diagnostic])
	assert(x.drone.global_position.distance_to(old_logistics) <= 2.0 * delta + 0.0001)
	assert(x.builder.global_position.distance_to(old_builder) <= 2.0 * delta + 0.0001)
	assert(x.stock.get_amount(INGOT) + x.buffer.get_amount(INGOT) + x.drone.cargo_amount() + x.escrow.held_amount() == total)
	assert(x.owner.job.state == ConstructionJob.State.CANCELLED and is_equal_approx(x.owner.job.get_progress(), x.owner._cancel_progress))
	assert(x.scheduler.active_count() == 0 and x.escrow.committed_amount() == 0)
	assert(x.network._nodes.size() == 1 and x.network._edges.is_empty())
	assert(not is_instance_valid(x.owner.completed_pole))
	return result

func _finish_recovery(x: Dictionary, total: int = 10) -> void:
	for i: int in range(100):
		if x.owner.phase == &"cancelled_docked":
			break
		_recovery_tick(x, 0.5, total)
	assert(x.owner.phase == &"cancelled_docked")
	assert(x.drone.global_position == x.owner._home and x.builder.global_position == x.owner._builder_home)
	assert(x.stock.get_amount(INGOT) == total and x.drone.cargo_amount() == 0 and x.buffer.get_total_amount() == 0 and x.escrow.held_amount() == 0)
	assert(x.stock.get_reserved_amount(INGOT) == 0 and x.owner._cancel_deposited)
	assert(x.owner.step_recovery(0.5) == &"rejected" and x.owner.step(0.5) == &"rejected" and not x.owner.cancel_extension())

func _checks() -> void:
	print("START C5P-B3-C2 physical cancellation recovery: 10 labeled sections")
	var x: Dictionary = _completion_fixture()
	await _sync_physics()
	x.owner.enable_extension_recovery = true
	assert(not x.owner.recovery_latched())
	_handoff(x)
	assert(x.owner.cancel_builder() and x.owner.phase == &"cancelled_pending_recovery")
	assert(x.owner.step_recovery(0.5) == &"rejected" and x.escrow.held_amount() == 2)
	x.scope.free()
	await _sync_physics()
	print("PASS A: default-off recovery lane preserves accepted earlier terminal boundary")

	x = _recovery_fixture()
	await _sync_physics()
	x.owner.enable_extension_recovery = false
	assert(x.owner.recovery_latched())
	assert(x.owner.begin(_at(6.0)))
	assert(x.owner.cancel_extension())
	assert(x.owner.phase == &"cancelled" and x.stock.get_amount(INGOT) == 10 and x.stock.get_reserved_amount(INGOT) == 0)
	assert(x.owner.step_recovery(0.5) == &"rejected")
	x.scope.free()
	await _sync_physics()
	print("PASS B: pre-pickup cancellation releases only the original reservation")

	x = _recovery_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	assert(_bounded_tick(x) == &"picked_up")
	assert(_bounded_tick(x) == &"flight")
	x.hub.set_service_enabled(false)
	var old_pos: Vector3 = x.drone.global_position
	assert(x.owner.cancel_extension())
	assert(x.owner.step_recovery(0.0) == &"rejected" and x.owner.step_recovery(1.1) == &"rejected")
	assert(_recovery_tick(x) == &"site_exit_wait")
	assert(x.drone.global_position == old_pos and x.stock.get_amount(INGOT) == 8)
	await _sync_physics()
	_finish_recovery(x)
	assert(x.network.get_energized_nodes().is_empty())
	x.scope.free()
	await _sync_physics()
	print("PASS C: loaded outbound cancellation physically returns the exact cargo during blackout")

	x = _recovery_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	for i: int in range(50):
		if x.owner.phase == &"returning":
			break
		_bounded_tick(x)
	assert(x.owner.phase == &"returning" and x.buffer.get_amount(INGOT) == 2 and x.drone.global_position == x.owner._hover)
	assert(_bounded_tick(x) == &"return")
	assert(x.owner.cancel_extension())
	await _sync_physics()
	var seen_empty: bool = false
	var seen_collection: bool = false
	for i: int in range(100):
		if x.owner.phase == &"cancelled_docked":
			break
		var result: StringName = _recovery_tick(x)
		if result == &"empty_return":
			seen_empty = true
		if result == &"collected":
			seen_collection = true
			assert(x.drone.global_position == x.owner._cancel_hover and x.buffer.get_total_amount() == 0)
	assert(seen_empty and seen_collection)
	_finish_recovery(x)
	x.scope.free()
	await _sync_physics()
	print("PASS D: staged cancellation completes empty return then physically collects the bill")

	x = _recovery_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	_deliver_and_dock(x)
	assert(x.owner.cancel_extension())
	await _sync_physics()
	_finish_recovery(x)
	assert(x.escrow.recovered_amount() == 0)
	x.scope.free()
	await _sync_physics()
	print("PASS E: docked staged cancellation never requires or fabricates escrow")

	x = _recovery_fixture()
	await _sync_physics()
	_handoff(x)
	_arrive_builder(x)
	assert(_builder_tick(x) == &"worker_admitted")
	assert(_builder_tick(x) == &"work")
	var progress: float = x.owner.job.get_progress()
	var receipt: RefCounted = x.owner._receipt
	x.hub.set_service_enabled(false)
	assert(x.owner.cancel_builder())
	assert(x.escrow.held_amount() == 2 and x.scheduler.active_count() == 0)
	assert(not x.escrow.collect_cancelled(x.owner, receipt, x.owner.job, x.buffer))
	await _sync_physics()
	var returned: bool = false
	var collected: bool = false
	for i: int in range(100):
		if x.owner.phase == &"cancelled_docked":
			break
		var result: StringName = _recovery_tick(x)
		if result == &"builder_return":
			returned = true
		if result == &"collected":
			collected = true
			assert(x.builder.global_position == x.owner._builder_home and x.drone.global_position == x.owner._cancel_hover)
			assert(x.escrow.recovered_amount() == 2 and x.escrow.held_amount() == 0)
	assert(returned and collected and is_equal_approx(x.owner.job.get_progress(), progress))
	_finish_recovery(x)
	assert(not x.escrow.collect_cancelled(x.owner, receipt, x.owner.job, x.buffer))
	x.scope.free()
	await _sync_physics()
	print("PASS F: sealed cancellation returns builder first, collects original escrow once and preserves progress")

	x = _recovery_fixture()
	await _sync_physics()
	_handoff(x)
	assert(_builder_tick(x) == &"builder_flight")
	assert(x.owner.cancel_builder())
	await _sync_physics()
	x.stock.max_capacity = 8
	for i: int in range(100):
		if x.owner.phase == &"recovery_deposit":
			break
		_recovery_tick(x)
	assert(x.owner.phase == &"recovery_deposit" and x.drone.global_position == x.owner._home)
	for i: int in range(4):
		assert(_recovery_tick(x) == &"capacity_wait")
		assert(x.drone.cargo_amount() == 2 and x.stock.get_amount(INGOT) == 8)
	x.stock.max_capacity = 10
	assert(_recovery_tick(x) == &"recovered")
	_finish_recovery(x)
	x.scope.free()
	await _sync_physics()
	print("PASS G: cancelled outbound builder returns and full destination retains cargo until capacity restored")

	x = _recovery_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	assert(_bounded_tick(x) == &"picked_up")
	assert(_bounded_tick(x) == &"flight")
	assert(x.owner.cancel_extension())
	await _sync_physics()
	x.stock.max_capacity = 10
	assert(x.stock.add_item(INGOT, 2) == 2)
	for i: int in range(100):
		if x.owner.phase == &"recovery_deposit":
			break
		_recovery_tick(x, 0.5, 12)
	assert(_recovery_tick(x, 0.5, 12) == &"capacity_wait")
	assert(x.stock.remove_item(INGOT, 2))
	_finish_recovery(x)
	x.scope.free()
	await _sync_physics()
	print("PASS H: live stock changes are not alternate-destination permission; exact refund waits for real space")

	x = _recovery_fixture()
	await _sync_physics()
	_handoff(x)
	_arrive_builder(x)
	assert(_builder_tick(x) == &"worker_admitted")
	assert(x.owner.job.cancel())
	await _sync_physics()
	assert(x.owner.step_recovery(0.5) == &"rejected" and not x.owner.cancel_extension())
	assert(x.owner.step(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.escrow.held_amount() == 2 and x.stock.get_amount(INGOT) == 8)
	x.scope.free()
	await _sync_physics()
	print("PASS I: external cancellation without terminal ticket cannot collect or refund escrow")

	x = _recovery_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	assert(_bounded_tick(x) == &"picked_up")
	assert(_bounded_tick(x) == &"flight")
	assert(x.owner.cancel_extension())
	await _sync_physics()
	var health: BuildingHealthComponent = x.hub.get_health()
	assert(health.take_damage(health.current_health) > 0)
	old_pos = x.drone.global_position
	assert(x.owner.step_recovery(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.drone.global_position == old_pos and x.drone.cargo_amount() == 2 and x.stock.get_amount(INGOT) == 8)
	x.scope.free()
	print("PASS J: destroyed original hub blocks terminal movement and preserves loaded custody")
	print("C5P-B3-C2 RECOVERY PASSED: 10/10 labeled sections")
