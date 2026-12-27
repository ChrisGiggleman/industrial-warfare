extends RefCounted
class_name ConstructionJob

# =============================================================================
# CONSTRUCTION JOB — AUTHORIZATION AND REQUIREMENT GATES
# =============================================================================
# Isolated construction policy. The existing ConstructionLifecycle owns time;
# this job owns authorization, readiness, pausing and cancellation.
# It never creates buildings, consumes inventory or allocates power.

signal state_changed(new_state: int)
signal priority_changed(new_priority: int)
signal job_completed
signal job_cancelled

enum State {
	PLANNED,
	QUEUED,
	CONSTRUCTING,
	PAUSED,
	COMPLETE,
	CANCELLED
}

# Low numbers are dispatched first when future workers become available.
enum Priority { HIGH, NORMAL, LOW }

var state: State = State.PLANNED
var priority: Priority = Priority.NORMAL

var _configured: bool = false
var _requires_power: bool = true
var _requires_materials: bool = true
var _requires_workers: bool = true

var _power_available: bool = false
var _materials_available: bool = false
var _workers_available: bool = false

var _lifecycle: ConstructionLifecycle = ConstructionLifecycle.new()

# B2c exact-job guard. Once admitted, loss of the controller cannot reopen
# direct readiness grants or the legacy work timer. The first implementation
# checkpoint keeps the lock closed until the coupled action guards exist.
# I2B1-A: separate permanent latch for the original ordinary job. No
# readiness or work grant exists in this milestone. Loss of owner cannot
# restore legacy public mutation paths. RefCounted identity is per job.
var _i2b_guard_latched: bool = false
# I2B2-A custody enrollment is permanent, even after the owner disappears.
var _i2b_a_guard_latched: bool = false
var _i2b_guard_owner: WeakRef
var _i2b_guard_token: RefCounted

func _i2b_live_owner(owner: Node) -> bool:
	if not is_instance_valid(owner) or not owner.is_inside_tree() or owner.is_queued_for_deletion():
		return false
	var root := owner.get_parent()
	var script := owner.get_script() as Script
	# I2C-B has a separate, exact startup-latched interactive scope.
	# A scene path alone never admits a new construction owner.
	if is_instance_valid(root) and root.scene_file_path in ["res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn", "res://scenes/core/main_gameplay_c5b_i2c_c.tscn", "res://scenes/core/main_gameplay_u1a.tscn", "res://scenes/core/main_gameplay_u1b.tscn", "res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"]:
		return root.is_inside_tree() and not root.is_queued_for_deletion() and root.get_node_or_null("OrdinaryConstructionAuthority") == owner and script != null and script.resource_path == "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd" and bool(owner.get("_latched")) and owner.has_method("_i2c_b_context") and bool(owner.call("_i2c_b_context")) and owner.has_method("_exact_scope") and bool(owner.call("_exact_scope"))
	return is_instance_valid(root) and root.is_inside_tree() and not root.is_queued_for_deletion() and root.scene_file_path == "res://scenes/core/playable_main_ordinary_construction_c5b_i2b.tscn" and root.get_node_or_null("OrdinaryConstructionAuthority") == owner and script != null and script.resource_path == "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd"

func _i2b_unclaimed() -> bool:
	return _configured and _requires_power and _requires_materials and _requires_workers and not _power_available and not _materials_available and not _workers_available and _lifecycle.state == ConstructionLifecycle.State.PLANNED and get_progress() == 0.0

func latch_i2b_guard(owner: Node, token: RefCounted) -> bool:
	if _i2b_guard_latched or _c5p_builder_guard_latched or state != State.PLANNED or not _i2b_unclaimed() or token == null or not _i2b_live_owner(owner):
		return false
	if not bool(owner.call("i2b_take_job_permit", self, token, &"latch")):
		return false
	_i2b_guard_owner = weakref(owner)
	_i2b_guard_token = token
	_i2b_guard_latched = true
	_i2c_guard_latched = owner.has_method("_i2c_context") and bool(owner.call("_i2c_context"))
	# The A authority must explicitly prove its startup-latched fixture context.
	# Until that authority is installed, all existing I2B1 jobs remain unchanged.
	_i2b_a_guard_latched = owner.has_method("_a_context") and bool(owner.call("_a_context"))
	if owner.has_method("_i2b2_b_context") and bool(owner.call("_i2b2_b_context")):
		_i2b2_b_guard_latched = true
		_i2b2_c_guard_latched = owner.has_method("_i2b2_c_context") and bool(owner.call("_i2b2_c_context"))
		_i2b2_b_clock_permit = &"latch"
		var duration := 18.0
		if owner.get_parent().scene_file_path in ["res://scenes/core/main_gameplay_u1a.tscn", "res://scenes/core/main_gameplay_u1b.tscn", "res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"]:
			duration = float(owner.call("u1a_guarded_clock_duration", self, token))
		var ok := _lifecycle.i2b2_b_latch(self, token, duration)
		_i2b2_b_clock_permit = &""
		if not ok:
			return false
		owner.tree_exiting.connect(_i2b2_b_invalidate, CONNECT_ONE_SHOT)
	return true

func i2b_a_guarded() -> bool:
	return _i2b_a_guard_latched

func i2b_guard_matches(owner: Node, token: RefCounted) -> bool:
	return _i2b_guard_latched and token != null and token == _i2b_guard_token and _i2b_guard_owner != null and _i2b_live_owner(owner) and _i2b_guard_owner.get_ref() == owner

func i2b_authorize_unclaimed(owner: Node, token: RefCounted) -> bool:
	if not i2b_guard_matches(owner, token) or state != State.PLANNED or not _i2b_unclaimed():
		return false
	if not bool(owner.call("i2b_take_job_permit", self, token, &"queue")):
		return false
	# All three requirements remain unavailable; lifecycle never starts.
	_set_state(State.QUEUED)
	return state == State.QUEUED

func i2b_cancel_unclaimed(owner: Node, token: RefCounted) -> bool:
	if not i2b_guard_matches(owner, token) or state not in [State.PLANNED, State.QUEUED] or not _i2b_unclaimed():
		return false
	if not bool(owner.call("i2b_take_job_permit", self, token, &"cancel")):
		return false
	_set_state(State.CANCELLED)
	job_cancelled.emit()
	return state == State.CANCELLED

var _c5p_builder_guard_latched: bool = false
var _c5p_builder_guard_owner: WeakRef

func latch_c5p_builder_guard(controller: Node) -> bool:
	if _i2b_guard_latched or _c5p_builder_guard_latched or state != State.QUEUED or not is_instance_valid(controller) or not controller.is_inside_tree() or controller.is_queued_for_deletion():
		return false
	if not controller is SpecializedDroneBuilderE3d5c6fB3 or not controller.c5p_guard_latch_authorized(self):
		return false
	_c5p_builder_guard_owner = weakref(controller)
	_c5p_builder_guard_latched = true
	return true


func _init() -> void:
	_lifecycle.construction_completed.connect(_on_lifecycle_completed)


# =============================================================================
# CONFIGURATION — FAIL-CLOSED UNTIL AUTHORIZED
# =============================================================================

func configure(
	duration: float,
	requires_power: bool = true,
	requires_materials: bool = true,
	requires_workers: bool = true
) -> bool:
	if _configured or state != State.PLANNED:
		return false
	if not _lifecycle.configure(duration):
		return false

	_requires_power = requires_power
	_requires_materials = requires_materials
	_requires_workers = requires_workers
	_configured = true
	return true


# Priority changes never modify authorization, availability, or progress.
# A queued job may be reprioritized; an active job is already assigned work.
func set_priority(new_priority: int) -> bool:
	if _i2b_guard_latched or not _configured:
		return false
	if state not in [State.PLANNED, State.QUEUED]:
		return false
	if new_priority not in [Priority.HIGH, Priority.NORMAL, Priority.LOW]:
		return false
	if int(priority) == new_priority:
		return true
	match new_priority:
		Priority.HIGH:
			priority = Priority.HIGH
		Priority.NORMAL:
			priority = Priority.NORMAL
		Priority.LOW:
			priority = Priority.LOW
	priority_changed.emit(new_priority)
	return true


static func priority_name(value: int) -> String:
	match value:
		Priority.HIGH:
			return "High"
		Priority.LOW:
			return "Low"
		_:
			return "Normal"


func authorize() -> bool:
	if _i2b_guard_latched or not _configured or state != State.PLANNED:
		return false

	_set_state(State.QUEUED)
	_refresh_readiness()
	return true


# =============================================================================
# REQUIREMENT SNAPSHOT — NO RESOURCE OR POWER SIDE EFFECTS
# =============================================================================
# External services will eventually supply these availability flags. A true
# materials flag does not fabricate, reserve, or deliver actual items.

func set_availability(
	power_available: bool,
	materials_available: bool,
	workers_available: bool
) -> bool:
	if _i2b_guard_latched or state == State.COMPLETE or state == State.CANCELLED:
		return false

	if _c5p_builder_guard_latched and power_available and materials_available and workers_available:
		return false

	_power_available = power_available
	_materials_available = materials_available
	_workers_available = workers_available
	_refresh_readiness()
	return true


func get_wait_reasons() -> Array[StringName]:
	var reasons: Array[StringName] = []

	if _requires_power and not _power_available:
		reasons.append(&"power")
	if _requires_materials and not _materials_available:
		reasons.append(&"materials")
	if _requires_workers and not _workers_available:
		reasons.append(&"workers")

	return reasons


func _refresh_readiness() -> void:
	if _i2b2_b_guard_latched:
		return
	if state == State.PLANNED or state == State.COMPLETE or state == State.CANCELLED:
		return

	if not get_wait_reasons().is_empty():
		if state == State.CONSTRUCTING:
			_set_state(State.PAUSED)
		return

	if state == State.QUEUED:
		_set_state(State.CONSTRUCTING)
		_lifecycle.start()
	elif state == State.PAUSED:
		# Keep elapsed work. ConstructionLifecycle has no PAUSED state:
		# only this wrapper controls whether advance() may be called.
		_set_state(State.CONSTRUCTING)


# =============================================================================
# WORK, COMPLETION AND CANCELLATION
# =============================================================================

func advance(delta: float) -> void:
	if _i2b_guard_latched or _c5p_builder_guard_latched or state != State.CONSTRUCTING:
		return
	_lifecycle.advance(delta)


func set_work_multiplier(multiplier: float) -> bool:
	if _i2b_guard_latched or _c5p_builder_guard_latched or not _configured or state == State.COMPLETE or state == State.CANCELLED:
		return false
	return _lifecycle.set_work_multiplier(multiplier)


func cancel() -> bool:
	if _i2b_guard_latched or state == State.COMPLETE or state == State.CANCELLED:
		return false

	# This model owns no delivered materials or placed entities. The future
	# construction site/service must handle salvage and footprint release.
	_set_state(State.CANCELLED)
	job_cancelled.emit()
	return true


func get_progress() -> float:
	return _lifecycle.get_progress()


func get_remaining_seconds() -> float:
	return _lifecycle.get_remaining_seconds()


func is_complete() -> bool:
	return state == State.COMPLETE


func _on_lifecycle_completed() -> void:
	if _i2b2_b_guard_latched:
		if _i2b2_c_guard_latched and _i2b2_c_terminal_open and not _i2b2_c_event_consumed and _lifecycle._i2b2_c_emitting and _lifecycle.state == ConstructionLifecycle.State.COMPLETE and state == State.CONSTRUCTING and not _i2b2_b_invalidated:
			var owner := _i2b_guard_owner.get_ref() as Node
			if not i2b_guard_matches(owner, _i2b_guard_token) or not bool(owner.call("i2b2_c_clock_live", self, _i2b_guard_token)):
				return
			_i2b2_c_event_consumed = true
			_i2b2_c_setting_complete = true
			_set_state(State.COMPLETE)
			_i2b2_c_setting_complete = false
			if _i2b2_b_invalidated or not bool(owner.call("i2b2_c_job_event_live", self, _i2b_guard_token)):
				return
			_i2b2_c_emitting_job = true
			job_completed.emit()
			_i2b2_c_emitting_job = false
		return
	if state != State.CONSTRUCTING:
		return
	_set_state(State.COMPLETE)
	job_completed.emit()


func _set_state(next_state: State) -> void:
	if state == next_state:
		return
	state = next_state
	state_changed.emit(next_state)


# A guarded job still receives its worker grant exclusively through its
# original scheduler. Normal readiness revocation is always available.
func c5p_grant_builder_slot(scheduler: Node) -> bool:
	if _i2b_guard_latched or not _c5p_builder_guard_latched or _c5p_builder_guard_owner == null or state not in [State.QUEUED, State.PAUSED]:
		return false
	var controller := _c5p_builder_guard_owner.get_ref() as SpecializedDroneBuilderE3d5c6fB3
	if not is_instance_valid(controller) or not controller.c5p_take_slot_grant(self, scheduler):
		return false
	_power_available = true
	_materials_available = true
	_workers_available = true
	_refresh_readiness()
	return state == State.CONSTRUCTING

# Direct advance() stays closed even inside a signal callback. The named
# owner consumes a one-shot permit before the lifecycle emits any signals.
func c5p_advance_builder(controller: Node, delta: float) -> bool:
	if _i2b_guard_latched or not _c5p_builder_guard_latched or _c5p_builder_guard_owner == null or _c5p_builder_guard_owner.get_ref() != controller or state != State.CONSTRUCTING or not is_finite(delta) or delta <= 0.0 or delta > 1.0:
		return false
	if not is_instance_valid(controller) or not controller.c5p_take_work_tick(self, delta):
		return false
	_lifecycle.advance(delta)
	return true

var _i2b2_b_guard_latched: bool = false
var _i2b2_b_slot: RefCounted
var _i2b2_b_ever_granted: bool = false
var _i2b2_b_clock_permit: StringName = &""
var _i2b2_b_revoking: bool = false
var _i2b2_b_invalidated: bool = false

func i2b2_b_guarded() -> bool:
	return _i2b2_b_guard_latched

func i2b2_b_take_lifecycle_permit(clock: RefCounted, generation: RefCounted, action: StringName) -> bool:
	if not _i2b2_b_guard_latched or clock != _lifecycle or generation != _i2b_guard_token or action == &"" or _i2b2_b_clock_permit != action or _i2b2_b_invalidated:
		return false
	_i2b2_b_clock_permit = &""
	return true

# A ten-second guarded clock can only be selected by the exact admitted
# U1A owner during the original, still-unconsumed latch permit.
func u1a_storage_clock_authorized(clock: RefCounted, generation: RefCounted, duration: float = 10.0) -> bool:
	if not _i2b2_b_guard_latched or not _i2b2_c_guard_latched or _i2b2_b_invalidated or _i2b2_b_clock_permit != &"latch" or clock != _lifecycle or generation == null or generation != _i2b_guard_token or _i2b_guard_owner == null:
		return false
	var owner := _i2b_guard_owner.get_ref() as Node
	return i2b_guard_matches(owner, generation) and owner.get_parent().scene_file_path in ["res://scenes/core/main_gameplay_u1a.tscn", "res://scenes/core/main_gameplay_u1b.tscn", "res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] and owner.has_method("u1a_guarded_clock_duration") and float(owner.call("u1a_guarded_clock_duration", self, generation)) == duration and (duration == 10.0 or owner.get_parent().scene_file_path in ["res://scenes/core/main_gameplay_u1b.tscn", "res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"])

func i2b2_b_grant_original(owner: Node, generation: RefCounted, slot: RefCounted) -> bool:
	if not _i2b2_b_guard_latched or _i2b2_b_invalidated or _i2b2_b_ever_granted or _i2c_cancel_frozen or slot == null or state != State.QUEUED or not _i2b_unclaimed() or not i2b_guard_matches(owner, generation):
		return false
	if not bool(owner.call("i2b2_b_take_job_permit", self, generation, slot, &"grant", 0.0)):
		return false
	_i2b2_b_ever_granted = true
	_i2b2_b_slot = slot
	_i2b2_b_clock_permit = &"start"
	var ok := _lifecycle.i2b2_b_start(self, generation)
	_i2b2_b_clock_permit = &""
	if not ok:
		_i2b2_b_invalidate()
		return false
	_power_available = true
	_materials_available = true
	_workers_available = true
	_set_state(State.CONSTRUCTING)
	return state == State.CONSTRUCTING and not _i2b2_b_invalidated

func i2b2_b_work_original(owner: Node, generation: RefCounted, slot: RefCounted, delta: float) -> bool:
	if not _i2b2_b_guard_latched or _i2b2_b_invalidated or slot == null or slot != _i2b2_b_slot or state != State.CONSTRUCTING or not get_wait_reasons().is_empty() or not i2b_guard_matches(owner, generation):
		return false
	if not is_finite(delta) or delta <= 0.0 or delta > 0.1 or not bool(owner.call("i2b2_b_take_job_permit", self, generation, slot, &"work", delta)):
		return false
	_i2b2_b_clock_permit = &"work"
	var ok := _lifecycle.i2b2_b_advance_nonterminal(self, generation, delta)
	_i2b2_b_clock_permit = &""
	return ok and state == State.CONSTRUCTING and not _i2b2_b_invalidated

func i2b2_b_revoke_original(owner: Node, generation: RefCounted) -> bool:
	if not _i2b2_b_guard_latched or _i2b_guard_owner == null or _i2b_guard_owner.get_ref() != owner or generation != _i2b_guard_token or not is_instance_valid(owner) or not bool(owner.call("i2b2_b_take_revoke_permit", self, generation)):
		return false
	_i2b2_b_invalidate()
	return true

func _i2b2_b_invalidate() -> void:
	if not _i2b2_b_guard_latched or _i2b2_b_invalidated:
		return
	_i2b2_b_invalidated = true
	_i2b2_b_clock_permit = &""
	_i2b2_b_slot = null
	_power_available = false
	_materials_available = false
	_workers_available = false
	_i2b2_b_revoking = true
	if state == State.CONSTRUCTING:
		_set_state(State.PAUSED)
	_i2b2_b_revoking = false


# Permanent C enrollment is derived only at the original B job latch.
var _i2b2_c_guard_latched: bool = false
var _i2b2_c_terminal_open: bool = false
var _i2b2_c_event_consumed: bool = false
var _i2b2_c_setting_complete: bool = false
var _i2b2_c_emitting_job: bool = false
var _i2b2_c_released: bool = false

func i2b2_c_guarded() -> bool:
	return _i2b2_c_guard_latched

func i2b2_c_finish_original(owner: Node, generation: RefCounted, slot: RefCounted, delta: float) -> bool:
	if not _i2b2_c_guard_latched or _i2b2_b_invalidated or _i2b2_c_terminal_open or _i2b2_c_event_consumed or state != State.CONSTRUCTING or slot == null or slot != _i2b2_b_slot or not get_wait_reasons().is_empty() or not i2b_guard_matches(owner, generation):
		return false
	if not is_finite(delta) or delta <= 0.0 or delta > 0.1 or _lifecycle.elapsed_seconds != _lifecycle.i2b2_b_terminal_boundary() or not bool(owner.call("i2b2_c_take_job_permit", self, generation, slot, &"terminal", delta)):
		return false
	_i2b2_c_terminal_open = true
	_i2b2_b_clock_permit = &"terminal"
	var ok := _lifecycle.i2b2_c_advance_terminal(self, generation, delta)
	_i2b2_b_clock_permit = &""
	_i2b2_c_terminal_open = false
	return ok and _i2b2_c_event_consumed and state == State.COMPLETE and not _i2b2_b_invalidated

func i2b2_c_clock_live(clock: RefCounted, generation: RefCounted) -> bool:
	var owner := _i2b_guard_owner.get_ref() as Node if _i2b_guard_owner != null else null
	return _i2b2_c_guard_latched and _i2b2_c_terminal_open and not _i2b2_b_invalidated and clock == _lifecycle and state == State.CONSTRUCTING and i2b_guard_matches(owner, generation) and bool(owner.call("i2b2_c_clock_live", self, generation))

func i2b2_c_clock_completed(clock: RefCounted, generation: RefCounted) -> bool:
	var owner := _i2b_guard_owner.get_ref() as Node if _i2b_guard_owner != null else null
	return _i2b2_c_guard_latched and _i2b2_c_terminal_open and _i2b2_c_event_consumed and not _i2b2_b_invalidated and clock == _lifecycle and state == State.COMPLETE and i2b_guard_matches(owner, generation) and bool(owner.call("i2b2_c_job_event_live", self, generation))

func i2b2_c_release_original(owner: Node, generation: RefCounted, slot: RefCounted) -> bool:
	if not _i2b2_c_guard_latched or _i2b2_b_invalidated or _i2b2_c_terminal_open or not _i2b2_c_event_consumed or _i2b2_c_released or state != State.COMPLETE or slot == null or slot != _i2b2_b_slot or not i2b_guard_matches(owner, generation):
		return false
	if not bool(owner.call("i2b2_c_take_job_permit", self, generation, slot, &"release", 0.0)):
		return false
	_i2b2_b_slot = null
	_power_available = false
	_materials_available = false
	_workers_available = false
	_i2b2_c_released = true
	return true


# I2C expected outage pause keeps the permanent B/C clock latch intact.
# No regrant after permanent invalidation; a fresh slot is required.
var _i2c_guard_latched: bool = false
var _i2c_paused: bool = false
var _i2c_state_emitting: bool = false

func i2c_pause_original(owner: Node, generation: RefCounted, slot: RefCounted) -> bool:
	if not _i2c_guard_latched or not _i2b2_c_guard_latched or _i2b2_b_invalidated or _i2c_paused or _i2b2_b_clock_permit != &"" or _i2b2_c_terminal_open or _i2b2_c_event_consumed or state != State.CONSTRUCTING or slot == null or slot != _i2b2_b_slot or _lifecycle.state != ConstructionLifecycle.State.CONSTRUCTING or not i2b_guard_matches(owner, generation):
		return false
	if not bool(owner.call("i2c_take_job_permit", self, generation, slot, &"pause")):
		return false
	_i2b2_b_clock_permit = &""
	_i2b2_b_slot = null
	_power_available = false
	_materials_available = false
	_workers_available = false
	_i2c_paused = true
	_i2c_state_emitting = true
	_set_state(State.PAUSED)
	_i2c_state_emitting = false
	return state == State.PAUSED and not _i2b2_b_invalidated

func i2c_resume_original(owner: Node, generation: RefCounted, slot: RefCounted) -> bool:
	if not _i2c_guard_latched or not _i2c_paused or _i2c_cancel_frozen or _i2b2_b_invalidated or _i2b2_b_clock_permit != &"" or _i2b2_c_terminal_open or _i2b2_c_event_consumed or state != State.PAUSED or slot == null or _i2b2_b_slot != null or not _i2b2_b_ever_granted or _lifecycle.state != ConstructionLifecycle.State.CONSTRUCTING or not i2b_guard_matches(owner, generation):
		return false
	if not bool(owner.call("i2c_take_job_permit", self, generation, slot, &"resume_grant")):
		return false
	_i2b2_b_slot = slot
	_power_available = true
	_materials_available = true
	_workers_available = true
	_i2c_paused = false
	_i2c_state_emitting = true
	_set_state(State.CONSTRUCTING)
	_i2c_state_emitting = false
	return state == State.CONSTRUCTING and not _i2b2_b_invalidated


var _i2c_cancel_emitting: bool = false
var _i2c_cancel_frozen: bool = false

func i2c_cancel_settled(owner: Node, generation: RefCounted, token: RefCounted) -> bool:
	if not _i2c_guard_latched or _i2b2_b_invalidated or _i2c_cancel_emitting or not _i2c_cancel_frozen or state not in [State.QUEUED, State.PAUSED] or _i2b2_b_slot != null or _power_available or _materials_available or _workers_available or _i2b2_b_clock_permit != &"" or _i2b2_c_event_consumed or not i2b_guard_matches(owner, generation) or not bool(owner.call("i2c_take_cancel_permit", self, token, &"cancel")):
		return false
	_i2c_cancel_emitting = true
	_set_state(State.CANCELLED)
	job_cancelled.emit()
	_i2c_cancel_emitting = false
	return state == State.CANCELLED


func i2c_freeze_cancel(owner: Node, generation: RefCounted, token: RefCounted) -> bool:
	if not _i2c_guard_latched or _i2c_cancel_frozen or _i2b2_b_invalidated or state not in [State.QUEUED, State.PAUSED] or _i2b2_b_slot != null or _power_available or _materials_available or _workers_available or _i2b2_b_clock_permit != &"" or _i2b2_c_terminal_open or _i2b2_c_event_consumed or not i2b_guard_matches(owner, generation) or not bool(owner.call("i2c_take_cancel_permit", self, token, &"freeze")):
		return false
	_i2c_cancel_frozen = true
	return true
