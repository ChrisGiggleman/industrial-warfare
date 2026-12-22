extends Node3D
class_name ConstructionSite

# =============================================================================
# CONSTRUCTION SITE — RESERVED FOOTPRINT AND DELAYED ACTIVATION
# =============================================================================
# Standalone prototype. Live placement routing remains unchanged until tested.

signal building_completed(building: Node3D)

@export var construction_duration: float = 5.0
var target_definition: BuildingDefinition
var lifecycle: ConstructionLifecycle = ConstructionLifecycle.new()
# Opt-in job policy. Null preserves the proven timed-Storage lifecycle.
var job: ConstructionJob = null
var footprint: Vector2i = Vector2i.ONE
var _collision: CollisionShape3D
var compact_blueprint_visuals: bool = false
var _area_selection_highlight: Node3D = null
var _progress_fill: MeshInstance3D = null
var _placeholder_material: StandardMaterial3D = null
var _progress_label: Label3D
var _completed_building: Node3D
# Pending belts have no active inventory connection until construction ends.
var _reserved_belts: Dictionary = {}


func setup(definition: BuildingDefinition, duration: float = 5.0) -> bool:
	if not is_instance_valid(definition) or not is_instance_valid(definition.building_scene):
		return false
	if not lifecycle.configure(duration):
		return false
	target_definition = definition
	construction_duration = duration
	footprint = definition.footprint_tiles
	return true


# =============================================================================
# UNIVERSAL JOB-DRIVEN CONSTRUCTION — OPT-IN
# =============================================================================
# Does not change the original setup() or existing sandbox placement path.
# Call before add_child(). The job keeps the blueprint inactive until the
# player authorizes construction and future services satisfy its gates.

func setup_with_job(
	definition: BuildingDefinition,
	duration: float,
	requires_power: bool = true,
	requires_materials: bool = true,
	requires_workers: bool = true
) -> bool:
	if is_inside_tree() or target_definition != null or job != null:
		return false
	if not setup(definition, duration):
		return false

	var pending := ConstructionJob.new()
	if not pending.configure(
		duration, requires_power, requires_materials, requires_workers
	):
		return false
	job = pending
	return true


# =============================================================================
# DEFINITION-DRIVEN JOB SETUP — OPT-IN
# =============================================================================
# The authoritative duration belongs to the buildable definition, not the
# WorldInteraction hotbar slot. Legacy setup() calls are unaffected.
# Final materials and power requirements will be supplied by later services.

func setup_with_definition_job(
	definition: BuildingDefinition,
	requires_power: bool = true,
	requires_materials: bool = true,
	requires_workers: bool = true
) -> bool:
	if not is_instance_valid(definition):
		return false
	if (
		not is_finite(definition.construction_seconds)
		or definition.construction_seconds <= 0.0
	):
		return false

	return setup_with_job(
		definition,
		definition.construction_seconds,
		requires_power,
		requires_materials,
		requires_workers
	)


func _ready() -> void:
	add_to_group("construction_sites")
	_build_placeholder()
	_build_planned_ports()
	if job != null:
		job.job_completed.connect(_finish_construction)
		job.job_cancelled.connect(_cancel_job_site)
	else:
		lifecycle.construction_completed.connect(_finish_construction)
		if target_definition != null:
			lifecycle.start()
	_refresh_progress_label()


func _process(delta: float) -> void:
	if job != null:
		job.advance(delta)
	else:
		lifecycle.advance(delta)
	_refresh_progress_label()


func _refresh_progress_label() -> void:
	if not is_instance_valid(_progress_label):
		return
	if compact_blueprint_visuals:
		_update_compact_visuals()
		return
	if job == null:
		_progress_label.text = "CONSTRUCTING %d%%" % int(round(get_progress() * 100.0))
		return

	var status: String = ""
	match job.state:
		ConstructionJob.State.PLANNED:
			status = "PLANNED"
		ConstructionJob.State.QUEUED:
			status = "QUEUED"
		ConstructionJob.State.CONSTRUCTING:
			status = "CONSTRUCTING"
		ConstructionJob.State.PAUSED:
			status = "PAUSED"
		ConstructionJob.State.COMPLETE:
			status = "COMPLETE"
		ConstructionJob.State.CANCELLED:
			status = "CANCELLED"
	_progress_label.text = "%s %d%%" % [
		status, int(round(get_progress() * 100.0))
	]


# Compact construction visuals are opt-in for the Factory Testing Sandbox.
# A small 3D progress track replaces overlapping billboard percentages.
func _update_compact_visuals() -> void:
	var state: int = ConstructionJob.State.CONSTRUCTING
	if job != null:
		state = job.state
	var color := Color(0.45, 0.75, 1.0)
	match state:
		ConstructionJob.State.PLANNED:
			color = Color(0.45, 0.75, 1.0)
		ConstructionJob.State.QUEUED:
			color = Color(0.95, 0.7, 0.3)
		ConstructionJob.State.CONSTRUCTING:
			color = Color(0.3, 0.9, 0.55)
		ConstructionJob.State.PAUSED:
			color = Color(0.95, 0.4, 0.3)
	if _placeholder_material != null:
		_placeholder_material.albedo_color = Color(color.r, color.g, color.b, 0.48)
	if is_instance_valid(_progress_fill):
		var progress: float = clampf(get_progress(), 0.0, 1.0)
		_progress_fill.scale.x = maxf(progress, 0.001)
		_progress_fill.position.x = -(1.0 - progress) * 0.45
		var fill_material := _progress_fill.material_override as StandardMaterial3D
		if fill_material != null:
			fill_material.albedo_color = color
	if is_instance_valid(_progress_label):
		# Belt labels are deliberately hidden; direction arrows remain visible.
		_progress_label.visible = (
			not is_instance_valid(target_definition)
			or target_definition.building_id != &"conveyor_belt"
		)
		if _progress_label.visible:
			match state:
				ConstructionJob.State.PLANNED:
					_progress_label.text = "PLAN"
				ConstructionJob.State.QUEUED:
					_progress_label.text = "WAIT"
				ConstructionJob.State.CONSTRUCTING:
					_progress_label.text = "BUILD"
				ConstructionJob.State.PAUSED:
					_progress_label.text = "PAUSED"
				_:
					_progress_label.text = ""


func _build_compact_progress_bar() -> void:
	var track := MeshInstance3D.new()
	track.name = "ConstructionProgressTrack"
	var track_mesh := BoxMesh.new()
	track_mesh.size = Vector3(1.0, 0.035, 0.1)
	track.mesh = track_mesh
	track.position = Vector3(0, 0.78, 0)
	var track_material := StandardMaterial3D.new()
	track_material.albedo_color = Color(0.13, 0.15, 0.2)
	track.material_override = track_material
	add_child(track)
	_progress_fill = MeshInstance3D.new()
	_progress_fill.name = "ConstructionProgressFill"
	var fill_mesh := BoxMesh.new()
	fill_mesh.size = Vector3(0.9, 0.04, 0.1)
	_progress_fill.mesh = fill_mesh
	_progress_fill.position = Vector3(-0.45, 0.81, 0)
	_progress_fill.material_override = StandardMaterial3D.new()
	add_child(_progress_fill)


# =============================================================================
# DRAG-SELECTION HIGHLIGHT — VISUAL ONLY
# =============================================================================
# Called only by the opt-in blueprint area-selection tool. Green border is
# separate from the existing construction progress and does not collide.

func set_blueprint_area_selected(selected: bool) -> void:
	var can_select: bool = (
		selected and job != null
		and job.state == ConstructionJob.State.PLANNED
		and not is_queued_for_deletion()
	)
	if can_select and not is_instance_valid(_area_selection_highlight):
		_build_area_selection_highlight()
	if is_instance_valid(_area_selection_highlight):
		_area_selection_highlight.visible = can_select
	if can_select:
		add_to_group("blueprint_area_selected")
	else:
		remove_from_group("blueprint_area_selected")


func _build_area_selection_highlight() -> void:
	_area_selection_highlight = Node3D.new()
	_area_selection_highlight.name = "AreaSelectionHighlight"
	add_child(_area_selection_highlight)
	var color := StandardMaterial3D.new()
	color.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	color.albedo_color = Color(0.14, 1.0, 0.44, 0.95)
	var width: float = float(footprint.x) + 0.05
	var depth: float = float(footprint.y) + 0.05
	var thickness: float = 0.065
	for side: int in range(4):
		var edge := MeshInstance3D.new()
		edge.name = "SelectionBorder%d" % side
		var mesh := BoxMesh.new()
		if side < 2:
			mesh.size = Vector3(width, 0.035, thickness)
			edge.position.z = (depth * 0.5 if side == 0 else -depth * 0.5)
		else:
			mesh.size = Vector3(thickness, 0.035, depth)
			edge.position.x = (width * 0.5 if side == 2 else -width * 0.5)
		edge.position.y = 0.69
		edge.mesh = mesh
		edge.material_override = color
		_area_selection_highlight.add_child(edge)


func _cancel_job_site() -> void:
	# In I2C a synthetic cancel signal must never delete a stocked site.
	if job != null and job._i2c_guard_latched and (job.state != ConstructionJob.State.CANCELLED or (job._i2c_cancel_frozen and not job._i2c_cancel_emitting)):
		return
	# The isolated job owns no delivered items. Future cancellation of
	# stocked sites must perform a guarded material recovery transaction.
	_reserved_belts.clear()
	queue_free()


func _build_placeholder() -> void:
	var shape := BoxShape3D.new()
	shape.size = Vector3(float(footprint.x), 0.6, float(footprint.y))
	var body := StaticBody3D.new()
	body.name = "ReservedFootprint"
	body.collision_layer = 6
	body.collision_mask = 0
	add_child(body)
	_collision = CollisionShape3D.new()
	_collision.name = "CollisionShape3D"
	_collision.shape = shape
	_collision.position.y = 0.3
	body.add_child(_collision)

	var mesh := MeshInstance3D.new()
	mesh.name = "ConstructionPlaceholder"
	var box := BoxMesh.new()
	box.size = shape.size
	mesh.mesh = box
	mesh.position.y = 0.3
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.26, 0.58, 0.82, 0.48)
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mesh.material_override = material
	_placeholder_material = material
	add_child(mesh)
	if compact_blueprint_visuals:
		_build_compact_progress_bar()

	# Standalone conveyor plans must show their eventual cargo direction.
	# The local -Z axis matches the completed belt's OutputEndpoint; a
	# horizontal arrow makes rotation legible before the transport exists.
	if (
		is_instance_valid(target_definition)
		and target_definition.building_id == &"conveyor_belt"
	):
		var direction := Label3D.new()
		direction.name = "PlannedDirectionArrow"
		direction.text = "↑"
		direction.font_size = 48
		direction.pixel_size = 0.005
		direction.modulate = Color(1.0, 0.85, 0.2)
		direction.position = Vector3(0.0, 0.63, 0.0)
		direction.rotation.x = -PI * 0.5
		add_child(direction)

	var label := Label3D.new()
	label.name = "ConstructionLabel"
	label.text = "CONSTRUCTING 0%"
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.position = Vector3(0.0, 1.0, 0.0)
	label.font_size = 28
	label.pixel_size = 0.008
	add_child(label)
	# Several neighboring belts otherwise overlay large "PLANNED 0%"
	# labels. Scale conveyor labels independently from building labels.
	if (
		is_instance_valid(target_definition)
		and target_definition.building_id == &"conveyor_belt"
	):
		label.font_size = 15
		label.pixel_size = 0.005
		label.position.y = 0.82
	if compact_blueprint_visuals:
		label.font_size = 18
		label.pixel_size = 0.004
		label.position.y = 0.98
	_progress_label = label



# =============================================================================
# PLANNED CONVEYOR PORTS — GEOMETRY ONLY
# =============================================================================
# These Marker3D nodes copy the future building's port transforms.
# They are not ItemPortComponents and never expose inventory or cargo.

func _build_planned_ports() -> void:
	if not is_instance_valid(target_definition):
		return
	var prototype := target_definition.building_scene.instantiate() as Node3D
	if prototype == null:
		return
	# Copy every direct building item port, including multi-input mergers
	# and multi-output splitters. Also copy both conveyor endpoints.
	# Marker geometry cannot expose inventory or activate transport.
	for child: Node in prototype.get_children():
		if not child is Marker3D:
			continue
		if not child is ItemPortComponent and child.name not in [
			&"InputEndpoint", &"OutputEndpoint"
		]:
			continue
		var marker := Marker3D.new()
		marker.name = "Planned" + str(child.name)
		marker.transform = (child as Marker3D).transform
		add_child(marker)
	prototype.free()


# =============================================================================
# VISUAL CONVEYOR TURN INTENT — NON-OPERATIONAL BLUEPRINTS
# =============================================================================
# This is presentation only. The physical conveyor is still instantiated as
# a straight scene and converted after BOTH endpoints complete by E2c1.
# Keeping the existing ConstructionSite and cargo lifecycle unchanged allows
# the player to see a proposed corner without transporting items early.

func set_planned_conveyor_turn(turn: int) -> bool:
	if not is_instance_valid(target_definition):
		return false
	if target_definition.building_id != &"conveyor_belt":
		return false
	if job == null or not accepts_planned_connections():
		return false
	if turn not in [
		ConveyorTurnIntent.Turn.RIGHT,
		ConveyorTurnIntent.Turn.LEFT
	]:
		return false
	if has_meta("planned_conveyor_turn"):
		return false

	var mesh := get_node_or_null("ConstructionPlaceholder") as MeshInstance3D
	var output := get_node_or_null("PlannedOutputEndpoint") as Marker3D
	var arrow := get_node_or_null("PlannedDirectionArrow") as Label3D
	if mesh == null or output == null or arrow == null:
		return false

	var corner_mesh := ConveyorCornerVisualMesh.build(turn)
	var corner_scene := ConveyorPieceSelector.get_scene_for_turn(turn)
	if corner_mesh == null or corner_scene == null:
		return false
	var prototype := corner_scene.instantiate() as ConveyorSegment
	if prototype == null:
		return false
	var corner_output := prototype.get_node_or_null("OutputEndpoint") as Marker3D
	if corner_output == null:
		prototype.free()
		return false

	# Retain the previous local transform for lossless cancellation.
	set_meta("planned_conveyor_straight_output", output.transform)
	set_meta("planned_conveyor_turn", turn)
	output.transform = corner_output.transform
	mesh.mesh = corner_mesh
	mesh.position.y = 0.3
	arrow.text = "↱" if turn == ConveyorTurnIntent.Turn.RIGHT else "↰"
	prototype.free()
	return true


func clear_planned_conveyor_turn() -> bool:
	if not has_meta("planned_conveyor_turn"):
		return false
	if not is_instance_valid(target_definition):
		return false
	if target_definition.building_id != &"conveyor_belt":
		return false
	if job == null or not accepts_planned_connections():
		return false

	var mesh := get_node_or_null("ConstructionPlaceholder") as MeshInstance3D
	var output := get_node_or_null("PlannedOutputEndpoint") as Marker3D
	var arrow := get_node_or_null("PlannedDirectionArrow") as Label3D
	if mesh == null or output == null or arrow == null:
		return false

	var straight_box := BoxMesh.new()
	straight_box.size = Vector3(float(footprint.x), 0.6, float(footprint.y))
	mesh.mesh = straight_box
	mesh.position.y = 0.3
	output.transform = get_meta("planned_conveyor_straight_output")
	arrow.text = "↑"
	remove_meta("planned_conveyor_turn")
	remove_meta("planned_conveyor_straight_output")
	return true


func get_planned_port_names(input_side: bool) -> Array[StringName]:
	var result: Array[StringName] = []
	for child: Node in get_children():
		if not child is Marker3D:
			continue
		var port_name := StringName(str(child.name).trim_prefix("Planned"))
		if not str(child.name).begins_with("Planned"):
			continue
		if input_side and str(port_name).begins_with("InputPort"):
			result.append(port_name)
		elif not input_side and str(port_name).begins_with("OutputPort"):
			result.append(port_name)
	return result


func get_planned_port_named(port_name: StringName) -> Marker3D:
	if not str(port_name).begins_with("InputPort") and not str(port_name).begins_with("OutputPort"):
		return null
	return get_node_or_null("Planned" + str(port_name)) as Marker3D


func get_planned_port(input_side: bool) -> Marker3D:
	return get_node_or_null(
		"PlannedInputPort" if input_side else "PlannedOutputPort"
	) as Marker3D


func accepts_planned_connections() -> bool:
	if job != null:
		return job.state in [
			ConstructionJob.State.PLANNED,
			ConstructionJob.State.QUEUED,
			ConstructionJob.State.CONSTRUCTING,
			ConstructionJob.State.PAUSED
		]
	return lifecycle.state == ConstructionLifecycle.State.CONSTRUCTING


func get_planned_belt_transform(
	belt: ConveyorSegment, input_side: bool
) -> Dictionary:
	return get_planned_belt_transform_named(
		belt, &"InputPort" if input_side else &"OutputPort"
	)


func get_planned_belt_transform_named(
	belt: ConveyorSegment, port_name: StringName
) -> Dictionary:
	if not is_instance_valid(belt) or not belt.is_inside_tree():
		return {}
	if not accepts_planned_connections():
		return {}
	var input_side := str(port_name).begins_with("InputPort")
	var marker := get_planned_port_named(port_name)
	var endpoint := belt.get_node_or_null(
		"OutputEndpoint" if input_side else "InputEndpoint"
	) as Marker3D
	if marker == null or endpoint == null:
		return {}
	var desired_basis := (
		marker.global_transform.basis.orthonormalized()
		* Basis(Vector3.UP, PI)
	)
	var root_basis := (
		desired_basis * endpoint.transform.basis.inverse()
	).orthonormalized()
	return {
		"transform": Transform3D(
			root_basis,
			marker.global_position - root_basis * endpoint.position
		)
	}


func reserve_conveyor(
	belt: ConveyorSegment, input_side: bool
) -> bool:
	if not accepts_planned_connections():
		return false
	if not is_instance_valid(belt) or not belt.is_inside_tree():
		return false
	if belt.is_queued_for_deletion():
		return false
	var port_name := "InputPort" if input_side else "OutputPort"
	if _reserved_belts.has(port_name):
		return false
	if input_side:
		if is_instance_valid(belt.next_segment):
			return false
		if is_instance_valid(belt.output_building_port):
			return false
	else:
		if is_instance_valid(belt.previous_segment):
			return false
		if is_instance_valid(belt.input_building_port):
			return false
	var planned := get_planned_port(input_side)
	var endpoint := belt.get_node_or_null(
		"OutputEndpoint" if input_side else "InputEndpoint"
	) as Marker3D
	if planned == null or endpoint == null:
		return false
	var outgoing: Marker3D = endpoint if input_side else planned
	var incoming: Marker3D = planned if input_side else endpoint
	if not LogisticsConnectionGeometry.are_endpoints_aligned(
		outgoing, incoming, ConveyorSegment.CONNECTION_GAP
	):
		return false
	_reserved_belts[port_name] = belt
	return true


func get_reserved_conveyor(input_side: bool) -> ConveyorSegment:
	return _reserved_belts.get(
		"InputPort" if input_side else "OutputPort"
	) as ConveyorSegment


func _connect_reserved_belts(building: Node3D) -> void:
	for port_name: String in ["InputPort", "OutputPort"]:
		var belt := _reserved_belts.get(port_name) as ConveyorSegment
		if not is_instance_valid(belt) or belt.is_queued_for_deletion():
			continue
		var port := building.get_node_or_null(port_name) as ItemPortComponent
		if port == null:
			continue
		# Belt and building endpoint alignment must still be valid now.
		# Failed or moved reservations leave the belt disconnected.
		belt.try_connect_building_port(port)
	_reserved_belts.clear()


func get_progress() -> float:
	if job != null:
		return job.get_progress()
	return lifecycle.get_progress()


func is_completed() -> bool:
	return is_instance_valid(_completed_building)


func _finish_construction() -> void:
	# Guarded B/C jobs never activate through an unqualified signal. C uses
	# its separate site-owned candidate and one-shot authority permission.
	if job != null and job.i2b2_b_guarded():
		return
	if is_queued_for_deletion() or is_completed():
		return
	if job != null and not job.is_complete():
		return
	if not is_instance_valid(target_definition):
		return
	var instance := target_definition.building_scene.instantiate()
	if not instance is Node3D:
		if is_instance_valid(instance):
			instance.free()
		push_error("Construction failed: target scene root is not Node3D.")
		return
	var building := instance as Node3D
	var parent_node := get_parent()
	if parent_node == null:
		building.free()
		return
	var final_transform := global_transform
	# Remove the footprint before activating the completed building.
	_collision.disabled = true
	parent_node.add_child(building)
	building.global_transform = final_transform
	var runtime := building.get_node_or_null("BuildingRuntime") as BuildingRuntime
	if runtime != null:
		runtime.initialize(target_definition)
	_connect_reserved_belts(building)
	_completed_building = building
	building_completed.emit(building)
	queue_free()


var _i2b2_c_candidate: Node3D
var _i2b2_c_emitting_building: bool = false
var _i2b2_c_finalized: bool = false

func i2b2_c_prepare_candidate(owner: Node, generation: RefCounted) -> bool:
	if not is_inside_tree() or is_queued_for_deletion() or job == null or not job.i2b2_c_guarded() or not job.i2b_guard_matches(owner, generation) or job.state != ConstructionJob.State.CONSTRUCTING or is_instance_valid(_i2b2_c_candidate) or is_completed() or not _reserved_belts.is_empty():
		return false
	if not bool(owner.call("i2b2_c_take_site_permit", self, generation, &"prepare")):
		return false
	if not is_instance_valid(target_definition) or not is_instance_valid(target_definition.building_scene):
		return false
	var completion_scene := target_definition.building_scene
	if owner.has_method("p3_fixture") and owner.call("p3_fixture"):
		completion_scene = owner.call("u1a_active_spec").scene
	var instance := completion_scene.instantiate()
	if not instance is Node3D:
		if is_instance_valid(instance):
			instance.free()
		return false
	var candidate := instance as Node3D
	var belt := candidate is ConveyorSegment and target_definition == preload("res://data/buildings/conveyor_belt.tres") and bool(owner.call("u1b_context"))
	var valid_body := candidate.get_node_or_null("ConveyorBody/ConveyorBody") is CollisionShape3D if belt else candidate.get_node_or_null("BuildingRuntime") is BuildingRuntime and candidate.get_node_or_null("BuildingBody/CollisionShape3D") is CollisionShape3D
	if candidate.scene_file_path != completion_scene.resource_path or not candidate.is_in_group("player_built") or not valid_body:
		candidate.free()
		return false
	if completion_scene != target_definition.building_scene:
		var box := candidate.get_node("BuildingBody/CollisionShape3D").shape as BoxShape3D
		box.size = Vector3(footprint.x, 1, footprint.y)
	_i2b2_c_candidate = candidate
	return true

func i2b2_c_discard_candidate() -> void:
	# Only removal of a detached candidate; never erase actual activation.
	if is_instance_valid(_i2b2_c_candidate) and _i2b2_c_candidate.get_parent() == null:
		_i2b2_c_candidate.free()
		_i2b2_c_candidate = null

func i2b2_c_activate_original(owner: Node, generation: RefCounted) -> bool:
	if not is_inside_tree() or is_queued_for_deletion() or job == null or not job.i2b2_c_guarded() or not job.i2b_guard_matches(owner, generation) or not job.is_complete() or is_completed() or _i2b2_c_finalized or not is_instance_valid(_i2b2_c_candidate) or _i2b2_c_candidate.get_parent() != null or not is_instance_valid(_collision) or _collision.disabled or not _reserved_belts.is_empty():
		return false
	if not bool(owner.call("i2b2_c_take_site_permit", self, generation, &"activate")):
		return false
	var building := _i2b2_c_candidate
	var parent_node := get_parent() as Node3D
	var final_transform := global_transform
	var expected_path := target_definition.building_scene.resource_path
	if owner.has_method("p3_fixture") and owner.call("p3_fixture"):
		expected_path = owner.call("u1a_active_spec").scene_path
	if parent_node == null or building.scene_file_path != expected_path:
		return false
	# Actual authored building, with its final transform before entering tree.
	# From this point on a partial insertion must be preserved as evidence.
	building.transform = parent_node.global_transform.affine_inverse() * final_transform
	_collision.disabled = true
	if building is ConveyorSegment:
		building = owner.call("u1b_insert_belt", self, generation, building) as ConveyorSegment
	else:
		parent_node.add_child(building)
	if not is_instance_valid(building):
		_i2b2_c_candidate = null
		return false
	if building.get_parent() == null:
		i2b2_c_discard_candidate()
		return false
	_completed_building = building
	_i2b2_c_candidate = null
	if not is_instance_valid(owner) or not bool(owner.call("i2b2_c_activation_live", self, generation)) or building.is_queued_for_deletion() or building.get_parent() != parent_node or not building.global_transform.is_equal_approx(final_transform):
		return false
	var runtime := building.get_node_or_null("BuildingRuntime") as BuildingRuntime
	if not building is ConveyorSegment and not is_instance_valid(runtime):
		return false
	if is_instance_valid(runtime):
		runtime.initialize(target_definition)
	_connect_reserved_belts(building)
	_i2b2_c_emitting_building = true
	building_completed.emit(building)
	_i2b2_c_emitting_building = false
	return is_instance_valid(building) and not building.is_queued_for_deletion() and is_instance_valid(owner) and bool(owner.call("i2b2_c_activation_live", self, generation))

func i2b2_c_finalize_site(owner: Node, generation: RefCounted) -> bool:
	if _i2b2_c_finalized or is_queued_for_deletion() or not is_inside_tree() or job == null or not job.i2b2_c_guarded() or not job.i2b_guard_matches(owner, generation) or not job.is_complete() or not is_completed() or not _collision.disabled:
		return false
	if not bool(owner.call("i2b2_c_take_site_permit", self, generation, &"finalize")):
		return false
	_i2b2_c_finalized = true
	queue_free()
	return true
