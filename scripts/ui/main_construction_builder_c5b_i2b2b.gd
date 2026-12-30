extends Node
class_name MainConstructionBuilderC5BI2B2B

@export var enable_builder_execution_verification: bool = false
var _enabled_at_start: bool = false
var phase: StringName = &"idle"
var _owner: WeakRef
var _worker: WeakRef
var _site: WeakRef
var _job: ConstructionJob
var _generation: RefCounted
var _token: RefCounted
var _slot: RefCounted
var _expected: Transform3D
var _home: Vector3
var _destination: Vector3
var _handoff := {}
var _target: Vector3
var _assignment: Dictionary = {}
var _arrival: Dictionary = {}
var _drone_permit: StringName = &""
var _delta: float = 0.0
var _busy: bool = false

func _ready() -> void:
	_enabled_at_start = enable_builder_execution_verification
	set_process(false)
	set_physics_process(false)

func _live(n: Variant) -> bool:
	return is_instance_valid(n) and n is Node and n.is_inside_tree() and not n.is_queued_for_deletion()

func exact_context() -> bool:
	if not _enabled_at_start or not enable_builder_execution_verification or not _live(self) or not _live(get_parent()) or get_parent().get_node_or_null("BuilderExecutionVerification") != self or is_processing() or is_physics_processing():
		return false
	var owner := get_parent().get_node_or_null("OrdinaryConstructionAuthority")
	if not _live(owner):
		return false
	var sc := owner.get_script() as Script
	return sc != null and sc.resource_path == "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd" and bool(owner.call("_i2b2_b_context"))

func pristine() -> bool:
	return exact_context() and phase == &"idle" and _token == null and _slot == null and _assignment.is_empty() and _arrival.is_empty() and not _busy

func can_action(action: StringName) -> bool:
	match action:
		&"step": return phase == &"outbound"
		&"grant": return phase == &"arrived" and _slot == null
		&"work": return phase == &"working" and _slot != null
	return false

func bind_original(owner: Node, token: RefCounted, worker: PrototypeConstructionWorkerDrone, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, receipt: Dictionary, order: int) -> bool:
	if not _busy or _token != null or not exact_context() or not _live(owner) or owner != get_parent().get_node_or_null("OrdinaryConstructionAuthority") or not _live(worker) or worker != get_parent().get_node_or_null("ConstructionDrone") or not _live(site) or site.job != job or job == null or not job.i2b_guard_matches(owner, generation) or not job.i2b2_b_guarded() or token == null or receipt.is_empty() or not receipt.is_read_only() or receipt.get("job") != job or receipt.get("generation") != generation or receipt.get("amount") != int(owner.call("u1a_active_amount")) or order < 0:
		return false
	_owner = weakref(owner)
	_worker = weakref(worker)
	_site = weakref(site)
	_job = job
	_generation = generation
	_token = token
	_home = owner.HUB_POSITION + owner.BUILDER_OFFSET
	_destination = _home
	_target = site.global_position + Vector3.UP * 2.0
	_expected = worker.global_transform
	_assignment = {"job": job, "generation": generation, "token": token, "site_id": site.get_instance_id(), "builder_id": worker.get_instance_id(), "home": _home, "target": _target, "escrow": receipt, "allocation_order": order}
	_assignment.make_read_only()
	if job._i2c_guard_latched:
		worker.tree_exiting.connect(_i2c_dependency_exiting.bind(token, generation), CONNECT_ONE_SHOT)
		site.tree_exiting.connect(_i2c_site_exiting.bind(token, generation), CONNECT_ONE_SHOT)
		owner.tree_exiting.connect(_i2c_owner_exiting.bind(token, generation), CONNECT_ONE_SHOT)
	else:
		worker.tree_exiting.connect(_dependency_exiting, CONNECT_ONE_SHOT)
		site.tree_exiting.connect(_site_exiting, CONNECT_ONE_SHOT)
		owner.tree_exiting.connect(_owner_exiting, CONNECT_ONE_SHOT)
	return true

func run_action(owner: Node, token: RefCounted, action: StringName, delta: float, worker: PrototypeConstructionWorkerDrone, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, receipt: Dictionary, order: int) -> bool:
	if _busy or not exact_context() or not _live(owner) or owner != get_parent().get_node_or_null("OrdinaryConstructionAuthority"):
		return false
	if action == &"dispatch":
		if not pristine():
			return false
	elif not can_action(action) or not matches_original(owner, token, worker, site, job, generation) or _assignment.escrow != receipt or _assignment.allocation_order != order:
		return false
	if not bool(owner.call("i2b2_b_take_controller_permit", self, token, action, delta)):
		return false
	_busy = true
	var ok := false
	match action:
		&"dispatch":
			if bind_original(owner, token, worker, site, job, generation, receipt, order):
				_drone_permit = &"launch"
				_delta = 0.0
				ok = worker.i2b2_b_launch(self, token, site, job, generation, _target) and _drone_permit == &""
				phase = &"outbound"
		&"step":
			_drone_permit = &"step"
			_delta = delta
			var predicted := _expected.origin.move_toward(_target, 2.0 * delta)
			ok = worker.i2b2_b_step(self, token, delta) and _drone_permit == &""
			_expected.origin = predicted
			ok = ok and worker.global_transform.is_equal_approx(_expected)
			if ok and worker.i2b2_b_at_target(self, token):
				phase = &"arrived"
				_arrival = {"assignment": _assignment, "position": worker.global_position, "frame": Engine.get_physics_frames()}
				_arrival.make_read_only()
		&"grant":
			ok = acquire_slot()
		&"work":
			ok = arrival_proof() and slot_matches(_slot)
	_drone_permit = &""
	_busy = false
	return ok

func i2b2_b_take_drone_permit(worker: Node, token: RefCounted, action: StringName, target: Vector3, delta: float) -> bool:
	if not exact_context() or not _busy or _drone_permit != action or action == &"" or token != _token or _worker == null or _worker.get_ref() != worker or target != _target or delta != _delta:
		return false
	_drone_permit = &""
	return true

func matches_original(owner: Node, token: RefCounted, worker: PrototypeConstructionWorkerDrone, site: ConstructionSite, job: ConstructionJob, generation: RefCounted) -> bool:
	if not exact_context() or _busy or phase not in [&"outbound", &"arrived", &"working", &"completion_pending", &"i2c_park_return", &"i2c_parked", &"i2c_resume_outbound", &"i2c_resume_arrived"] or _owner == null or _owner.get_ref() != owner or token == null or token != _token or _worker == null or _worker.get_ref() != worker or _site == null or _site.get_ref() != site or not _live(worker) or not _live(site) or site.job != job or job != _job or generation != _generation or _assignment.is_empty() or not _assignment.is_read_only():
		return false
	if not worker.i2b2_b_matches(self, token, site, job, generation) or not worker.global_transform.is_equal_approx(_expected) or not _target.is_equal_approx(site.global_position + Vector3.UP * 2.0):
		return false
	if phase in [&"i2c_park_return", &"i2c_parked", &"i2c_resume_outbound", &"i2c_resume_arrived"]:
		if not bool(owner.call("_i2c_context")) or _slot != null:
			return false
		match phase:
			&"i2c_park_return": return worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING
			&"i2c_parked": return worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED and worker.global_position.distance_to(_home) <= 0.00001
			&"i2c_resume_outbound": return worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.OUTBOUND
			&"i2c_resume_arrived": return arrival_proof()
	if phase == &"outbound":
		return worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.OUTBOUND and _slot == null and _arrival.is_empty()
	return arrival_proof() and ((_slot == null) if phase == &"arrived" else (_slot != null))

func arrival_proof() -> bool:
	var worker := _worker.get_ref() as PrototypeConstructionWorkerDrone if _worker != null else null
	return _live(worker) and not _arrival.is_empty() and _arrival.is_read_only() and _arrival.assignment == _assignment and worker.global_transform.is_equal_approx(_expected) and worker.i2b2_b_at_target(self, _token)

func acquire_slot() -> bool:
	if not _busy or phase != &"arrived" or _slot != null or not arrival_proof():
		return false
	_slot = RefCounted.new()
	phase = &"working"
	return true

func slot_token() -> RefCounted:
	return _slot

func slot_matches(slot: RefCounted) -> bool:
	return slot != null and slot == _slot and phase in [&"working", &"completion_pending"] and arrival_proof()

func invalidate(owner: Node, token: RefCounted) -> void:
	if _owner == null or _owner.get_ref() != owner or token == null or token != _token:
		return
	_drone_permit = &""
	release_slot(owner, token)
	phase = &"quarantined"

func release_slot(owner: Node, token: RefCounted) -> void:
	# Removal only; there is deliberately no re-arm or reacquisition path.
	if _owner == null or _owner.get_ref() != owner or token == null or token != _token:
		return
	_slot = null
	phase = &"quarantined"

func _dependency_exiting() -> void:
	var owner := _owner.get_ref() as Node if _owner != null else null
	if _live(owner):
		owner.call("i2b2_b_dependency_exiting", self, _token)

func _owner_exiting() -> void:
	var owner := _owner.get_ref() as Node if _owner != null else null
	if is_instance_valid(owner):
		invalidate(owner, _token)

func _exit_tree() -> void:
	_dependency_exiting()

func snapshot() -> Dictionary:
	return {"phase": phase, "assignment": _assignment, "arrival": _arrival, "slot_count": 1 if _slot != null else 0, "position": _expected.origin, "completion": _completion, "site_exit_seen": _exit_seen}


# Successful C release is distinct from B's removal-only quarantine.
var _completion: Dictionary = {}
var _exit_seen: bool = false

func i2b2_c_context() -> bool:
	var owner := get_parent().get_node_or_null("OrdinaryConstructionAuthority") if is_instance_valid(get_parent()) else null
	return exact_context() and _live(owner) and bool(owner.call("_i2b2_c_context"))

func _site_exiting() -> void:
	var owner := _owner.get_ref() as Node if _owner != null else null
	var site := _site.get_ref() as ConstructionSite if _site != null else null
	if _live(owner) and not _exit_seen and phase == &"i2c_parked" and is_instance_valid(site) and bool(owner.call("i2c_accept_cancel_builder_exit", self, _token, site)):
		_exit_seen = true
		return
	if i2b2_c_context() and not _exit_seen and not _completion.is_empty() and phase == &"site_pending" and is_instance_valid(site) and bool(owner.call("i2b2_c_accept_builder_site_exit", self, _token, site)):
		_exit_seen = true
		return
	_dependency_exiting()

func i2b2_c_release_success(owner: Node, token: RefCounted, receipt: Dictionary) -> bool:
	if not i2b2_c_context() or _busy or phase != &"completion_pending" or _owner == null or _owner.get_ref() != owner or token == null or token != _token or _slot == null or not arrival_proof() or not _completion.is_empty() or receipt.is_empty() or not receipt.is_read_only() or receipt.get("mission") != token or receipt.get("job") != _job or receipt.get("generation") != _generation or receipt.get("site_id") != _assignment.site_id or receipt.get("builder_id") != _assignment.builder_id or receipt.get("home") != _home or receipt.get("assignment") != _assignment or receipt.get("arrival") != _arrival:
		return false
	if not bool(owner.call("i2b2_c_take_controller_permit", self, token, &"release", 0.0)):
		return false
	_completion = receipt
	_slot = null
	phase = &"site_pending"
	return true

func i2b2_c_matches_completed(owner: Node, token: RefCounted, receipt: Dictionary) -> bool:
	var worker := _worker.get_ref() as PrototypeConstructionWorkerDrone if _worker != null else null
	if not i2b2_c_context() or _busy or _owner == null or _owner.get_ref() != owner or token == null or token != _token or _slot != null or _completion.is_empty() or not _completion.is_read_only() or _completion != receipt or not _live(worker) or worker != get_parent().get_node_or_null("ConstructionDrone") or not worker.global_transform.is_equal_approx(_expected) or not worker.i2b2_c_completion_matches(self, token, receipt):
		return false
	if phase == &"site_pending":
		return worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.AT_SITE and worker.global_position.distance_to(_target) <= 0.00001
	if not _exit_seen:
		return false
	if phase == &"returning":
		return worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING
	if phase == &"retired" and not _handoff.is_empty():
		return is_same(_handoff, owner._direct) and worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING and worker.global_position.distance_to(_handoff.target) <= 0.00001
	if phase in [&"home", &"retired"]:
		return worker.i2b2_c_home_proof(self, token, receipt)
	return false

func i2b2_c_take_drone_permit(worker: Node, token: RefCounted, action: StringName, target: Vector3, delta: float) -> bool:
	if not i2b2_c_context() or not _busy or _worker == null or _worker.get_ref() != worker or token == null or token != _token or action != _drone_permit or action not in [&"return_begin", &"return_step"] or target != _destination or delta != _delta:
		return false
	_drone_permit = &""
	return true

func i2b2_c_run_return(owner: Node, token: RefCounted, receipt: Dictionary, action: StringName, delta: float) -> bool:
	if not _exit_seen or not i2b2_c_matches_completed(owner, token, receipt):
		return false
	if (action == &"return_begin" and (phase != &"site_pending" or delta != 0.0)) or (action == &"return_step" and (phase != &"returning" or not is_finite(delta) or delta <= 0.0 or delta > 0.1)) or action not in [&"return_begin", &"return_step"]:
		return false
	if not bool(owner.call("i2b2_c_take_controller_permit", self, token, action, delta)):
		return false
	var worker := _worker.get_ref() as PrototypeConstructionWorkerDrone
	_busy = true
	_drone_permit = action
	_delta = delta
	var ok := false
	if action == &"return_begin":
		ok = worker.i2b2_c_begin_return(self, token, receipt)
		if ok:
			phase = &"returning"
	else:
		_destination = owner._direct.get("target", _home)
		var predicted := _expected.origin.move_toward(_destination, 2.0 * delta)
		ok = worker.i2b2_c_return_step(self, token, receipt, delta, _destination)
		_expected.origin = predicted
		ok = ok and worker.global_transform.is_equal_approx(_expected)
		if ok and worker.i2b2_c_home_proof(self, token, receipt):
			phase = &"home"
	ok = ok and _drone_permit == &""
	_drone_permit = &""
	_busy = false
	return ok and i2b2_c_matches_completed(owner, token, receipt)

func i2b2_c_retire(owner: Node, token: RefCounted, receipt: Dictionary) -> bool:
	if phase not in [&"home", &"returning"] or not i2b2_c_matches_completed(owner, token, receipt) or not bool(owner.call("i2b2_c_take_controller_permit", self, token, &"retire", 0.0)):
		return false
	if phase == &"returning":
		_handoff = owner._direct
	phase = &"retired"
	return true


# I2C parking/resume uses the same mission and a new slot, not the C success
# receipt and not the B quarantine path.
func i2c_take_drone_permit(worker: Node, token: RefCounted, action: StringName, target: Vector3, delta: float) -> bool:
	var owner := _owner.get_ref() as Node if _owner != null else null
	if not exact_context() or not _live(owner) or not bool(owner.call("_i2c_context")) or not _busy or _drone_permit != action or token == null or token != _token or _worker == null or _worker.get_ref() != worker or delta != _delta:
		return false
	var expected_target := _home if action in [&"pause", &"repark", &"park_step", &"cancel_repark"] else _target
	if target != expected_target:
		return false
	_drone_permit = &""
	return true

func i2c_power_action(owner: Node, token: RefCounted, action: StringName, delta: float) -> bool:
	var worker := _worker.get_ref() as PrototypeConstructionWorkerDrone if _worker != null else null
	var site := _site.get_ref() as ConstructionSite if _site != null else null
	if not _live(owner) or not bool(owner.call("_i2c_context")) or not matches_original(owner, token, worker, site, _job, _generation):
		return false
	if not bool(owner.call("i2c_take_builder_permit", self, token, action, delta)):
		return false
	_busy = true
	var ok := false
	if action == &"resume_grant":
		if phase == &"i2c_resume_arrived" and _slot == null and arrival_proof():
			_slot = RefCounted.new()
			phase = &"completion_pending" if _job._lifecycle.elapsed_seconds >= _job._lifecycle.i2b2_b_terminal_boundary() else &"working"
			ok = true
	else:
		var target := _home if action in [&"pause", &"repark", &"park_step", &"cancel_repark"] else _target
		var predicted := _expected.origin
		if action in [&"park_step", &"resume_step"]:
			predicted = predicted.move_toward(target, 2.0 * delta)
		_drone_permit = action
		_delta = delta
		ok = worker.i2c_builder_motion(self, token, action, target, delta) and _drone_permit == &""
		_expected.origin = predicted
		ok = ok and worker.global_transform.is_equal_approx(_expected)
		if ok:
			match action:
				&"pause", &"repark", &"cancel_repark":
					_slot = null
					_arrival = {}
					phase = &"i2c_park_return"
				&"park_step":
					if worker.global_position.distance_to(_home) <= 0.00001:
						phase = &"i2c_parked"
				&"resume_begin":
					phase = &"i2c_resume_outbound"
				&"resume_step":
					if worker.i2b2_b_at_target(self, token):
						phase = &"i2c_resume_arrived"
						_arrival = {"assignment": _assignment, "position": worker.global_position, "frame": Engine.get_physics_frames()}
						_arrival.make_read_only()
	_drone_permit = &""
	_delta = 0.0
	_busy = false
	return ok

func i2c_rearm(owner: Node, generation: RefCounted, receipt: Dictionary) -> bool:
	if not exact_context() or _busy or _slot != null or (_token != null and (_generation != generation or _job != receipt.job or not _exit_seen or phase not in [&"retired", &"i2c_parked"])) or not bool(owner.call("i2c_take_rearm", self, generation, receipt, &"builder")):
		return false
	if _worker != null:
		var worker := _worker.get_ref() as Node
		if _live(worker):
			var cb := _i2c_dependency_exiting.bind(_token, _generation)
			if worker.tree_exiting.is_connected(cb):
				worker.tree_exiting.disconnect(cb)
			if worker.tree_exiting.is_connected(_dependency_exiting):
				worker.tree_exiting.disconnect(_dependency_exiting)
	var owner_cb := _i2c_owner_exiting.bind(_token, _generation)
	if owner.tree_exiting.is_connected(owner_cb):
		owner.tree_exiting.disconnect(owner_cb)
	if owner.tree_exiting.is_connected(_owner_exiting):
		owner.tree_exiting.disconnect(_owner_exiting)
	_owner = null
	_worker = null
	_site = null
	_job = null
	_generation = null
	_token = null
	_assignment = {}
	_arrival = {}
	_completion = {}
	_handoff = {}
	_exit_seen = false
	_drone_permit = &""
	phase = &"idle"
	return pristine()

func _i2c_dependency_exiting(token: RefCounted, generation: RefCounted) -> void:
	if token == _token and generation == _generation:
		_dependency_exiting()

func _i2c_site_exiting(token: RefCounted, generation: RefCounted) -> void:
	if token == _token and generation == _generation:
		_site_exiting()

func _i2c_owner_exiting(token: RefCounted, generation: RefCounted) -> void:
	if token == _token and generation == _generation:
		_owner_exiting()
