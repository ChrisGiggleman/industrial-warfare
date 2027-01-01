extends Node3D

# OP05 C. Visuals only. No physics bodies, allocation requests or placement votes.
const ONLINE := Color("#3fe4ff")
const OFFLINE := Color("#ffc361")
const MISS := Color("#ff534c")
@onready var network: ConstructionPowerCoverageNetwork = $"../PowerNetwork"
@onready var adapter: MainOrdinaryConstructionInteractionC5BI2B = $"../WorldInteraction"
var rings := {}
var markers: Array[Label3D] = []
var pinned := false
var building := false
var mask := 0
var _solid: ImmediateMesh
var _dashed: ImmediateMesh
var _last: Array = []
var _revision := 0

func _ready() -> void:
	visible = false
	_solid = _ring(false)
	_dashed = _ring(true)
	for i in 4:
		var mark := _label(self)
		mark.font_size = 49
		mark.render_priority = 8
		mark.visible = false
		markers.append(mark)

func _label(parent: Node3D) -> Label3D:
	var tag := Label3D.new()
	tag.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	tag.no_depth_test = true
	tag.fixed_size = true
	tag.pixel_size = 0.00068
	tag.font_size = 30
	tag.outline_size = 9
	parent.add_child(tag)
	return tag

func _ring(inactive: bool) -> ImmediateMesh:
	var mesh := ImmediateMesh.new()
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.albedo_color = OFFLINE if inactive else ONLINE
	mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES, material)
	for i in 192:
		if inactive and i % 6 >= 3:
			continue
		var a := Vector3.RIGHT.rotated(Vector3.UP, TAU * i / 192.0)
		var b := Vector3.RIGHT.rotated(Vector3.UP, TAU * (i + 1) / 192.0)
		for point: Vector3 in [a, b, a * 0.989, b, b * 0.989, a * 0.989]:
			mesh.surface_add_vertex(point)
	mesh.surface_end()
	return mesh

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_O and not event.is_command_or_control_pressed() and not event.alt_pressed and not event.shift_pressed:
		_sync_mode()
		pinned = not visible
		visible = pinned
		get_viewport().set_input_as_handled()

func _sync_mode() -> void:
	if building != adapter.placement_mode_active:
		building = adapter.placement_mode_active
		visible = building or pinned

func _sync_sources() -> void:
	var live := network.get_energized_nodes()
	var keep := {}
	var grid := get_parent().get_node_or_null("Distribution")
	var sources: Array = []
	sources.append_array(network.coverage_sources())
	if grid != null:
		sources.append_array(grid.members.keys())
	for node: Node3D in sources:
		var id := node.get_instance_id()
		keep[id] = true
		if not rings.has(id):
			var line := MeshInstance3D.new()
			line.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			add_child(line)
			rings[id] = {"line": line, "tag": _label(self), "state": []}
		var ring: Dictionary = rings[id]
		var online := grid == null and live.has(node)
		var radius: float = grid.members[node].radius if grid != null and grid.members.has(node) else node.get("coverage_radius")
		if grid != null:
			online = grid.online(grid.members[node].grid if grid.members.has(node) else 0)
		var center := node.global_position
		var state := [center, radius, online]
		if ring.state == state:
			continue
		ring.state = state
		_revision += 1
		center.y = 0.035
		ring.line.mesh = _solid if online else _dashed
		ring.line.scale = Vector3(radius, 1, radius)
		ring.line.global_position = center
		ring.tag.global_position = center + Vector3.BACK * (radius * 0.55)
		ring.tag.visible = grid == null or not grid.members.has(node)
		ring.tag.text = "ELECTRIC  •  %s  [O]" % ("ENERGIZED" if online else "INACTIVE")
		ring.tag.modulate = ONLINE if online else OFFLINE
	for id in rings.keys():
		if not keep.has(id):
			rings[id].line.queue_free()
			rings[id].tag.queue_free()
			rings.erase(id)
			_revision += 1

func _clear_preview() -> void:
	if _last.is_empty():
		return
	_last.clear()
	mask = 0
	for mark in markers:
		mark.visible = false

func _process(_delta: float) -> void:
	_sync_mode()
	if not visible:
		_clear_preview()
		return
	_sync_sources()
	var ghost := adapter.placement_ghost
	if not building or adapter.demolition_mode_active or adapter._blueprint_area_selection_mode or not is_instance_valid(ghost) or not ghost.is_visible_in_tree() or adapter._conversion_only() or not adapter.preview_on_ground:
		_clear_preview()
		return
	var definition := adapter._get_selected_building_definition()
	if definition == null:
		_clear_preview()
		return
	var pose := ghost.global_transform
	var key := [definition, pose, _revision]
	if key == _last:
		return
	_last = key
	var size := definition.footprint_tiles
	if definition == MainOrdinaryConstructionAuthorityC5BI2B.LARGE:
		pose.basis = pose.basis.scaled(Vector3(1.8, 1, 1.8))
		size = Vector2i.ONE
	var detail := {}
	network.footprint_covered_corners(pose, size, detail)
	if detail.is_empty():
		_clear_preview()
		return
	mask = detail.mask
	for i in 4:
		var mark := markers[i]
		var covered := (mask & (1 << i)) != 0
		mark.global_position = detail.corners[i] + Vector3.UP * 0.07
		mark.text = "•" if covered else "×"
		mark.modulate = ONLINE if covered else MISS
		mark.visible = true
