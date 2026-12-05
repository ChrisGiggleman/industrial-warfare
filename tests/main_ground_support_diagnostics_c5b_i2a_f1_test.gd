extends Node3D

# F1-B0 observation only. No controller configuration, placement or admission.
const SCENES := [
	preload("res://scenes/core/main.tscn"),
	preload("res://scenes/core/playable_main_construction_foundation_c5b_i1.tscn"),
	preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2.tscn")
]
const SCOPES := ["Main", "I1", "I2A"]
const REPEATS := 10
const HUB := Vector3(-4.5, 0, 3.5)
const PRESS_A := Vector3(-4.5, 0, 0.5)
const PRESS_B := Vector3(-7.5, 0, 0.5)
const CORNERS := [Vector3(-0.98, 0, -0.98), Vector3(-0.98, 0, 0.98), Vector3(0.98, 0, -0.98), Vector3(0.98, 0, 0.98)]
const FAULTS := ["missing", "disabled", "wrong_layer", "foreign", "displaced", "scaled", "tilted", "altered_size", "hub_blocker", "press_area", "edge", "elevated", "below"]
const REPORT := "user://i2a_f1_b0_ground_diagnostics.jsonl"
var _world: Node3D
var _body: StaticBody3D
var _collision: CollisionShape3D
var _injected: CollisionObject3D
var _scope_label: String
var _trial: String
var _phase: String
var _report: FileAccess
var _stats: Dictionary = {}
var _fresh_count: int = 0
var _fault_count: int = 0
var _fault_matches: int = 0
var _fault_results: Array[Dictionary] = []
var _integrity_errors: int = 0
var _threaded: bool = false

func _ready() -> void:
	call_deferred("_run")

func _v(v: Vector3) -> Array:
	return [v.x, v.y, v.z]

func _transform(t: Transform3D) -> Dictionary:
	return {"origin": _v(t.origin), "x": _v(t.basis.x), "y": _v(t.basis.y), "z": _v(t.basis.z)}

func _emit(kind: String, data: Dictionary, show_in_output: bool = false) -> void:
	var row := {"kind": kind, "scope": _scope_label, "trial": _trial, "phase": _phase, "physics_frame": Engine.get_physics_frames(), "data": data}
	# Full precision JSON, vectors represented by numeric components, IDs by strings.
	var line := JSON.stringify(row, "", true, true)
	if _report != null:
		_report.store_line(line)
	if show_in_output:
		print("F1-B0 ", line)

func _problem(reason: String) -> void:
	_integrity_errors += 1
	_emit("integrity_error", {"reason": reason}, true)

func _identity(obj: Object) -> Dictionary:
	if not is_instance_valid(obj):
		return {}
	var data := {"id": str(obj.get_instance_id()), "class": obj.get_class()}
	if obj is Node:
		data["path"] = str((obj as Node).get_path())
	if obj is CollisionObject3D:
		var co := obj as CollisionObject3D
		data["rid"] = str(co.get_rid())
		data["layer"] = co.collision_layer
		data["mask"] = co.collision_mask
	return data

func _owners(co: CollisionObject3D) -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	if not is_instance_valid(co):
		return result
	for shape_owner_id: int in co.get_shape_owners():
		for i: int in range(co.shape_owner_get_shape_count(shape_owner_id)):
			var shape := co.shape_owner_get_shape(shape_owner_id, i)
			result.append({"owner_id": shape_owner_id, "index": co.shape_owner_get_shape_index(shape_owner_id, i),
				"owner": _identity(co.shape_owner_get_owner(shape_owner_id)), "disabled": co.is_shape_owner_disabled(shape_owner_id),
				"shape_id": str(shape.get_instance_id()), "shape_rid": str(shape.get_rid()), "shape_class": shape.get_class(),
				"owner_transform": _transform(co.shape_owner_get_transform(shape_owner_id))})
	return result

func _top_at(point: Vector3) -> Variant:
	if not is_instance_valid(_collision) or not _collision.shape is BoxShape3D:
		return null
	var box := _collision.shape as BoxShape3D
	var t := _collision.global_transform
	var top := t * Vector3(0, box.size.y * 0.5, 0)
	var normal := (t.basis.z.cross(t.basis.x)).normalized()
	if absf(normal.y) < 0.000001:
		return null
	return top.y - (normal.x * (point.x - top.x) + normal.z * (point.z - top.z)) / normal.y

func _geometry() -> Dictionary:
	var ground := _world.get_node("Ground") as Node3D
	var result := {"scene": _world.scene_file_path, "root": _identity(_world), "root_transform": _transform(_world.global_transform),
		"ground": _identity(ground), "ground_transform": _transform(ground.global_transform),
		"body": _identity(_body), "body_transform": _transform(_body.global_transform), "owners": _owners(_body),
		"collision": _identity(_collision), "canonical": false, "nominal_top": 0.0}
	if not is_instance_valid(_collision) or not _collision.shape is BoxShape3D:
		return result
	var box := _collision.shape as BoxShape3D
	var owners: Array = result.owners
	result.merge({"disabled": _collision.disabled, "shape_id": str(box.get_instance_id()), "shape_rid": str(box.get_rid()),
		"size": _v(box.size), "margin": box.margin, "collision_transform": _transform(_collision.global_transform),
		"live_top_at_origin": _top_at(Vector3.ZERO)}, true)
	# Exact node/shape-owner relationship plus authored geometry, independent of ray residual.
	result.canonical = _body.get_parent() == ground and _collision.get_parent() == _body and not _collision.disabled and _body.collision_layer == 1 and owners.size() == 1 and owners[0].owner.get("id", "") == str(_collision.get_instance_id()) and owners[0].shape_id == str(box.get_instance_id()) and not owners[0].disabled and _world.global_transform.is_equal_approx(Transform3D.IDENTITY) and ground.global_transform.is_equal_approx(Transform3D.IDENTITY) and _body.global_transform.is_equal_approx(Transform3D.IDENTITY) and _collision.global_transform.is_equal_approx(Transform3D(Basis.IDENTITY, Vector3(0, -0.05, 0))) and box.size.is_equal_approx(Vector3(20, 0.1, 20))
	return result

func _ray(label: String, mode: String, start: Vector3, end: Vector3, candidate_y: float, limit: float, baseline: bool) -> Dictionary:
	var space := _world.get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(start, end, 1)
	var hit := space.intersect_ray(query)
	var data := {"label": label, "mode": mode, "from": _v(start), "to": _v(end), "mask": 1,
		"candidate_y": candidate_y, "original_limit": limit, "empty": hit.is_empty(), "identity_ok": false,
		"normal_ok": false, "segment_ok": false, "within_original": false, "category": "empty"}
	if not hit.is_empty():
		var co := hit.get("collider") as CollisionObject3D
		var pos: Vector3 = hit.position
		var normal: Vector3 = hit.normal
		var shape_index: int = hit.shape
		var mapped: Dictionary = {}
		for owner_record: Dictionary in _owners(co):
			if owner_record.index == shape_index:
				mapped = owner_record
				break
		var identity_ok: bool = is_instance_valid(_collision) and is_instance_valid(co) and co == _body and hit.collider_id == _body.get_instance_id() and hit.rid == _body.get_rid() and mapped.get("owner", {}).get("id", "") == str(_collision.get_instance_id()) and is_instance_valid(_collision.shape) and mapped.get("shape_id", "") == str(_collision.shape.get_instance_id()) and not mapped.get("disabled", true) and not _collision.disabled
		var live_top: Variant = _top_at(pos)
		var segment := end - start
		var fraction := (pos - start).dot(segment) / segment.length_squared()
		var segment_ok := pos.is_finite() and fraction >= -0.0001 and fraction <= 1.0001 and (start + segment * fraction).distance_to(pos) <= 0.001
		data.merge({"collider": _identity(co), "hit_id": str(hit.collider_id), "hit_rid": str(hit.rid),
			"shape_index": shape_index, "shape_owner": mapped, "face_index": hit.get("face_index", -1),
			"position": _v(pos), "normal": _v(normal), "identity_ok": identity_ok, "normal_ok": normal.is_finite() and normal.dot(Vector3.UP) >= 0.99, "segment_ok": segment_ok,
			"nominal_residual": pos.y, "live_top": live_top, "live_residual": null if live_top == null else pos.y - float(live_top),
			"candidate_residual": pos.y - candidate_y, "within_original": absf(pos.y - candidate_y) <= limit}, true)
		if not identity_ok:
			data.category = "wrong_identity"
		elif not data.normal_ok or not segment_ok:
			data.category = "invalid_normal_or_position"
		elif not data.within_original:
			data.category = "vertical_mismatch"
		else:
			data.category = "within_original"
	_emit("ray", data)
	if baseline:
		_accumulate(mode, label, data)
	return data

func _accumulate(mode: String, label: String, data: Dictionary) -> void:
	# Per-scope/mode/phase maxima; no pooling faults or hiding invalid samples.
	var key := _scope_label + "/" + mode + "/" + _phase
	if not _stats.has(key):
		_stats[key] = {"samples": 0, "empty": 0, "wrong_identity": 0, "invalid_support": 0, "outside_original": 0,
			"valid_identity_samples": 0, "max_abs_nominal": null, "max_abs_live": null, "max_abs_candidate": null, "max_nominal_at": {}}
	var s: Dictionary = _stats[key]
	s.samples += 1
	if data.empty:
		s.empty += 1
		return
	if not data.identity_ok:
		s.wrong_identity += 1
		return
	s.valid_identity_samples += 1
	if not data.normal_ok or not data.segment_ok:
		s.invalid_support += 1
	if not data.within_original:
		s.outside_original += 1
	var residual := absf(float(data.nominal_residual))
	if s.max_abs_nominal == null or residual > float(s.max_abs_nominal):
		s.max_abs_nominal = residual
		s.max_nominal_at = {"trial": _trial, "label": label, "position": data.position}
	if data.live_residual != null:
		var live := absf(float(data.live_residual))
		if s.max_abs_live == null or live > float(s.max_abs_live):
			s.max_abs_live = live
	var candidate := absf(float(data.candidate_residual))
	if s.max_abs_candidate == null or candidate > float(s.max_abs_candidate):
		s.max_abs_candidate = candidate

func _blockers(label: String, center: Vector3, hub_exclusion: bool) -> Dictionary:
	var shape := BoxShape3D.new()
	shape.size = Vector3(1.96, 0.96, 1.96)
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform = Transform3D(Basis.IDENTITY, center + Vector3.UP * 0.5)
	query.collision_mask = 6
	query.collide_with_areas = true
	var excluded: Array[RID] = []
	var hub_body := _world.get_node_or_null("MainHub/BuildingBody") as StaticBody3D
	if hub_exclusion and is_instance_valid(hub_body):
		excluded.append(hub_body.get_rid())
	query.exclude = excluded
	var space := _world.get_world_3d().direct_space_state
	var first := space.intersect_shape(query, 1)
	var all_hits := space.intersect_shape(query, 32)
	var hits: Array[Dictionary] = []
	var injected_hit := false
	for hit: Dictionary in all_hits:
		var obj := hit.get("collider") as CollisionObject3D
		hits.append({"collider": _identity(obj), "id": str(hit.collider_id), "rid": str(hit.rid), "shape_index": hit.shape})
		if is_instance_valid(_injected) and obj == _injected and hit.collider_id == _injected.get_instance_id() and hit.rid == _injected.get_rid():
			injected_hit = true
	var result := {"label": label, "center": _v(center), "mask": 6, "areas": true, "size": _v(shape.size),
		"excluded_hub": not excluded.is_empty(), "excluded_rids": str(excluded), "first_count": first.size(),
		"hits": hits, "injected_hit": injected_hit}
	_emit("blockers", result)
	return result

func _sample() -> void:
	var geo := _geometry()
	_emit("geometry", geo)
	if not geo.canonical:
		_problem("baseline authored geometry or shape mapping not canonical")
	var centers: Array[Vector3] = [HUB, PRESS_A, PRESS_B]
	var names := ["hub", "press_a", "press_b"]
	var camera := _world.get_node("CameraRig/Camera3D") as Camera3D
	var ray_length := float(_world.get_node("WorldInteraction").get("ray_length"))
	for i: int in range(centers.size()):
		var center := centers[i]
		var limit := 0.02 if i == 0 else 0.025
		for j: int in range(CORNERS.size()):
			var point: Vector3 = center + CORNERS[j]
			var label := str(names[i]) + "_corner_" + str(j)
			_ray(label, "long_hub" if i == 0 else "long_press", point + Vector3.UP, point - Vector3.UP, center.y, limit, true)
			var top: Variant = _top_at(point)
			# Diagnostic fallback only to retain missing-geometry evidence; never support permission.
			var short_center := Vector3(point.x, float(top) if top != null else 0.0, point.z)
			_ray(label, "short_hub" if i == 0 else "short_press", short_center + Vector3.UP * 0.25, short_center - Vector3.UP * 0.25, center.y, limit, true)
		_blockers(str(names[i]), center, i == 0)
		# Deterministic screen projection toward the canonical point, not an actual mouse event.
		var screen := camera.unproject_position(center)
		var origin := camera.project_ray_origin(screen)
		var direction := camera.project_ray_normal(screen)
		_emit("cursor_projection", {"label": names[i], "screen": [screen.x, screen.y], "ray_length": ray_length, "target": _v(center), "camera": _transform(camera.global_transform)})
		_ray(str(names[i]), "cursor_like", origin, origin + direction * ray_length, center.y, 0.025, true)

func _prepare(index: int, trial: String) -> void:
	_scope_label = SCOPES[index]
	_trial = trial
	_phase = "prepare"
	_world = SCENES[index].instantiate() as Node3D
	for path: String in ["ConstructionFoundation", "OrdinaryConstructionAuthority"]:
		var controller := _world.get_node_or_null(path)
		if controller != null:
			controller.set("enable_foundation", false)
	_body = _world.get_node("Ground/StaticBody3D") as StaticBody3D
	_collision = _body.get_node("CollisionShape3D") as CollisionShape3D
	_injected = null

func _attach() -> void:
	add_child(_world)
	# Suppress player input in this disposable fixture, not physics processing of bodies.
	for path: String in ["WorldInteraction", "CameraRig"]:
		var node := _world.get_node(path)
		node.set_process_input(false)
		node.set_process_unhandled_input(false)
		node.set_process_unhandled_key_input(false)
		node.set_process(false)
		node.set_physics_process(false)
	if _world.scene_file_path != SCENES[SCOPES.find(_scope_label)].resource_path:
		_problem("unexpected scene path")

func _check_inert() -> void:
	for path: String in ["ConstructionFoundation", "OrdinaryConstructionAuthority"]:
		var controller := _world.get_node_or_null(path)
		if controller != null:
			if controller.get("enable_foundation") or controller.get("_attempted") or controller.get("_latched"):
				_problem("foundation activation detected")
	if _world.find_children("*", "ConstructionSite", true, false).size() != 0:
		_problem("unexpected construction site")
	var hub := _world.get_node_or_null("MainHub")
	if hub != null:
		var stock := hub.get_node("InventoryComponent") as InventoryComponent
		var network := _world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
		var allocator := _world.get_node("PowerAllocator") as PrototypeConstructionPowerAllocator
		if stock.get_total_amount() != 0 or stock.get_mutation_revision() != 0 or not network._nodes.is_empty() or not allocator._requests.is_empty():
			_problem("unexpected stock, network registration or request")
		for path: String in ["LogisticsDrone", "ConstructionDrone"]:
			var drone := _world.get_node(path) as PrototypeConstructionWorkerDrone
			if drone.is_processing() or drone.is_physics_processing() or drone.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE or drone.cargo_amount() != 0:
				_problem("unexpected drone activity")

func _pairs(count: int) -> void:
	for i: int in range(count):
		await get_tree().physics_frame
		await get_tree().process_frame

func _clear() -> void:
	_check_inert()
	_world.free()
	_world = null
	_body = null
	_collision = null
	_injected = null
	await _pairs(2)
	await get_tree().physics_frame
	var space := get_world_3d().direct_space_state
	if not space.intersect_ray(PhysicsRayQueryParameters3D.create(HUB + Vector3.UP, HUB - Vector3.UP, 1)).is_empty():
		_problem("previous world left a ground hit after teardown")

func _new_obstacle(at: Vector3, size: Vector3, layer: int, area: bool = false) -> void:
	_injected = Area3D.new() if area else StaticBody3D.new()
	_injected.name = "F1DiagnosticObstacle"
	_injected.position = at
	_injected.collision_layer = layer
	_injected.collision_mask = 0
	var collision := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	collision.shape = box
	_injected.add_child(collision)
	_world.add_child(_injected)

func _fault(index: int, name_of_fault: String) -> void:
	_prepare(index, "fault_" + name_of_fault)
	var center := HUB
	match name_of_fault:
		"missing":
			_collision.free()
			_collision = null
		"disabled":
			_collision.disabled = true
		"wrong_layer":
			_body.collision_layer = 8
		"foreign":
			_new_obstacle(HUB + Vector3.UP * 0.10, Vector3(2, 0.1, 2), 1)
		"displaced":
			_body.position.y += 0.15
		"scaled":
			_body.scale.x = 0.8
		"tilted":
			_body.rotation.z = deg_to_rad(5.0)
		"altered_size":
			_collision.shape = _collision.shape.duplicate() as Shape3D
			(_collision.shape as BoxShape3D).size.y = 0.3
		"hub_blocker":
			_new_obstacle(HUB + Vector3.UP * 0.5, Vector3(1, 1, 1), 4)
		"press_area":
			center = PRESS_A
			_new_obstacle(center + Vector3.UP * 0.5, Vector3(1, 1, 1), 4, true)
		"edge":
			center = Vector3(9.5, 0, 9.5)
		"elevated":
			center.y = 0.5
		"below":
			center.y = -0.5
	_attach()
	await _pairs(2)
	await get_tree().physics_frame
	_phase = "fault_physics"
	var geo := _geometry()
	_emit("geometry", geo)
	var long_rows: Array[Dictionary] = []
	var short_rows: Array[Dictionary] = []
	for j: int in range(CORNERS.size()):
		var point: Vector3 = center + CORNERS[j]
		long_rows.append(_ray("corner_" + str(j), "fault_long", point + Vector3.UP, point - Vector3.UP, center.y, 0.02, false))
		var top: Variant = _top_at(point)
		var short_center := Vector3(point.x, float(top) if top != null else 0.0, point.z)
		short_rows.append(_ray("corner_" + str(j), "fault_short", short_center + Vector3.UP * 0.25, short_center - Vector3.UP * 0.25, center.y, 0.02, false))
	var blockers := _blockers(name_of_fault, center, name_of_fault != "press_area")
	var empty := 0
	var foreign := 0
	var height := 0
	var exact := 0
	for row: Dictionary in long_rows:
		if row.empty:
			empty += 1
		elif not row.identity_ok:
			foreign += 1
		else:
			exact += 1
			if not row.within_original:
				height += 1
	var matched := false
	match name_of_fault:
		"missing", "disabled", "wrong_layer":
			matched = not geo.canonical and empty == 4
		"foreign":
			matched = geo.canonical and foreign == 4
		"displaced":
			matched = not geo.canonical and exact == 4 and height == 4
		"scaled", "tilted", "altered_size":
			matched = not geo.canonical
		"hub_blocker", "press_area":
			matched = blockers.first_count > 0 and blockers.injected_hit
		"edge":
			matched = empty > 0 and exact > 0
		"elevated", "below":
			matched = geo.canonical and exact == 4 and height == 4
	var result := {"fault": name_of_fault, "canonical_geometry": geo.canonical, "empty_long": empty, "foreign_long": foreign,
		"exact_long": exact, "height_mismatch_long": height, "blockers": blockers, "expected_observation_matched": matched}
	_fault_count += 1
	if matched:
		_fault_matches += 1
	_fault_results.append({"scope": _scope_label, "fault": name_of_fault, "matched": matched})
	_emit("fault_summary", result, true)
	await _clear()

func _run() -> void:
	_report = FileAccess.open(REPORT, FileAccess.WRITE)
	if _report == null:
		push_error("F1-B0 cannot open evidence file; diagnostic incomplete")
		return
	_threaded = bool(ProjectSettings.get_setting("physics/3d/run_on_separate_thread", false))
	var settings := {}
	for property: Dictionary in ProjectSettings.get_property_list():
		var key: String = property.name
		if key.begins_with("physics/3d/") or key.begins_with("physics/jolt_physics_3d/") or key.begins_with("physics/common/"):
			settings[key] = str(ProjectSettings.get_setting(key))
	_emit("environment", {"godot": Engine.get_version_info(), "os": OS.get_name(), "physics_settings": settings,
		"physics_ticks_per_second": Engine.physics_ticks_per_second, "renderer": RenderingServer.get_current_rendering_method(),
		"report": ProjectSettings.globalize_path(REPORT), "head": "collect git rev-parse HEAD separately",
		"startup_process_sample_enabled": not _threaded}, true)
	for index: int in range(SCENES.size()):
		for i: int in range(REPEATS):
			_prepare(index, "fresh_" + str(i + 1))
			_attach()
			await _pairs(2)
			if not _threaded:
				_phase = "startup_after_two_pairs"
				_sample()
			else:
				_problem("startup process phase skipped: separate physics thread enabled")
			await get_tree().physics_frame
			_phase = "next_physics"
			_sample()
			await get_tree().process_frame
			await _pairs(2)
			await get_tree().physics_frame
			_phase = "later_physics"
			_sample()
			_fresh_count += 1
			_emit("fresh_complete", {"world_id": str(_world.get_instance_id()), "completed": _fresh_count}, true)
			await _clear()
		for name_of_fault: String in FAULTS:
			await _fault(index, name_of_fault)
	_scope_label = "all"
	_trial = "summary"
	_phase = "done"
	for key: String in _stats:
		_emit("baseline_summary", {"group": key, "measurements": _stats[key]}, true)
	_emit("completion", {"fresh_instances": _fresh_count, "expected_fresh": SCENES.size() * REPEATS,
		"fault_cases": _fault_count, "expected_faults": SCENES.size() * FAULTS.size(), "fault_matches": _fault_matches,
		"fault_results": _fault_results, "integrity_errors": _integrity_errors, "status": "REVIEW_REQUIRED",
		"accepted_inventory_unchanged": "103 suites / 1333 expected sections",
		"report": ProjectSettings.globalize_path(REPORT)}, true)
	_report.flush()
	_report.close()
	print("F1-B0 DIAGNOSTIC COLLECTION COMPLETE — NOT CORRECTIVE ACCEPTANCE; REVIEW EVIDENCE.")
