extends "res://tests/specialized_drone_construction_power_e3d5c6f_c5p_b2c_runtime_test.gd"

# Reuse the already accepted exact-scene fixture and helpers; do not modify
# its test script or automatically run its _checks() in this separate scene.

func _handback_only(x: Dictionary) -> void:
	x.cancel_progress = x.job.get_progress()
	var old_site: WeakRef = weakref(x.site)
	assert(x.b3.cancel_c4b(x.site, x.builder, x.b2.receipt_id))
	assert(x.job.state == ConstructionJob.State.CANCELLED)
	assert(x.scheduler.get_active_count() == 0 and not x.scheduler.has_drone_binding(x.builder))
	await _deleted(old_site)
	for i: int in range(80):
		if x.b3.phase == &"c4b_retired":
			break
		var result: StringName = x.b3.step_c4b(0.5)
		assert(result in [&"terminal_return", &"handed_back"], "terminal handback: %s" % result)
	assert(x.b3.phase == &"c4b_retired" and x.builder.c4b_is_retired())
	assert(x.b2.phase == &"c3_cancelled" and x.b3.step_c4b(0.1) == &"rejected")

func _quarantined(x: Dictionary, before: Vector3, progress: float) -> void:
	assert(x.b3.step_c4a(0.5) == &"rejected")
	assert(x.b3.phase == &"c5p_runtime_quarantine")
	assert(x.builder.global_position == before and x.scheduler.get_active_count() == 0)
	assert(not x.builder.advance_flight(0.1))
	assert(not x.job.set_availability(true, true, true))
	x.job.advance(0.5)
	_preserved(x, progress)

func _checks() -> void:
	print("START C5P-B2c edge cases: 8 labeled sections")
	var x: Dictionary = _runtime_fixture()
	_arrive(x)
	assert(_tick(x) == &"work")
	x.buffer.max_capacity = 4
	x.hub.set_service_enabled(false)
	await _handback_only(x)
	assert(x.escrow.held_count() == 1 and x.buffer.get_total_amount() == 0)
	assert(not x.escrow.recover_to(x.b2._c3_escrow_id, x.stock))
	for i: int in range(4):
		assert(x.b2.step_c3(0.1) == &"escrow_wait")
		_conserved(x)
	x.buffer.max_capacity = 5
	assert(x.b2.step_c3(0.1) == &"escrow_settled")
	assert(x.buffer.get_amount(INGOT) == 5 and x.escrow.held_count() == 0)
	assert(not x.escrow.recover_to(x.b2._c3_escrow_id))
	print("PASS A: blocked terminal escrow retains the original bill; exact refund after capacity restoration")

	assert(x.b2.step_c3(0.1) == &"ready_recovery")
	x.stock.max_capacity = 10
	for i: int in range(4):
		assert(x.b2.step_c3(0.1) == &"destination_wait")
		_conserved(x)
		assert(x.stock.get_reserved_return_space() == 0 and x.buffer.get_amount(INGOT) == 5)
	x.stock.max_capacity = 20
	assert(x.b2.step_c3(0.1) == &"recovery_started")
	assert(x.stock.get_reserved_return_space() == 5)
	var revision: int = x.stock.get_mutation_revision()
	await _finish_c3(x)
	assert(x.stock.get_mutation_revision() == revision + 1)
	x.scope.free()
	print("PASS B: destination capacity wait, service-off physical recovery and single deposit")

	x = _runtime_fixture()
	_arrive(x)
	assert(_tick(x) == &"work")
	var progress: float = x.job.get_progress()
	var before: Vector3 = x.builder.global_position
	var original: WeakRef = weakref(x.site)
	x.site.queue_free()
	await _deleted(original)
	_quarantined(x, before, progress)
	assert(x.job.state != ConstructionJob.State.CANCELLED)
	assert(x.b2.phase == &"c4_builder_owned" and x.b2.step_c3(0.1) == &"rejected")
	assert(not x.b2._c3_audit._records[x.b2._c3_ticket]["cancel_seen"])
	x.scope.free()
	print("PASS C: nonterminal site deletion preserves escrow and progress without invented cancellation")

	x = _runtime_fixture()
	_arrive(x)
	assert(_tick(x) == &"work")
	progress = x.job.get_progress()
	before = x.builder.global_position
	x.scope.set_meta("e3d5c6f_single_tick_owner", weakref(x.b2))
	_quarantined(x, before, progress)
	x.scope.free()
	print("PASS D: competing tick owner revokes work and prevents movement")

	x = _runtime_fixture()
	_arrive(x)
	assert(_tick(x) == &"work")
	progress = x.job.get_progress()
	var authority: SpecializedDronePowerAuthorizationC5PB2A = x.b2._c5p_power_authority
	var foreign := SpecializedDronePowerAuthorizationC5PB2A.new()
	x.scope.add_child(foreign)
	foreign.set_process(false)
	foreign.set_physics_process(false)
	x.b2._c5p_power_authority = foreign
	assert(_tick(x) == &"parking_started")
	_park(x, progress)
	assert(_tick(x) == &"blackout_wait")
	assert(x.b3.c5p_runtime_diagnostic == &"invalid_authority")
	_preserved(x, progress)
	x.b2._c5p_power_authority = authority
	foreign.free()
	assert(_tick(x) == &"resumed_flight")
	_arrive(x)
	_preserved(x, progress)
	x.scope.free()
	print("PASS E: foreign power authority never grants work; only original authority can resume")

	x = _runtime_fixture()
	_arrive(x)
	assert(_tick(x) == &"work")
	progress = x.job.get_progress()
	before = x.builder.global_position
	var health: BuildingHealthComponent = x.hub.get_health()
	assert(health.take_damage(health.current_health) > 0)
	x.hub.refresh_power_state()
	_quarantined(x, before, progress)
	x.scope.free()
	print("PASS F: destroyed original hub cannot authorize return or fabricated docking")

	x = _runtime_fixture()
	_arrive(x)
	assert(_tick(x) == &"work")
	progress = x.job.get_progress()
	before = x.builder.global_position
	original = weakref(x.site)
	assert(x.job.cancel())
	await _deleted(original)
	_quarantined(x, before, progress)
	assert(x.job.state == ConstructionJob.State.CANCELLED and x.b2.phase == &"c4_builder_owned")
	assert(x.b2.step_c3(0.1) == &"rejected" and x.b3.step_c4b(0.1) == &"rejected")
	assert(not x.escrow.recover_to(x.b2._c3_escrow_id))
	x.scope.free()
	print("PASS G: external unticketed terminal transition quarantines without refund or handback")

	x = _runtime_fixture()
	var observations: Array[bool] = []
	var callback := func(state: int) -> void:
		if state != ConstructionJob.State.CONSTRUCTING:
			return
		x.job.advance(0.5)
		observations.append(x.b3.step_c4a(0.5) == &"rejected")
		observations.append(not x.job.c5p_advance_builder(x.b3, 0.5))
		observations.append(not x.job.c5p_grant_builder_slot(x.scheduler))
		observations.append(not x.job.set_availability(true, true, true))
	x.job.state_changed.connect(callback)
	_arrive(x)
	assert(observations == [true, true, true, true])
	_preserved(x, 0.0)
	assert(_tick(x) == &"work")
	assert(is_equal_approx(x.job.get_progress(), 0.5 / PRESS.construction_seconds))
	x.job.state_changed.disconnect(callback)
	x.scope.free()
	print("PASS H: synchronous readiness signal cannot re-enter a tick or duplicate a grant")
	print("C5P-B2c EDGE CASES PASSED: 8/8 labeled sections")
