extends Node3D

# The smoke drives the actual presentation wrapper, never a second owner
# or a private simulation loop. Deliberate fault injection is isolated here.
const WRAPPER := preload("res://scenes/core/playable_power_extension_verification_e3d5c6f_c5b_b.tscn")
const ORIGINAL := preload("res://scenes/core/isolated_power_extension_c5p_b3.tscn")
const INGOT := preload("res://data/items/test_ingot.tres")
var w

func _ready() -> void:
	call_deferred("_checks")

func _sync() -> void:
	for i: int in range(12):
		if w.synchronized:
			return
		await get_tree().physics_frame
		await get_tree().process_frame
	assert(w.synchronized, "Geometry synchronization failed")

func _fresh() -> void:
	if is_instance_valid(w):
		w.free()
		await get_tree().physics_frame
		await get_tree().process_frame
	w = WRAPPER.instantiate()
	w.manual_driver = true
	add_child(w)
	await _sync()
	assert(w.fault.is_empty(), w.fault)
	assert(not w.is_processing() and w.current_phase() == &"idle")
	_conserved()

func _conserved() -> void:
	var t: Dictionary = w.telemetry()
	assert(t.total == 10 and t.builder_cargo == 0 and t.active_workers <= 1, str(t))
	assert(w.logistics_marker.get_parent() == w.logistics and w.builder_marker.get_parent() == w.builder)
	assert(w.logistics_marker.global_position.is_equal_approx(w.logistics.global_position))
	assert(w.builder_marker.global_position.is_equal_approx(w.builder.global_position))

func _command(command: StringName, x: int = -1) -> void:
	assert(w.request(command, w.generation, w.mission_generation, x), "Command unavailable: %s / %s / %s" % [command, w.current_phase(), w.fault])
	assert(w.manual_frame(0.0), "Command failed: %s / %s" % [command, w.fault])
	assert(w.fault.is_empty(), w.fault)
	if command != &"discard":
		_conserved()

func _select(x: int) -> void:
	_command(&"select", x)
	assert(w.candidate_x == x and w.placement().origin == Vector3(float(x), 0, 0))

func _build(x: int) -> void:
	_select(x)
	assert(w.preview().allowed)
	_command(&"build")
	assert(w.current_phase() == &"reserved" and not w.running and not w.synchronized)
	assert(not w.can_request(&"step") and not w.can_request(&"next"))
	await _sync()

func _step() -> void:
	var count: int = w.quanta
	var l: Vector3 = w.logistics.global_position
	var b: Vector3 = w.builder.global_position
	_command(&"step")
	assert(w.quanta == count + 1 and w.last_frame_quanta == 1)
	assert(w.logistics.global_position.distance_to(l) <= 0.2001)
	assert(w.builder.global_position.distance_to(b) <= 0.2001)
	if not w.synchronized:
		await _sync()

func _until(target: StringName, limit: int = 2500) -> void:
	for i: int in range(limit):
		if w.current_phase() == target:
			return
		assert(w.fault.is_empty() and w.can_request(&"step"), "Cannot reach %s from %s: %s" % [target, w.current_phase(), w.fault])
		await _step()
		if i % 50 == 49:
			await get_tree().process_frame
	assert(false, "Timed out reaching %s from %s" % [target, w.current_phase()])

func _next() -> void:
	var old_job: ConstructionJob = w.extension_owner.job
	var old_ticket: RefCounted = w.extension_owner._ticket
	var old_mission: int = w.mission_generation
	var before: Dictionary = w.telemetry()
	assert(w.request(&"next", w.generation, w.mission_generation))
	var stale: Dictionary = w._pending.duplicate()
	assert(w.manual_frame(0.0) and w.fault.is_empty())
	_conserved()
	assert(w.current_phase() == &"idle" and w.extension_owner.job == null and w.extension_owner._ticket == null)
	assert(w.mission_generation == old_mission + 1)
	assert(not w.request(&"build", w.generation, old_mission))
	assert(w.telemetry().stock == before.stock and w.telemetry().nodes == before.nodes and w.telemetry().edges == before.edges)
	assert(w.telemetry().historical == before.historical + before.committed and w.telemetry().committed == 0)
	assert(not w.extension_owner.reset_for_next_mission(old_ticket, old_job))
	# Inject the already consumed queue record to verify both stale stamp
	# and stale exact job/ticket rejection without touching live custody.
	var count: int = w.quanta
	w._pending = stale.duplicate()
	assert(w.manual_frame(0.0) and w.current_phase() == &"idle" and w.quanta == count)
	stale["generation"] = w.generation
	stale["mission"] = w.mission_generation
	w._pending = stale
	assert(w.manual_frame(0.0) and w.current_phase() == &"idle" and w.quanta == count)
	_conserved()

func _complete(x: int) -> void:
	await _build(x)
	await _until(&"completed_docked")

func _cancel_settle() -> void:
	_command(&"cancel")
	assert(not w.can_request(&"next"))
	await _sync()
	if w.current_phase() != &"cancelled":
		await _until(&"cancelled_docked")
	assert(w.can_request(&"next"))

func _checks() -> void:
	print("START C5B-B interactive bounded power extension: 14 labeled sections")
	var original := ORIGINAL.instantiate() as Node3D
	add_child(original)
	var unconfigured := original.get_node("ExtensionOwner") as PowerExtensionOwnerC5PB3B
	var original_policy := original.get_node("ExtensionPolicy") as BoundedPowerExtensionPolicyC5PB3A
	assert(not original_policy.enable_bounded_power_extensions and not original_policy.is_latched())
	assert(not unconfigured.enable_extension_logistics and not unconfigured.enable_extension_construction and not unconfigured.enable_extension_completion and not unconfigured.enable_extension_recovery and not unconfigured.enable_extension_sequential)
	assert(not unconfigured.configure_logistics())
	original.free()
	await _fresh()
	assert(w.scope.scene_file_path == ORIGINAL.resource_path and w.scope.get_parent() == w)
	assert(w.tick_owner() == w.scope.get_node("ExtensionOwner") and w.logistics != w.builder)
	assert(w.policy.is_latched() and w.extension_owner._latched and w.extension_owner.construction_latched() and w.extension_owner.completion_latched() and w.extension_owner.recovery_latched() and w.extension_owner.sequential_latched())
	assert(w.stock.max_capacity == 10 and w.buffer.max_capacity == 2)
	w.extension_owner.enable_extension_sequential = false
	w.policy.enable_bounded_power_extensions = false
	assert(w.extension_owner.sequential_latched() and w.policy.is_latched())
	assert(not w.extension_owner.configure_logistics())
	assert(w.telemetry().nodes == 1 and w.telemetry().edges == 0 and w.telemetry().stock == 10)
	print("PASS A: exact opt-in scope, immutable latches, default-off original and physical marker identity")

	_select(0)
	assert(not w.preview().allowed and w.preview().reason == &"occupied_body" and not w.can_request(&"build"))
	_select(8)
	assert(w.preview().allowed and is_equal_approx(w.preview().distance, 8.0) and is_equal_approx(w.preview().limit, 8.0))
	_select(9)
	assert(not w.preview().allowed and w.preview().reason == &"no_rooted_anchor")
	_select(14)
	assert(not w.preview().allowed and not w.can_request(&"build"))
	_select(6)
	assert(w.preview().allowed and w.preview().anchor == w.hub and w.telemetry().reserved == 0)
	assert(w.extension_owner._ticket == null and w.extension_owner.job == null and w.telemetry().nodes == 1)
	print("PASS B: read-only authoritative occupied and mutual range previews; no placement ticket granted")

	assert(not w.request(&"select", w.generation - 1, w.mission_generation, 8))
	assert(not w.request(&"select", w.generation, w.mission_generation - 1, 8))
	assert(not w.request(&"select", w.generation, w.mission_generation, 24))
	assert(w.request(&"select", w.generation, w.mission_generation, 6))
	assert(not w.request(&"build", w.generation, w.mission_generation))
	assert(w.manual_frame(10.0) and w.last_frame_quanta == 0)
	await _build(6)
	assert(w.telemetry().reserved == 2 and w.telemetry().stock == 10)
	var count: int = w.quanta
	assert(w.manual_frame(100.0) and w.quanta == count)
	_command(&"resume")
	assert(w.manual_frame(100.0) and w.last_frame_quanta == 5 and w.quanta == count + 5)
	assert(w.current_phase() == &"outbound" and w.telemetry().logistics_cargo == 2)
	_command(&"pause")
	count = w.quanta
	assert(w.manual_frame(100.0) and w.quanta == count)
	await _step() # One quantum, no automatic catch-up.
	assert(w.quanta == count + 1)
	print("PASS C: scope and mission-stamped queue, bounded catch-up, pause and exact manual step")

	await _until(&"returning")
	assert(w.telemetry().stock == 8 and w.telemetry().staged == 2 and w.telemetry().held == 0 and w.telemetry().progress == 0.0)
	await _until(&"builder_outbound")
	assert(w.telemetry().staged == 0 and w.telemetry().held == 2 and w.telemetry().logistics_at_berth and w.telemetry().active_workers == 0)
	await _until(&"building")
	assert(w.telemetry().active_workers == 1 and w.telemetry().progress == 0.0)
	await _step()
	assert(w.telemetry().progress > 0.0 and w.telemetry().held == 2)
	print("PASS D: actual physical delivery, sealed escrow, exclusive construction handoff and work")

	await _until(&"built_pending_link")
	assert(w.telemetry().committed == 2 and w.telemetry().held == 0 and w.telemetry().active_workers == 0)
	assert(not w.can_request(&"next") and not w.can_request(&"build"))
	_select(14)
	assert(not w.preview().allowed)
	await _until(&"completed_docked")
	assert(w.telemetry().registered and w.telemetry().linked and w.telemetry().provenance == 1)
	assert(w.telemetry().nodes == 2 and w.telemetry().edges == 1 and w.telemetry().energized == 2 and w.telemetry().builder_at_berth)
	_select(6)
	assert(not w.preview().allowed and w.preview().reason == &"occupied_body")
	_select(14)
	assert(w.preview().allowed and w.preview().anchor == w.extension_owner.completed_pole)
	_next()
	assert(w.telemetry().historical == 2 and w.telemetry().stock == 8)
	print("PASS E: real completion, electrical edge, provenance, occupied relay and guarded retirement")

	var original_logistics: Node3D = w.logistics
	var original_builder: Node3D = w.builder
	await _complete(14)
	_next()
	assert(w.telemetry().stock == 6 and w.telemetry().historical == 4 and w.telemetry().nodes == 3 and w.telemetry().edges == 2)
	_select(23)
	assert(not w.preview().allowed)
	await _build(22)
	await _until(&"building")
	await _step()
	await _cancel_settle()
	assert(w.telemetry().stock == 6 and w.telemetry().nodes == 3 and w.telemetry().edges == 2)
	_next()
	await _complete(22)
	_next()
	assert(w.logistics == original_logistics and w.builder == original_builder)
	assert(w.telemetry().stock == 4 and w.telemetry().historical == 6 and w.telemetry().nodes == 4 and w.telemetry().edges == 3 and w.telemetry().provenance == 3 and w.telemetry().missions == 4)
	print("PASS F: same fleet extends x6/14/22; third cancellation, refund and retry without reseed")

	await _complete(20)
	_next()
	await _complete(18)
	_next()
	_select(16)
	assert(w.preview().allowed and w.telemetry().stock == 0 and w.telemetry().historical == 10)
	assert(not w.can_request(&"build") and not w.request(&"build", w.generation, w.mission_generation))
	assert(w.telemetry().nodes == 6 and w.telemetry().edges == 5 and w.extension_owner.job == null)
	print("PASS G: eligible geometry cannot admit a new mission without sufficient stock")

	await _fresh()
	_command(&"service")
	assert(not w.telemetry().service and w.telemetry().energized == 0)
	await _build(6)
	await _until(&"built_wait_link")
	assert(w.telemetry().nodes == 2 and w.telemetry().edges == 0 and w.telemetry().registered and not w.telemetry().linked)
	assert(w.telemetry().stock == 8 and w.telemetry().committed == 2 and w.telemetry().provenance == 0)
	assert(w.telemetry().builder_at_berth and w.telemetry().logistics_at_berth and not w.can_request(&"next"))
	_select(14)
	assert(not w.preview().allowed and not w.can_request(&"build"))
	_command(&"service")
	await _step()
	assert(w.current_phase() == &"completed_docked" and w.telemetry().edges == 1 and w.telemetry().provenance == 1)
	_next()
	assert(w.preview().allowed)
	# Generator-off is not the same as service-disabled endpoints.
	_command(&"generator")
	await _complete(14)
	assert(w.telemetry().linked and w.telemetry().nodes == 3 and w.telemetry().edges == 2 and w.telemetry().energized == 0)
	_next()
	_command(&"generator")
	assert(w.telemetry().energized == 3)
	print("PASS H: service-disabled physical completion, deferred link, no early reuse, restoration")

	await _fresh()
	await _build(6)
	_command(&"cancel")
	assert(w.current_phase() == &"cancelled" and w.telemetry().stock == 10 and w.telemetry().reserved == 0)
	assert(not w.can_request(&"next") and w.telemetry().logistics_cargo == 0)
	await _sync()
	assert(w.can_request(&"next") and not is_instance_valid(w.extension_owner.site))
	_next()
	assert(w.telemetry().historical == 0 and w.telemetry().nodes == 1)
	print("PASS I: pre-pickup release and real site-exit reset guard")

	await _fresh()
	await _build(6)
	await _step()
	await _step()
	_command(&"generator")
	_command(&"service")
	assert(not w.telemetry().generator and not w.telemetry().service and w.telemetry().logistics_cargo == 2)
	_command(&"cancel")
	assert(w.telemetry().stock == 8 and w.telemetry().logistics_cargo == 2 and not w.can_request(&"next"))
	await _sync()
	await _until(&"cancelled_docked")
	assert(w.telemetry().stock == 10 and w.telemetry().logistics_cargo == 0 and w.telemetry().nodes == 1)
	_next()
	print("PASS J: original loaded cargo physically returns during generator and service outage")

	await _fresh()
	await _build(6)
	await _until(&"returning")
	assert(w.telemetry().staged == 2 and w.telemetry().stock == 8)
	_command(&"cancel")
	await _sync()
	await _until(&"recovery_collect")
	assert(w.telemetry().staged == 2 and w.telemetry().stock == 8 and w.telemetry().logistics_cargo == 0)
	await _step()
	assert(w.telemetry().staged == 0 and w.telemetry().logistics_cargo == 2 and w.telemetry().stock == 8)
	await _until(&"cancelled_docked")
	_next()
	assert(w.telemetry().stock == 10 and w.telemetry().historical == 0)
	print("PASS K: staged materials recovered through physical collection and deposit")

	await _fresh()
	await _build(6)
	await _until(&"building")
	await _step()
	var progress: float = w.extension_owner.job.get_progress()
	_command(&"cancel")
	assert(w.telemetry().held == 2 and w.telemetry().active_workers == 0 and w.extension_owner.job.get_progress() == progress)
	await _sync()
	await _until(&"recovery_collect")
	assert(w.telemetry().builder_at_berth and w.telemetry().held == 2)
	await _step()
	assert(w.telemetry().held == 0 and w.telemetry().logistics_cargo == 2 and w.telemetry().recovered_receipt == 2)
	await _until(&"cancelled_docked")
	assert(w.telemetry().stock == 10 and w.telemetry().total == 10 and w.telemetry().recovered_receipt == 2)
	_next()
	print("PASS L: sealed escrow recovery, builder return and receipt not double-counted")

	await _fresh()
	await _build(6)
	await _step()
	_command(&"cancel")
	await _sync()
	await _until(&"recovery_deposit")
	assert(w.can_request(&"block") and w.telemetry().stock == 8 and w.telemetry().logistics_cargo == 2)
	_command(&"block")
	await _step()
	assert(w.last_action == &"capacity_wait" and w.telemetry().stock == 8 and w.telemetry().capacity == 8 and w.telemetry().logistics_cargo == 2 and not w.can_request(&"next"))
	_command(&"restore")
	await _step()
	assert(w.last_action == &"recovered" and w.telemetry().stock == 10 and w.telemetry().logistics_cargo == 0)
	_next()
	print("PASS M: blocked final deposit retains original cargo; restored capacity settles exactly once")

	await _fresh()
	await _build(6)
	await _step()
	assert(w.extension_owner.job.cancel()) # Explicit isolated unticketed fault.
	await get_tree().physics_frame
	await get_tree().process_frame
	assert(w.request(&"step", w.generation, w.mission_generation))
	assert(not w.manual_frame(0.0) and not w.fault.is_empty() and w.current_phase() == &"quarantine")
	assert(w.telemetry().stock == 8 and w.telemetry().logistics_cargo == 2 and not w.can_request(&"next"))
	var old_generation: int = w.generation
	var old_mission: int = w.mission_generation
	assert(w.request(&"discard", old_generation, old_mission))
	assert(w.manual_frame(0.0) and w.disposed and w.last_action == &"discarded_no_refund")
	assert(not w.request(&"build", old_generation, old_mission))
	await get_tree().process_frame
	assert(w.tick_owner() == null)
	print("PASS N: quarantine preserves custody, stale commands rejected and explicit whole-world discard")
	print("C5B-B INTERACTIVE POWER EXTENSION PASSED: 14/14 labeled sections")
