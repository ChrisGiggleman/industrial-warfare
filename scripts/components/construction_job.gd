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
var _c5p_builder_guard_latched: bool = false
var _c5p_builder_guard_owner: WeakRef

func latch_c5p_builder_guard(controller: Node) -> bool:
	if _c5p_builder_guard_latched or state != State.QUEUED or not is_instance_valid(controller) or not controller.is_inside_tree() or controller.is_queued_for_deletion():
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
	if not _configured:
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
	if not _configured or state != State.PLANNED:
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
	if state == State.COMPLETE or state == State.CANCELLED:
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
	if _c5p_builder_guard_latched or state != State.CONSTRUCTING:
		return
	_lifecycle.advance(delta)


func set_work_multiplier(multiplier: float) -> bool:
	if _c5p_builder_guard_latched or not _configured or state == State.COMPLETE or state == State.CANCELLED:
		return false
	return _lifecycle.set_work_multiplier(multiplier)


func cancel() -> bool:
	if state == State.COMPLETE or state == State.CANCELLED:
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
	if not _c5p_builder_guard_latched or _c5p_builder_guard_owner == null or state not in [State.QUEUED, State.PAUSED]:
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
	if not _c5p_builder_guard_latched or _c5p_builder_guard_owner == null or _c5p_builder_guard_owner.get_ref() != controller or state != State.CONSTRUCTING or not is_finite(delta) or delta <= 0.0 or delta > 1.0:
		return false
	if not is_instance_valid(controller) or not controller.c5p_take_work_tick(self, delta):
		return false
	_lifecycle.advance(delta)
	return true
