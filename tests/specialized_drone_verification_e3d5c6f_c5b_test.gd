extends Node3D

# Exercise the actual wrapper command queue and driver, never a second
# controller implementation. Await real frame deletion in terminal paths.
const WRAPPER := preload("res://scenes/core/playable_specialized_drone_verification_e3d5c6f_c5b.tscn")
const INGOT := preload("res://data/items/test_ingot.tres")
const Flight = PrototypeConstructionWorkerDrone.FlightState
var w

func _ready() -> void:
	call_deferred("_checks")

func _fresh() -> void:
	if is_instance_valid(w):
		w.free()
	w = WRAPPER.instantiate()
	w.manual_driver = true
	add_child(w)
	await get_tree().process_frame
	assert(w.fault.is_empty(), w.fault)
	assert(not w.is_processing() and w.current_phase() == &"c1_ready")

func _command(command: StringName) -> void:
	assert(w.request(command, w.generation), "UI command unavailable: %s / %s / %s" % [command, w.current_phase(), w.fault])
	assert(w.manual_frame(0.0), "UI command failed: %s / %s" % [command, w.fault])
	assert(w.fault.is_empty(), w.fault)

func _start_paused() -> void:
	_command(&"start")
	_command(&"pause")
	assert(w.started and not w.running)

func _conserved() -> void:
	var t: Dictionary = w.telemetry()
	var built: int = 5 if t.building_present and w.job.state == ConstructionJob.State.COMPLETE else 0
	assert(t.stock + t.staged + t.held + t.logistics_cargo + t.builder_cargo + built == 15, str(t))
	assert(t.builder_cargo == 0)
	assert(t.active_workers <= 1)
	assert(w.logistics_marker.get_parent() == w.logistics and w.builder_marker.get_parent() == w.builder)
	assert(w.logistics_marker.global_position.is_equal_approx(w.logistics.global_position))
	assert(w.builder_marker.global_position.is_equal_approx(w.builder.global_position))

func _step() -> void:
	var l: Vector3 = w.logistics.global_position
	var b: Vector3 = w.builder.global_position
	var count: int = w.quanta
	var phase_before: StringName = w.current_phase()
	var state_before: int = w.logistics.get_flight_state()
	var owner_before: Node = w.tick_owner()
	_command(&"step")
	assert(w.quanta - count <= 1 and w.last_frame_quanta <= 1)
	# The accepted C3 transport uses 10 units/s, not the normal 2.
	# Admit the larger bound only for its exact owner, phase, physical
	# flight state and corresponding returned movement action.
	var recovery_motion: bool = owner_before == w.b2 and phase_before == &"c3_recovery" and (
		(state_before == Flight.STAGED_TO_SITE and w.last_action == &"site_flight")
		or (state_before == Flight.STAGED_TO_STORAGE and w.last_action == &"storage_flight")
		or (state_before == Flight.STAGED_HOME and w.last_action == &"home_flight")
	)
	var logistics_limit: float = 1.00004 if recovery_motion else 0.20004
	var logistics_distance: float = w.logistics.global_position.distance_to(l)
	var builder_distance: float = w.builder.global_position.distance_to(b)
	assert(logistics_distance <= logistics_limit and builder_distance <= 0.20004, "Motion bound: phase %s -> %s, state %s, action %s, logistics %.6f / %.6f, builder %.6f / 0.20004" % [phase_before, w.current_phase(), Flight.keys()[state_before], w.last_action, logistics_distance, logistics_limit, builder_distance])
	_conserved()

func _to_phase(target: StringName) -> void:
	for i: int in range(750):
		if w.current_phase() == target:
			return
		assert(not w.is_terminal(), "Unexpected terminal phase")
		_step()
		if i % 8 == 0 or (is_instance_valid(w.site) and w.site.is_queued_for_deletion()):
			await get_tree().process_frame
	assert(w.current_phase() == target, "Timed out: %s wanted %s; %s" % [w.current_phase(), target, w.telemetry()])

func _cancel_and_finish(target: StringName) -> void:
	var progress: float = w.job.get_progress()
	var original: WeakRef = weakref(w.site)
	_command(&"cancel")
	assert(w.job.state == ConstructionJob.State.CANCELLED)
	await get_tree().process_frame
	await get_tree().process_frame
	assert(original.get_ref() == null)
	await _to_phase(target)
	assert(w.is_terminal() and w.can_request(&"reset"), str(w.telemetry()))
	assert(is_equal_approx(w.job.get_progress(), progress))
	assert(w.stock.get_amount(INGOT) == 15 and w.stock.get_reserved_amount(INGOT) == 0 and w.stock.get_reserved_return_space() == 0)
	assert(w.escrow.held_count() == 0 and w.scheduler.get_active_count() == 0 and not is_instance_valid(w.b3.completed_building))
	assert(not w.request(&"step", w.generation) and not w.request(&"cancel", w.generation))

func _checks() -> void:
	print("START C5B-A interactive ordinary Press wrapper: 14 labeled sections")
	await _fresh()
	var main_path: String = str(ProjectSettings.get_setting("application/run/main_scene"))
	if main_path.begins_with("uid://"):
		main_path = ResourceUID.get_id_path(ResourceUID.text_to_id(main_path))
	assert(not main_path.is_empty() and main_path != WRAPPER.resource_path)
	assert(w.scope.scene_file_path == "res://scenes/core/playable_specialized_drones_e3d5c6f.tscn")
	assert(w.scope.get_parent() == w and w.tick_owner() == w.b2 and not w.b2.is_processing() and not w.b3.is_processing())
	assert(not w.scope.get_node("SingleTickController").enable_b1_controller and not w.site.is_processing())
	assert(w.b2.c5p_automated_mode() and w.b2.c5p_construction_ticks())
	assert(not w.logistics.enable_isolated_battery and not w.logistics.enable_isolated_finite_charging)
	assert(w.stock.get_amount(INGOT) == 15 and w.job.state == ConstructionJob.State.QUEUED and w.job.get_progress() == 0.0)
	assert(w.logistics_home != w.builder_home)
	assert(w.telemetry().power.forecast_available and not w.telemetry().power.actual_allocation_ready)
	_conserved()
	print("PASS A: opt-in exact scope, real prepared authorization, original berths and stock")

	_command(&"start")
	var before: int = w.quanta
	assert(w.manual_frame(20.0))
	assert(w.quanta - before == 5 and w.last_frame_quanta == 5)
	_command(&"pause")
	before = w.quanta
	assert(w.manual_frame(2.0) and w.quanta == before)
	assert(not w.request(&"step", w.generation - 1))
	assert(w.request(&"step", w.generation))
	assert(not w.request(&"step", w.generation))
	assert(w.manual_frame(0.0) and w.quanta == before + 1)
	_conserved()
	print("PASS B: bounded catch-up, pause, single step and queued-command serialization")

	await _fresh()
	_command(&"generator")
	_start_paused()
	_step()
	assert(w.current_phase() == &"c1_ready" and w.last_action == &"hub_offline" and w.stock.get_reserved_amount(INGOT) == 0)
	_command(&"generator")
	await _to_phase(&"c1_outbound")
	_step()
	_step()
	var lease: int = w.b2.lease_id
	_command(&"generator")
	await _to_phase(&"c5p_empty_parked")
	assert(w.stock.get_amount(INGOT) == 15 and w.stock.get_reserved_amount(INGOT) == 0 and w.logistics.cargo_amount() == 0)
	assert(w.logistics.global_position.is_equal_approx(w.logistics_home) and w.b2.lease_id == lease)
	_step()
	assert(w.current_phase() == &"c5p_empty_parked")
	_command(&"generator")
	await _to_phase(&"c1_reserved")
	assert(w.b2.lease_id == lease)
	await _to_phase(&"c2_loaded")
	assert(w.stock.get_amount(INGOT) == 10 and w.logistics.cargo_amount() == 5 and w.b2.lease_id == lease)
	print("PASS C: pre-dispatch wait and empty blackout return with same lease and exact pickup")

	await _to_phase(&"c2_delivery")
	_step()
	_step()
	_command(&"service")
	await _to_phase(&"c5p_loaded_parked")
	assert(w.logistics.cargo_amount() == 5 and w.buffer.get_total_amount() == 0 and w.b2.lease_id == lease)
	assert(w.logistics.global_position.is_equal_approx(w.logistics_home))
	_step()
	assert(w.current_phase() == &"c5p_loaded_parked")
	_command(&"service")
	await _to_phase(&"c3_staged")
	assert(w.logistics.cargo_amount() == 0 and w.buffer.get_amount(INGOT) == 5)
	print("PASS D: loaded service blackout retains cargo; physical delivery only after restoration")

	_command(&"generator")
	await _to_phase(&"c3_docked")
	assert(w.escrow.held_count() == 1 and w.telemetry().held == 5 and w.logistics.global_position.is_equal_approx(w.logistics_home))
	_step()
	assert(w.b3.phase == &"c4_ready" and w.tick_owner() == w.b2)
	_step()
	assert(w.b3.phase == &"c4_ready" and w.tick_owner() == w.b2 and w.last_action == &"hub_offline")
	assert(w.builder.global_position.is_equal_approx(w.builder_home) and w.job.get_progress() == 0.0)
	_command(&"generator")
	print("PASS E: staged custody and escrow survive blackout; inert builder waits without charging")

	var original_job: ConstructionJob = w.job
	await _to_phase(&"c4_flight")
	assert(w.tick_owner() == w.b3 and w.b2.phase == &"c4_builder_owned")
	assert(w.job == original_job and w.b3.receipt_id == w.b2.receipt_id and w.telemetry().power.allocated_units == 7)
	assert(w.telemetry().power.actual_allocation_ready and w.scheduler.get_active_count() == 0)
	assert(not w.builder.enable_isolated_battery and not w.builder.enable_isolated_finite_charging)
	print("PASS F: real single-owner handoff, actual seven-unit allocation and distinct drones")

	for i: int in range(6):
		_step()
	_command(&"generator")
	_step()
	assert(w.current_phase() == &"c4_parking" and w.scheduler.get_active_count() == 0)
	_command(&"generator")
	await _to_phase(&"c4_parked")
	assert(w.builder.global_position.is_equal_approx(w.builder_home) and w.job.get_progress() == 0.0)
	await _to_phase(&"c4_work")
	assert(w.job == original_job and w.scheduler.get_active_count() == 1)
	print("PASS G: early restoration finishes physical builder parking before resumed flight")

	_step()
	var progress: float = w.job.get_progress()
	var receipt: int = w.b3.receipt_id
	assert(progress > 0.0)
	_command(&"service")
	await _to_phase(&"c4_parked")
	assert(w.job.get_progress() == progress and w.telemetry().held == 5 and w.scheduler.get_active_count() == 0)
	_step()
	assert(w.last_action == &"blackout_wait" and w.job.get_progress() == progress)
	_command(&"service")
	await _to_phase(&"c4_work")
	assert(w.job.get_progress() == progress and w.b3.receipt_id == receipt and w.job == original_job)
	_step()
	assert(w.job.get_progress() > progress)
	print("PASS H: active blackout freezes progress and releases slot; same job resumes")

	await _to_phase(&"c4_complete_return")
	assert(w.job.state == ConstructionJob.State.COMPLETE and w.escrow.held_count() == 0 and w.stock.get_amount(INGOT) == 10 and is_instance_valid(w.b3.completed_building))
	_command(&"service")
	await _to_phase(&"c4_complete")
	assert(w.is_terminal() and w.can_request(&"reset") and w.builder.global_position.is_equal_approx(w.builder_home))
	assert(not w.request(&"cancel", w.generation) and not w.request(&"step", w.generation))
	var old_scope: WeakRef = weakref(w.scope)
	var old_generation: int = w.generation
	_command(&"reset")
	assert(old_scope.get_ref() == null and w.job != original_job and w.generation == old_generation + 1)
	assert(w.stock.get_amount(INGOT) == 15 and not w.request(&"start", old_generation))
	print("PASS I: one real building, exact bill consumption, service-off completion return and clean reset")

	_start_paused()
	await _to_phase(&"c1_reserved")
	await _cancel_and_finish(&"c1_complete")
	await _fresh()
	_start_paused()
	await _to_phase(&"c1_reserved")
	_command(&"generator")
	await _to_phase(&"c5p_empty_parked")
	await _cancel_and_finish(&"c1_complete")
	print("PASS J: reserved and parked pre-pickup cancellation settles without material debit")

	await _fresh()
	_start_paused()
	await _to_phase(&"c2_delivery")
	_step()
	await _cancel_and_finish(&"c2_complete")
	await _fresh()
	_start_paused()
	await _to_phase(&"c2_loaded")
	_command(&"service")
	await _to_phase(&"c5p_loaded_parked")
	await _cancel_and_finish(&"c2_complete")
	print("PASS K: loaded and parked cancellation physically returns five ingots")

	await _fresh()
	_start_paused()
	await _to_phase(&"c3_staged")
	await _cancel_and_finish(&"c3_complete")
	await _fresh()
	_start_paused()
	await _to_phase(&"c3_escrow")
	_command(&"service")
	await _cancel_and_finish(&"c3_complete")
	print("PASS L: staged and sealed escrow cancellation recover exactly once")

	await _fresh()
	_start_paused()
	await _to_phase(&"c4_work")
	_step()
	progress = w.job.get_progress()
	_command(&"service")
	_command(&"cancel")
	await get_tree().process_frame
	await get_tree().process_frame
	for i: int in range(750):
		if w.can_request(&"block"):
			break
		_step()
		if i % 8 == 0:
			await get_tree().process_frame
	assert(w.can_request(&"block") and w.tick_owner() == w.b2 and w.b3.phase == &"c4b_retired")
	assert(w.job.get_progress() == progress and not w.running)
	_command(&"block")
	_step()
	assert(w.last_action == &"destination_wait" and w.stock.get_reserved_return_space() == 0 and w.buffer.get_amount(INGOT) == 5)
	_command(&"restore")
	await _to_phase(&"c3_complete")
	assert(w.can_request(&"reset") and w.stock.get_amount(INGOT) == 15 and w.job.get_progress() == progress)
	await _fresh()
	_start_paused()
	await _to_phase(&"c4_work")
	_step()
	_command(&"generator")
	await _to_phase(&"c4_parked")
	await _cancel_and_finish(&"c3_complete")
	print("PASS M: active and parked builder cancellation, handback, capacity wait and one physical deposit")

	await _fresh()
	_start_paused()
	await _to_phase(&"c2_loaded")
	old_generation = w.generation
	assert(not w.request(&"reset", old_generation))
	# Deliberate isolated fault injection: remove owner metadata, never mutate
	# shared runtime guards or manufacture a replacement owner.
	w.scope.remove_meta(&"e3d5c6f_single_tick_owner")
	assert(w.request(&"step", old_generation))
	assert(not w.manual_frame(0.0) and not w.fault.is_empty() and not w.running)
	assert(w.stock.get_amount(INGOT) == 10 and w.logistics.cargo_amount() == 5)
	assert(not w.request(&"resume", old_generation))
	old_scope = weakref(w.scope)
	_command(&"discard")
	assert(old_scope.get_ref() == null and w.generation == old_generation + 1 and w.fault.is_empty())
	assert(not w.request(&"start", old_generation) and w.stock.get_amount(INGOT) == 15)
	_conserved()
	w.free()
	print("PASS N: fail-closed missing owner, explicit discard and stale generation rejection")
	print("C5B-A INTERACTIVE WRAPPER PASSED: 14/14 labeled sections")
