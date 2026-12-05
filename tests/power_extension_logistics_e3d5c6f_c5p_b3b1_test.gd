extends "res://tests/bounded_power_extension_placement_e3d5c6f_c5p_b3a_test.gd"

func _logistics_fixture() -> Dictionary:
	var x: Dictionary = _fixture()
	var owner: PowerExtensionOwnerC5PB3B = x.owner
	var stock := x.hub.get_node("InventoryComponent") as InventoryComponent
	assert(stock.add_item(INGOT, 10) == 10)
	assert(not owner.enable_extension_logistics and not owner.configure_logistics())
	owner.enable_extension_logistics = true
	assert(owner.configure_logistics() and not owner.configure_logistics())
	x["stock"] = stock
	x["buffer"] = owner._buffer
	x["drone"] = owner._drone
	return x

func _bounded_tick(x: Dictionary, delta: float = 0.5) -> StringName:
	var before: Vector3 = x.drone.global_position
	var result: StringName = x.owner.step(delta)
	assert(result != &"rejected", "phase=%s diagnostic=%s" % [x.owner.phase, x.owner.diagnostic])
	assert(x.drone.global_position.distance_to(before) <= 2.0 * delta + 0.0001)
	assert(x.stock.get_amount(INGOT) + x.buffer.get_amount(INGOT) + x.drone.cargo_amount() == 10)
	assert(x.owner.job.state == ConstructionJob.State.QUEUED and x.owner.job.get_progress() == 0.0)
	return result

func _deliver_and_dock(x: Dictionary) -> void:
	for i: int in range(50):
		if x.owner.phase == &"delivered_docked":
			break
		_bounded_tick(x)
	assert(x.owner.phase == &"delivered_docked")
	assert(x.drone.global_position.is_equal_approx(x.owner._home))
	assert(x.stock.get_amount(INGOT) == 8 and x.buffer.get_amount(INGOT) == 2 and x.drone.cargo_amount() == 0)
	assert(x.stock.get_reserved_amount(INGOT) == 0)

func _checks() -> void:
	print("START C5P-B3-B1 guarded site and logistics: 8 labeled sections")
	var x: Dictionary = _logistics_fixture()
	await _sync_physics()
	assert(not x.owner.begin(_at(9.0)))
	assert(x.owner.phase == &"idle" and x.stock.get_reserved_amount(INGOT) == 0)
	assert(x.owner.begin(_at(6.0)))
	assert(x.owner.phase == &"reserved" and x.owner.job.state == ConstructionJob.State.QUEUED)
	assert(x.owner.job.get_wait_reasons() == [&"materials", &"workers"])
	assert(x.stock.get_amount(INGOT) == 10 and x.stock.get_reserved_amount(INGOT) == 2 and x.buffer.get_total_amount() == 0)
	assert(not x.stock.remove_item(INGOT, 9))
	assert(not x.owner.begin(_at(7.0)))
	assert(not x.owner.job.authorize() and not x.owner.job.set_availability(false, true, true))
	assert(not x.owner.job.set_availability(true, true, true) and not x.owner.job.set_work_multiplier(10.0))
	x.owner.job.advance(6.0)
	assert(x.owner.job.get_progress() == 0.0)
	print("PASS A: exact admitted exempt job, real source reservation and closed work gate")

	await _sync_physics()
	assert(x.policy.revalidate_owned_site(x.owner, x.owner._ticket, x.owner.site))
	assert(not x.policy.revalidate(x.owner, x.owner._ticket, POLE, _at(6.0)))
	assert(not x.policy.revalidate_owned_site(x.scope, x.owner._ticket, x.owner.site))
	var other: ConstructionSite = _site(x, POLE, _at(6.0))
	assert(not x.policy.revalidate_owned_site(x.owner, x.owner._ticket, other))
	assert(not x.policy.revalidate_owned_site(x.owner, x.owner._ticket, x.owner.site))
	other.free()
	await _sync_physics()
	assert(x.policy.revalidate_owned_site(x.owner, x.owner._ticket, x.owner.site))
	print("PASS B: only original footprint excluded; overlapping foreign site blocks authorization")

	x.hub.set_service_enabled(false)
	assert(x.network.get_energized_nodes().is_empty())
	assert(x.owner.step(0.0) == &"rejected" and x.owner.step(1.1) == &"rejected")
	assert(_bounded_tick(x) == &"picked_up")
	assert(x.stock.get_amount(INGOT) == 8 and x.drone.cargo_amount() == 2 and x.buffer.get_total_amount() == 0)
	assert(x.stock.get_reserved_amount(INGOT) == 0)
	assert(_bounded_tick(x) == &"flight")
	assert(x.drone.cargo_amount() == 2 and x.buffer.get_total_amount() == 0)
	_deliver_and_dock(x)
	assert(x.network.get_energized_nodes().is_empty() and x.network._nodes.size() == 1 and x.network._edges.is_empty())
	print("PASS C: actual pickup, bounded delivery and original empty docking during service outage")

	assert(_bounded_tick(x) == &"await_builder")
	assert(not x.owner.job.set_availability(false, true, true))
	x.owner.job.advance(6.0)
	assert(x.owner.job.get_progress() == 0.0 and x.owner.site.get_node_or_null("ConstructionPowerNetworkNode") == null)
	assert(x.owner.site.job == x.owner.job and x.owner.site.is_processing() == false)
	assert(x.buffer.get_amount(INGOT) == 2 and x.stock.get_amount(INGOT) == 8)
	x.scope.free()
	await _sync_physics()
	print("PASS D: exact staged bill and docked logistics do not fabricate a worker, progress or network node")

	x = _logistics_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	assert(x.owner.cancel_before_pickup())
	assert(x.stock.get_amount(INGOT) == 10 and x.stock.get_reserved_amount(INGOT) == 0 and x.drone.cargo_amount() == 0)
	assert(x.owner.job.state == ConstructionJob.State.CANCELLED and x.owner.step(0.5) == &"rejected")
	x.scope.free()
	await _sync_physics()
	print("PASS E: controlled pre-pickup cancellation releases only original reservation")

	x = _logistics_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	assert(_bounded_tick(x) == &"picked_up")
	assert(_bounded_tick(x) == &"flight")
	var before: Vector3 = x.drone.global_position
	x.hub.get_power_node().link_range = 5.0
	assert(x.owner.step(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.drone.global_position == before and x.drone.cargo_amount() == 2 and x.stock.get_amount(INGOT) == 8)
	assert(x.buffer.get_total_amount() == 0 and x.owner.job.get_progress() == 0.0)
	x.scope.free()
	await _sync_physics()
	print("PASS F: live anchor failure freezes physical cargo and progress without a fabricated refund")

	x = _logistics_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	assert(_bounded_tick(x) == &"picked_up")
	var old_site: WeakRef = weakref(x.owner.site)
	x.owner.site.queue_free()
	await get_tree().process_frame
	await get_tree().process_frame
	assert(old_site.get_ref() == null)
	before = x.drone.global_position
	assert(x.owner.step(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.drone.global_position == before and x.drone.cargo_amount() == 2 and x.stock.get_amount(INGOT) == 8)
	assert(x.owner.job.state != ConstructionJob.State.CANCELLED)
	x.scope.free()
	await _sync_physics()
	print("PASS G: unexpected site loss preserves original cargo and is not cancellation proof")

	x = _logistics_fixture()
	await _sync_physics()
	assert(x.owner.begin(_at(6.0)))
	assert(_bounded_tick(x) == &"picked_up")
	assert(_bounded_tick(x) == &"flight")
	x.drone.global_position += Vector3.RIGHT
	before = x.drone.global_position
	assert(x.owner.step(0.5) == &"rejected" and x.owner.phase == &"quarantine")
	assert(x.drone.global_position == before and x.drone.cargo_amount() == 2)
	x.scope.free()
	print("PASS H: external drone displacement cannot authorize extra motion or delivery")
	print("C5P-B3-B1 LOGISTICS PASSED: 8/8 labeled sections")
