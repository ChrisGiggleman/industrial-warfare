extends Node3D
## OP-D opt-in development sensor. Never drives movement, combat or time.
@export var territory := Rect2(4, 3, 3, 3)
@export var observer_xz := Vector2(-6, -6)
@export var radius := 3.0
@export var confirmation := 1.0
const COMMANDER := preload("res://scripts/p2a_commander.gd")
const INSET := 0.0001
const OP := preload("res://scripts/opening_progression.gd")
@onready var world := get_parent()
@onready var op: OP = $"../OrganizedResponse".progression
@onready var observer := get_node_or_null("../PrototypeZombieTarget") as Node3D
var commander: CharacterBody3D
var _last: Vector3
var _pending := false
var _tracking := false
var _since := -1.0
var contact := 0.0
var sight := "Searching"
var rays := 0
var entries := 0
var _label := Label.new()
var _ring: MeshInstance3D
var _confirmed := false
var _refresh := 0.0

func _ready() -> void:
	process_physics_priority = 40
	process_mode = PROCESS_MODE_PAUSABLE
	_label.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_label.offset_left = -355
	_label.offset_right = 355
	_label.offset_top = -218
	_label.offset_bottom = -148
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_label.add_theme_constant_override("outline_size", 6)
	_label.add_theme_color_override("font_outline_color", Color("101821"))
	_label.add_theme_font_size_override("font_size", 16)
	var display := CanvasLayer.new()
	display.layer = 8
	add_child(display)
	display.add_child(_label)
	var start := $"../Commander" as CharacterBody3D
	if not territory.is_finite() or not observer_xz.is_finite() or not is_finite(radius) or not is_finite(confirmation) \
			or radius <= 0 or confirmation <= 0 or minf(territory.size.x, territory.size.y) <= INSET * 2 \
			or inside(_xz(start.global_position)) or _xz(start.global_position).distance_to(observer_xz) <= radius:
		_label.text = "Exploration unavailable • unsafe deployment or configuration"
		set_physics_process(false)
		return
	if observer != null and observer.scene_file_path == "res://scenes/enemies/prototype_zombie_target.tscn":
		observer.tree_exiting.connect(_interrupt)
		observer.global_position = Vector3(observer_xz.x, observer.global_position.y, observer_xz.y)
	else:
		observer = null
	_bind(start)
	var a := territory.position
	var b := territory.end
	_outline([a, Vector2(b.x,a.y), b, Vector2(a.x,b.y)], Color("ff6958"))
	var circle: Array[Vector2] = []
	for i in 96:
		circle.append(observer_xz + Vector2.RIGHT.rotated(i * TAU / 96) * radius)
	_ring = _outline(circle, Color("ffc351"))

func _outline(points: Array[Vector2], color: Color) -> MeshInstance3D:
	var mesh := ImmediateMesh.new()
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.albedo_color = color
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES, mat)
	for i in points.size():
		var a := points[i]
		var b := points[(i + 1) % points.size()]
		var n := (b-a).normalized().orthogonal() * 0.033
		for p: Vector2 in [a-n,b-n,a+n,b-n,b+n,a+n]:
			mesh.surface_add_vertex(Vector3(p.x,0.045,p.y))
	mesh.surface_end()
	var line := MeshInstance3D.new()
	line.mesh = mesh
	line.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(line)
	return line

static func _xz(point: Vector3) -> Vector2:
	return Vector2(point.x, point.z)

func inside(point: Vector2) -> bool:
	var d := (point - territory.get_center()).abs()
	return d.x < territory.size.x * 0.5 - INSET and d.y < territory.size.y * 0.5 - INSET

# Intersect the traveled segment with both open slabs. A single point of
# contact has zero extent, including tangency at a corner.
func enters(a: Vector2, b: Vector2) -> bool:
	if inside(a) or not a.is_finite() or not b.is_finite():
		return false
	var lo := 0.0
	var hi := 1.0
	for axis in 2:
		var v := b[axis] - a[axis]
		var left := territory.position[axis] + INSET
		var right := territory.end[axis] - INSET
		if v == 0:
			if a[axis] <= left or a[axis] >= right:
				return false
			continue
		var near := (left - a[axis]) / v
		var far := (right - a[axis]) / v
		lo = maxf(lo, minf(near,far))
		hi = minf(hi, maxf(near,far))
	return lo < hi

func _live(n: Node) -> bool:
	return is_instance_valid(n) and n.is_inside_tree() and not n.is_queued_for_deletion() and n.can_process()

func _alive() -> bool:
	if not is_instance_valid(commander) or not _live(commander) or commander.get_parent() != world:
		return false
	if not commander is COMMANDER:
		return false
	var hp := commander.get_node_or_null("HealthComponent") as CombatHealthComponent
	return hp == null or (_live(hp) and hp.is_alive())

func _bind(body: CharacterBody3D) -> void:
	if is_instance_valid(commander) and commander.tree_exiting.is_connected(_depart):
		commander.tree_exiting.disconnect(_depart)
		commander.disconnect("walked", _walked)
	commander = body
	if commander != null and commander is COMMANDER:
		commander.tree_exiting.connect(_depart)
		commander.connect("walked", _walked)
	rebase()

func _depart() -> void:
	_pending = false
	_tracking = false
	_interrupt()

# Lifecycle hook for relocation, respawn or replacement. No swept teleport.
func rebase() -> void:
	_pending = false
	_tracking = _alive()
	if _tracking:
		_last = commander.global_position
	_interrupt()

func _walked(start: Vector3, finish: Vector3) -> void:
	if not _tracking or not _alive() or finish != commander.global_position:
		return
	if start != _last:
		rebase()
	_last = finish
	if enters(_xz(start), _xz(finish)):
		_pending = true

func _observer_alive() -> bool:
	if not is_instance_valid(observer) or not _live(observer) or observer.get_parent() != world or not observer.is_in_group("hostile_targets"):
		return false
	var hp := observer.get_node_or_null("HealthComponent") as CombatHealthComponent
	return _live(hp) and hp.is_alive()

func _clear() -> bool:
	var query := PhysicsRayQueryParameters3D.create(observer.global_position + Vector3.UP * 0.8,
		commander.global_position + Vector3.UP * 0.6, 7)
	query.hit_from_inside = true
	var skip: Array[RID] = []
	for i in 16:
		query.exclude = skip
		rays += 1
		var hit := get_world_3d().direct_space_state.intersect_ray(query)
		if hit.is_empty():
			return true
		var root: Node = hit.collider
		while root != null and root.get_parent() != world:
			root = root.get_parent()
		if root == null:
			return false
		if root == commander or root == observer or root is ConstructionSite or root is ConveyorSegment \
				or root is PrototypeConstructionWorkerDrone or root.is_in_group("construction_preview") \
				or root.is_in_group("hostile_targets") or root == world.get_node("ConstructionPlans"):
			skip.append(hit.rid)
		else:
			return false
	return false

func _interrupt() -> void:
	_since = -1.0
	contact = 0.0

func _physics_process(delta: float) -> void:
	var current := world.get_node_or_null("Commander") as CharacterBody3D
	if current != commander:
		_bind(current)
	if not _alive():
		rebase()
		_label.text = "Exploration • Commander unavailable"
		return
	if not _tracking or commander.global_position != _last:
		rebase()
	var here := _xz(_last)
	var within := inside(here)
	if _pending:
		_pending = false
		entries += 1
		op.exploration(self, "territory", 1)
	var available := _observer_alive()
	_ring.visible = available
	var distance := here.distance_to(_xz(observer.global_position)) if available else INF
	if not available:
		sight = "Observer unavailable"
	elif within:
		sight = "Inside territory"
	elif distance > radius:
		sight = "Out of range"
	elif not _clear():
		sight = "Obstructed"
	else:
		var now: float = op.snapshot().time
		if _since < 0:
			_since = now
		contact = minf(confirmation, now - _since)
		sight = "Visible"
		if contact + 1e-9 >= confirmation:
			sight = "Confirmed"
			if not _confirmed:
				_confirmed = op.exploration(self, "detection", 1)
	if sight != "Visible" and sight != "Confirmed":
		_interrupt()
	if not _label.visible:
		return
	_refresh -= delta
	if _refresh <= 0:
		_refresh = 0.1
		_label.text = "Red zone 1 • %s   |   Commander X %.2f   Z %.2f\nAmber observer 1 • %s   |   %.2f / %.2f s" % [
			"inside" if within else "outside", here.x, here.y, sight, contact, confirmation]
