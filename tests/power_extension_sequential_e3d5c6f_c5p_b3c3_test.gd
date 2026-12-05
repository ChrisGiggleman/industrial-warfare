extends "res://tests/power_extension_cancel_recovery_e3d5c6f_c5p_b3c2_test.gd"

func _sequential_fixture() -> Dictionary:
	var x: Dictionary = _fixture()
	var owner: PowerExtensionOwnerC5PB3B = x.owner
	var stock := x.hub.get_node("InventoryComponent") as InventoryComponent
	assert(stock.add_item(INGOT, 10) == 10)
	assert(not owner.enable_extension_sequential)
	owner.enable_extension_logistics = true
	owner.enable_extension_construction = true
	owner.enable_extension_completion = true
	owner.enable_extension_recovery = true
	owner.enable_extension_sequential = true
	assert(owner.configure_logistics() and owner.sequential_latched())
	x["stock"] = stock
	x["buffer"] = owner._buffer
	x["drone"] = owner._drone
	x["builder"] = owner._builder
	x["escrow"] = owner._escrow
	x["scheduler"] = owner._scheduler
	return x

func _seq_tick(x: Dictionary, lane: StringName, delta: float = 1.0) -> StringName:
	var logistics_before: Vector3 = x.drone.global_position
	var builder_before: Vector3 = x.builder.global_position
	var result: StringName
	match lane:
		&"work":
			result = x.owner.step(delta)
		&"completion":
			result = x.owner.step_completion(delta)
		&"recovery":
			result = x.owner.step_recovery(delta)
	assert(result != &"rejected", "phase=%s diagnostic=%s" % [x.owner.phase, x.owner.diagnostic])
	assert(x.drone.global_position.distance_to(logistics_before) <= 2.0 * delta + 0.0001)
	assert(x.builder.global_position.distance_to(builder_before) <= 2.0 * delta + 0.0001)
	assert(x.stock.get_amount(INGOT) + x.buffer.get_amount(INGOT) + x.drone.cargo_amount() + x.escrow.held_amount() + x.escrow.committed_amount() + x.owner.historical_consumed_amount() == 10)
	return result

func _seq_build(x: Dictionary, placement: Transform3D) -> PrototypePowerStructure:
	assert(x.owner.begin(placement))
	for i: int in range(100):
		if x.owner.phase == &"built_pending_link":
			break
		_seq_tick(x, &"work")
	assert(x.owner.phase == &"built_pending_link" and x.owner.job.state == ConstructionJob.State.COMPLETE)
	assert(x.escrow.committed_amount() == 2 and x.scheduler.active_count() == 0)
	return x.owner.completed_pole

func _seq_dock(x: Dictionary) -> void:
	await _sync_physics()
	for i: int in range(100):
		if x.owner.phase in [&"completed_docked", &"built_wait_link"]:
			break
		_seq_tick(x, &"completion")
	assert(x.owner.phase in [&"completed_docked", &"built_wait_link"])
	assert(x.builder.global_position == x.owner._builder_home and x.drone.global_position == x.owner._home)

func _seq_reset(x: Dictionary) -> void:
	var old_job: GuardedPowerExtensionJobC5PB3B = x.owner.job
	var ticket: RefCounted = x.owner._ticket
	var receipt: RefCounted = x.owner._receipt
	assert(not x.owner.reset_for_next_mission(RefCounted.new(), old_job))
	assert(not x.policy.reset_mission(x.owner, ticket, old_job))
	assert(not x.escrow.reset_mission(x.owner, ticket, old_job))
	assert(not x.scheduler.reset_mission(x.owner, ticket, old_job))
	assert(x.owner.reset_for_next_mission(ticket, old_job))
	assert(x.owner.phase == &"idle" and x.owner.job == null and x.owner._ticket == null)
	assert(x.escrow.held_amount() == 0 and x.escrow.committed_amount() == 0 and x.escrow.recovered_amount() == 0)
	assert(x.scheduler.active_count() == 0 and x.scheduler._job == null)
	assert(not x.owner.reset_for_next_mission(ticket, old_job))
	assert(not old_job.advance_extension(x.owner, 1.0) and not old_job.grant_extension_slot(x.owner, x.scheduler))
	assert(not x.escrow.collect_cancelled(x.owner, receipt, old_job, x.buffer))
	assert(not x.policy.revalidate(x.owner, ticket, POLE, _at(6.0)))

func _checks() -> void:
	print("START C5P-B3-C3 sequential extension construction: 10 labeled sections")
	var x: Dictionary = _recovery_fixture()
	await _sync_physics()
	x.owner.enable_extension_sequential = true
	assert(not x.owner.sequential_latched())
	var pole: PrototypePowerStructure = _seq_build(x, _at(6.0))
	await _seq_dock(x)
	assert(x.owner.phase == &"completed_docked" and not x.owner.reset_for_next_mission(x.owner._ticket, x.owner.job))
	x.scope.free()
	await _sync_physics()
	print("PASS A: default-off sequential mode and immutable earlier configuration")

	x = _sequential_fixture()
	await _sync_physics()
	x.owner.enable_extension_sequential = false
	assert(x.owner.sequential_latched())
	assert(x.policy.admit(x.owner, POLE, _at(6.0)) == null)
	assert(not x.owner.begin(_at(14.0)))
	assert(x.owner.begin(_at(6.0)))
	assert(not x.owner.begin(_at(14.0)) and not _preview(x, _at(14.0)).allowed)
	assert(not x.owner.reset_for_next_mission(x.owner._ticket, x.owner.job))
	for i: int in range(100):
		if x.owner.phase == &"built_pending_link":
			break
		_seq_tick(x, &"work")
	pole = x.owner.completed_pole
	assert(not x.owner.reset_for_next_mission(x.owner._ticket, x.owner.job))
	assert(x.policy.completed_relay_count() == 0 and not _preview(x, _at(14.0)).allowed)
	await _seq_dock(x)
	assert(x.owner.phase == &"completed_docked" and x.policy.completed_relay_count() == 1)
	assert(_preview(x, _at(14.0)).anchor == pole)
	var first_job: GuardedPowerExtensionJobC5PB3B = x.owner.job
	var first_ticket: RefCounted = x.owner._ticket
	var first_receipt: RefCounted = x.owner._receipt
	_seq_reset(x)
	assert(x.owner.historical_consumed_amount() == 2 and x.stock.get_amount(INGOT) == 8)
	print("PASS B: unfinished and unsettled missions cannot authorize expansion or reset; exact completed relay archived")

	var second: PrototypePowerStructure = _seq_build(x, _at(14.0))
	assert(x.owner.job != first_job and x.owner._ticket != first_ticket and x.owner._receipt != first_receipt)
	assert(not x.escrow.commit(x.owner, first_receipt, second))
	assert(not first_job.advance_extension(x.owner, 1.0))
	await _seq_dock(x)
	assert(x.owner.phase == &"completed_docked" and x.policy.completed_relay_count() == 2)
	assert(x.network._nodes.size() == 3 and x.network._edges.size() == 2)
	assert(x.network.is_energized(pole.get_power_node()) and x.network.is_energized(second.get_power_node()))
	assert(_preview(x, _at(22.0)).anchor == second and not _preview(x, _at(23.0)).allowed)
	_seq_reset(x)
	assert(x.owner.historical_consumed_amount() == 4 and x.stock.get_amount(INGOT) == 6)
	print("PASS C: same drones physically complete second relay beyond original hub range with fresh job and exact second bill")

	assert(x.owner.begin(_at(22.0)))
	for i: int in range(100):
		if x.owner.phase == &"building":
			break
		_seq_tick(x, &"work")
	assert(x.owner.phase == &"building")
	assert(_seq_tick(x, &"work") == &"work")
	assert(x.owner.cancel_builder())
	assert(not x.owner.reset_for_next_mission(x.owner._ticket, x.owner.job))
	await _sync_physics()
	for i: int in range(100):
		if x.owner.phase == &"cancelled_docked":
			break
		_seq_tick(x, &"recovery")
	assert(x.owner.phase == &"cancelled_docked")
	assert(x.stock.get_amount(INGOT) == 6 and x.network._nodes.size() == 3 and x.network._edges.size() == 2)
	_seq_reset(x)
	assert(x.owner.historical_consumed_amount() == 4 and x.policy.completed_relay_count() == 2)
	var third: PrototypePowerStructure = _seq_build(x, _at(22.0))
	await _seq_dock(x)
	assert(x.owner.phase == &"completed_docked" and x.network.is_energized(third.get_power_node()))
	_seq_reset(x)
	assert(x.owner.historical_consumed_amount() == 6 and x.stock.get_amount(INGOT) == 4 and x.policy.completed_relay_count() == 3)
	assert(x.network._nodes.size() == 4 and x.network._edges.size() == 3)
	assert(x.owner.completed_mission_count() == 4)
	x.scope.free()
	await _sync_physics()
	print("PASS D: cancelled third mission refunds once; same fleet retries and completes third relay without double debit")

	x = _sequential_fixture()
	await _sync_physics()
	x.hub.set_service_enabled(false)
	pole = _seq_build(x, _at(6.0))
	await _seq_dock(x)
	assert(x.owner.phase == &"built_wait_link" and x.policy.completed_relay_count() == 0)
	assert(not x.owner.reset_for_next_mission(x.owner._ticket, x.owner.job) and not x.owner.begin(_at(14.0)))
	assert(not _preview(x, _at(14.0)).allowed)
	x.hub.set_service_enabled(true)
	assert(_seq_tick(x, &"completion") == &"completed_docked")
	_seq_reset(x)
	assert(x.owner.begin(_at(14.0)))
	assert(x.owner.cancel_extension())
	assert(not x.owner.reset_for_next_mission(x.owner._ticket, x.owner.job))
	await _sync_physics()
	_seq_reset(x)
	assert(x.stock.get_amount(INGOT) == 8 and x.owner.historical_consumed_amount() == 2)
	x.scope.free()
	await _sync_physics()
	print("PASS E: deferred link blocks reuse until restored; pre-pickup cancellation resets only after site exit")

	x = _sequential_fixture()
	await _sync_physics()
	var foreign: PrototypePowerStructure = _pole(x, Vector3(8.0, 0.0, 0.0))
	assert(x.network.link_nodes(x.hub.get_power_node(), foreign.get_power_node()))
	await _sync_physics()
	assert(x.network.is_energized(foreign.get_power_node()))
	assert(not _preview(x, _at(16.0)).allowed and not x.owner.begin(_at(16.0)))
	assert(x.policy.completed_relay_count() == 0)
	x.scope.free()
	await _sync_physics()
	print("PASS F: externally built canonical registered linked relay is not construction provenance")

	x = _sequential_fixture()
	await _sync_physics()
	pole = _seq_build(x, _at(6.0))
	await _seq_dock(x)
	_seq_reset(x)
	second = _seq_build(x, _at(14.0))
	await _seq_dock(x)
	_seq_reset(x)
	assert(x.network.unlink_nodes(x.hub.get_power_node(), pole.get_power_node()))
	var shortcut: PrototypePowerStructure = _pole(x, Vector3(7.0, 0.0, 0.0))
	assert(x.network.link_nodes(x.hub.get_power_node(), shortcut.get_power_node()))
	assert(x.network.link_nodes(shortcut.get_power_node(), second.get_power_node()))
	await _sync_physics()
	assert(x.network.is_energized(second.get_power_node()))
	assert(not _preview(x, _at(22.0)).allowed)
	assert(not x.owner.begin(_at(22.0)))
	assert(x.network.link_nodes(x.hub.get_power_node(), pole.get_power_node()))
	assert(_preview(x, _at(22.0)).anchor == second)
	var health: BuildingHealthComponent = pole.get_health()
	assert(health.take_damage(health.current_health) > 0)
	assert(not _preview(x, _at(22.0)).allowed)
	x.scope.free()
	await _sync_physics()
	print("PASS G: original parent-edge provenance, disconnect and destroyed relay defeat external shortcut")

	x = _sequential_fixture()
	await _sync_physics()
	pole = _seq_build(x, _at(6.0))
	await _seq_dock(x)
	_seq_reset(x)
	pole.global_position += Vector3.RIGHT
	assert(not _preview(x, _at(14.0)).allowed)
	pole.global_position -= Vector3.RIGHT
	await _sync_physics()
	assert(_preview(x, _at(14.0)).anchor == pole)
	pole.get_power_node().link_range = 9.0
	assert(not _preview(x, _at(14.0)).allowed)
	x.scope.free()
	await _sync_physics()
	print("PASS H: archived relay transform and configured node identity/range remain pinned")

	x = _sequential_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	assert(_seq_tick(x, &"work") == &"picked_up")
	assert(x.owner.cancel_extension())
	await _sync_physics()
	x.stock.max_capacity = 8
	for i: int in range(100):
		if x.owner.phase == &"recovery_deposit":
			break
		_seq_tick(x, &"recovery")
	assert(_seq_tick(x, &"recovery") == &"capacity_wait")
	assert(not x.owner.reset_for_next_mission(x.owner._ticket, x.owner.job) and not x.owner.begin(_at(7.0)))
	x.stock.max_capacity = 10
	assert(_seq_tick(x, &"recovery") == &"recovered")
	_seq_reset(x)
	assert(x.stock.get_amount(INGOT) == 10 and x.owner.historical_consumed_amount() == 0)
	assert(x.owner.begin(_at(7.0)))
	assert(x.owner.cancel_extension())
	await _sync_physics()
	_seq_reset(x)
	x.scope.free()
	await _sync_physics()
	print("PASS I: blocked refund prevents reset and new reservation until physical settlement")

	x = _sequential_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	assert(_seq_tick(x, &"work") == &"picked_up")
	assert(x.owner.job.cancel())
	await _sync_physics()
	assert(x.owner.step(1.0) == &"rejected" and x.owner.phase == &"quarantine")
	assert(not x.owner.reset_for_next_mission(x.owner._ticket, x.owner.job))
	assert(not x.owner.begin(_at(7.0)) and x.drone.cargo_amount() == 2 and x.stock.get_amount(INGOT) == 8)
	x.scope.free()
	print("PASS J: unticketed cancellation and quarantine cannot erase outstanding custody or rearm fleet")
	print("C5P-B3-C3 SEQUENTIAL PASSED: 10/10 labeled sections")
