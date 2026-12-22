extends RefCounted
class_name ConstructionLifecycle

# =============================================================================
# CONSTRUCTION LIFECYCLE — TIME-BASED BUILDING ACTIVATION FOUNDATION
# =============================================================================
# Owns construction timing and state only. Does not instantiate buildings,
# consume materials, start production, or change world placement.
# World integration will attach this model after independent validation.

signal progress_changed(progress: float)
signal construction_completed

enum State {
	PLANNED,
	CONSTRUCTING,
	COMPLETE
}

var state: State = State.PLANNED
var required_seconds: float = 0.0
var elapsed_seconds: float = 0.0
var work_multiplier: float = 1.0


func configure(duration: float) -> bool:
	if _i2b2_b_latched:
		return false
	if not is_finite(duration) or duration < 0.0:
		return false
	state = State.PLANNED
	required_seconds = duration
	elapsed_seconds = 0.0
	work_multiplier = 1.0
	return true


func start() -> bool:
	if _i2b2_b_latched:
		return false
	return _start_internal()

func _start_internal() -> bool:
	if _i2b2_b_latched:
		return false
	if state != State.PLANNED:
		return false
	state = State.CONSTRUCTING
	if required_seconds <= 0.0:
		_complete()
	return true


func advance(delta: float) -> void:
	if _i2b2_b_latched:
		return
	_advance_internal(delta)

func _advance_internal(delta: float) -> void:
	if _i2b2_b_latched:
		return
	if state != State.CONSTRUCTING:
		return
	if not is_finite(delta) or delta <= 0.0:
		return
	if not is_finite(work_multiplier) or work_multiplier <= 0.0:
		return
	elapsed_seconds = minf(
		required_seconds, elapsed_seconds + delta * work_multiplier
	)
	progress_changed.emit(get_progress())
	if elapsed_seconds >= required_seconds:
		_complete()


func set_work_multiplier(value: float) -> bool:
	if _i2b2_b_latched:
		return false
	if not is_finite(value) or value <= 0.0:
		return false
	work_multiplier = value
	return true


func get_progress() -> float:
	if state == State.COMPLETE:
		return 1.0
	if required_seconds <= 0.0:
		return 0.0
	return clampf(elapsed_seconds / required_seconds, 0.0, 1.0)


func is_operational() -> bool:
	return state == State.COMPLETE


func get_remaining_seconds() -> float:
	return maxf(0.0, required_seconds - elapsed_seconds)


func _complete() -> void:
	if _i2b2_b_latched:
		return
	if state == State.COMPLETE:
		return
	elapsed_seconds = required_seconds
	state = State.COMPLETE
	progress_changed.emit(1.0)
	construction_completed.emit()

# B-only permanent guard, separate from all legacy clocks.
var _i2b2_b_latched: bool = false
var _i2b2_b_owner: WeakRef
var _i2b2_b_generation: RefCounted
var _i2b2_b_pinned_duration: float = 18.0

# Keep the original exact 17.9-second Press boundary. Storage uses the
# analogous 9.9-second boundary; neither can cross it without terminal permit.
func i2b2_b_terminal_boundary() -> float:
	return _i2b2_b_pinned_duration - 0.1

func i2b2_b_latch(job: RefCounted, generation: RefCounted, duration: float = 18.0) -> bool:
	if _i2b2_b_latched or job == null or generation == null or state != State.PLANNED or duration not in [2.0, 5.0, 10.0, 12.0, 15.0, 16.0, 18.0, 20.0] or required_seconds != duration or elapsed_seconds != 0.0 or work_multiplier != 1.0:
		return false
	if duration != 18.0:
		# Exact job script avoids a circular class dependency on ConstructionJob,
		# which itself owns this clock.
		var job_script := job.get_script() as Script
		if job_script == null or job_script.resource_path != "res://scripts/components/construction_job.gd" or not job.has_method("u1a_storage_clock_authorized") or not bool(job.call("u1a_storage_clock_authorized", self, generation, duration)):
			return false
	if not job.has_method("i2b2_b_take_lifecycle_permit") or not bool(job.call("i2b2_b_take_lifecycle_permit", self, generation, &"latch")):
		return false
	_i2b2_b_latched = true
	_i2b2_b_owner = weakref(job)
	_i2b2_b_generation = generation
	_i2b2_b_pinned_duration = duration
	return true

func _i2b2_b_take(job: RefCounted, generation: RefCounted, action: StringName) -> bool:
	return _i2b2_b_latched and job != null and _i2b2_b_owner.get_ref() == job and generation == _i2b2_b_generation and bool(job.call("i2b2_b_take_lifecycle_permit", self, generation, action))

func i2b2_b_start(job: RefCounted, generation: RefCounted) -> bool:
	if state != State.PLANNED or required_seconds != _i2b2_b_pinned_duration or work_multiplier != 1.0 or not _i2b2_b_take(job, generation, &"start"):
		return false
	state = State.CONSTRUCTING
	return true

func i2b2_b_advance_nonterminal(job: RefCounted, generation: RefCounted, delta: float) -> bool:
	if state != State.CONSTRUCTING or required_seconds != _i2b2_b_pinned_duration or work_multiplier != 1.0 or not is_finite(delta) or delta <= 0.0 or delta > 0.1 or not is_finite(elapsed_seconds) or elapsed_seconds < 0.0 or elapsed_seconds >= i2b2_b_terminal_boundary():
		return false
	var next := minf(i2b2_b_terminal_boundary(), elapsed_seconds + delta)
	if next <= elapsed_seconds or next >= required_seconds or not _i2b2_b_take(job, generation, &"work"):
		return false
	elapsed_seconds = next
	progress_changed.emit(get_progress())
	return true


# I2B2-C: terminal work is distinct from the permanently capped B API.
var _i2b2_c_emitting: bool = false
var _i2b2_c_finished: bool = false

func i2b2_c_advance_terminal(job: RefCounted, generation: RefCounted, delta: float) -> bool:
	if _i2b2_c_finished or state != State.CONSTRUCTING or required_seconds != _i2b2_b_pinned_duration or elapsed_seconds != i2b2_b_terminal_boundary() or work_multiplier != 1.0:
		return false
	if not is_finite(delta) or delta <= 0.0 or delta > 0.1 or absf((required_seconds - elapsed_seconds) - delta) > 0.000001:
		return false
	if not _i2b2_b_take(job, generation, &"terminal"):
		return false
	_i2b2_c_finished = true
	elapsed_seconds = required_seconds
	state = State.COMPLETE
	progress_changed.emit(1.0)
	# A callback can invalidate the original job. Never emit a second event or
	# continue a terminal transaction after loss of its live admission.
	if not bool(job.call("i2b2_c_clock_live", self, generation)):
		return false
	_i2b2_c_emitting = true
	construction_completed.emit()
	_i2b2_c_emitting = false
	return bool(job.call("i2b2_c_clock_completed", self, generation))
