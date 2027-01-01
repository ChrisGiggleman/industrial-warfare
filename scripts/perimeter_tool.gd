extends Node
## A stroke proposes grid cells only. All funding remains in ConstructionPlans.
@onready var f := get_parent()
@onready var adapter: Node = f.adapter
@onready var plans: Node = f.plans
var cells: Array[Vector3] = []
var pending: Array[Vector3] = []
var drag := false
var kind: BuildingDefinition
var preview := Node3D.new()
var prompt := Label.new()
var note := ""
var _last := []
var _remaining := 0.0

func _ready() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 10
	add_child(layer)
	layer.add_child(prompt)
	prompt.position = Vector2(22,568)
	prompt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	prompt.add_theme_constant_override("outline_size",7)
	prompt.add_theme_font_size_override("font_size",18)
	prompt.add_theme_color_override("font_color",Color("ffe8a6"))
	f.add_child(preview)

func chosen() -> BuildingDefinition:
	if adapter.placement_mode_active and not adapter.demolition_mode_active and adapter.blueprint_mode_active:
		var d: BuildingDefinition = adapter._get_selected_building_definition()
		if d in [f.WALL,f.GATE]:
			return d
	return null

func _cursor(screen: Vector2) -> Vector3:
	var camera := adapter.camera as Camera3D
	var hit = Plane(Vector3.UP,0).intersects_ray(camera.project_ray_origin(screen),camera.project_ray_normal(screen))
	if hit == null:
		return Vector3.INF
	return Vector3(clampi(roundi(hit.x),-12,12),0,clampi(roundi(hit.z),-12,12))

func _reset() -> void:
	drag = false
	pending.clear()
	cells.clear()
	_last = []
	for n in preview.get_children():
		n.queue_free()
	note = ""

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		var key: int = event.physical_keycode if event.physical_keycode else event.keycode
		if adapter.placement_mode_active and not adapter.demolition_mode_active and key in [KEY_BRACKETLEFT,KEY_BRACKETRIGHT]:
			_reset()
			if not adapter.blueprint_mode_active:
				adapter._toggle_blueprint_mode()
			adapter._select_building(10 if key == KEY_BRACKETLEFT else 11)
		elif key == KEY_ENTER and not pending.is_empty() and chosen() == kind:
			commit(true)
		elif key == KEY_ESCAPE and (drag or not pending.is_empty()):
			_reset()
		elif key in [KEY_J,KEY_K] and not adapter.placement_mode_active:
			var gate: Node3D = f.nearest()
			if gate == null:
				return
			var state: Dictionary = f.gates[gate]
			if key == KEY_J:
				f.command(gate,(state.mode+1)%4,f.is_open(gate))
			else:
				f.command(gate,3,not state.manual if state.mode == 3 else not f.is_open(gate))
		else:
			return
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and chosen() != null:
		if event.pressed:
			_reset()
			kind = chosen()
			drag = true
			extend_stroke(_cursor(event.position))
		elif drag:
			extend_stroke(_cursor(event.position))
			drag = false
			commit(false)
	elif event is InputEventMouseMotion and drag:
		extend_stroke(_cursor(event.position))
		return
	else:
		return
	get_viewport().set_input_as_handled()

func extend_stroke(point: Vector3) -> void:
	if not point.is_finite():
		return
	if kind == f.GATE or cells.is_empty():
		cells.assign([point])
		return
	var cursor: Vector3 = cells.back()
	for axis in [0,2]:
		while cursor[axis] != point[axis]:
			cursor[axis] += signf(point[axis]-cursor[axis])
			if cursor in cells:
				cells.resize(cells.find(cursor)+1)
			else:
				cells.append(cursor)

func valid(pos: Vector3) -> bool:
	return not f.occupied(pos) and plans.preview(kind,Transform3D(Basis.IDENTITY,pos))

func commit(confirmed: bool) -> void:
	if cells.is_empty() or kind != chosen():
		_reset()
		return
	var ok: Array[Vector3] = []
	for point in cells:
		if valid(point):
			ok.append(point)
	if confirmed and pending != ok:
		pending = ok
		return
	if ok.size() != cells.size() and not confirmed and not ok.is_empty():
		pending = ok
		return
	var count := 0
	for point in ok:
		if plans.place(kind,Transform3D(Basis.IDENTITY,point),{},false) == &"planned":
			count += 1
	_reset()
	note = "%d planned · E fund one / Ctrl+E all · X cancel" % count if count else "Blocked · check tiles and power reach"
	_remaining = 3.0

func _draw_run(points: Array, d: BuildingDefinition) -> void:
	for child in preview.get_children():
		child.queue_free()
	var count := 0
	for p: Vector3 in points:
		var good := valid(p)
		count += int(good)
		var color := Color("4fe2aa") if good else Color("fc614b")
		f.box(preview,p+Vector3.UP*0.31,Vector3(0.8,0.08,0.8),color)
		if good:
			for dir: Vector3 in f.DIRS:
				if f.connections.has(p+dir) or (p+dir in points and valid(p+dir)):
					f.box(preview,p+dir*0.46+Vector3.UP*0.31,Vector3(0.18,0.09,0.18),color)
	if drag or not pending.is_empty():
		var cost := d.construction_materials[0].amount
		note = "%d tiles · %d ingots / %d valid · %d ingots" % [points.size(),points.size()*cost,count,count*cost]
		if not pending.is_empty():
			note += "\nEnter place valid only · Esc discard"

func _physics_process(delta: float) -> void:
	_remaining -= delta
	var d := chosen()
	if d != kind:
		_reset()
		kind = d
	var text := ""
	if adapter.placement_mode_active:
		text = "[ Wall    ] Gate    ·    Blueprints"
		if f.world.has_node("Distribution"):
			text += "    , Pole    . Solar"
		if d != null:
			var points: Array = cells.duplicate() if not cells.is_empty() else [_cursor(get_viewport().get_mouse_position())]
			var key := [points,drag,pending.size(),f.revision,plans.serial,plans.pending.size()]
			if key != _last and points[0].is_finite():
				_last = key
				_draw_run(points,d)
			text += "\nDrag wall · release to plan · turn while dragging" if d == f.WALL else "\nPlace one personnel gate"
			if drag or not pending.is_empty() or _remaining > 0:
				text += "\n"+note
		if f.gaps:
			text += "\nOrange corner gap · add a cardinal link"
	else:
		var gate: Node3D = f.nearest()
		if gate != null:
			text = "J cycle Auto / Open / Locked / Manual\nK manual toggle · stand close without power"
		if f.notice_left > 0:
			text += "\n"+f.notice
	if prompt.text != text:
		prompt.text = text
