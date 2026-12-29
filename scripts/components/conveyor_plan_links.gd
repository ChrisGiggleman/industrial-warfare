extends RefCounted

# P5C unit belts. A cell survives promotion, but each change of owner gets
# a new token so late site/marker exits cannot erase its replacement.
var cells := {}
const DIRS := [Vector2i.UP, Vector2i.RIGHT, Vector2i.DOWN, Vector2i.LEFT]
const ARROWS := ["↑", "→", "↓", "←"]

func _cell(pose: Transform3D) -> Vector2i:
	return Vector2i(roundi(pose.origin.x), roundi(pose.origin.z))

func _entry(pose: Transform3D) -> Dictionary:
	var forward := -pose.basis.z
	return {"dir": Vector2i(roundi(forward.x), roundi(forward.z)), "belt": null, "plan": {}, "token": RefCounted.new()}

func track(pose: Transform3D, owner: Node, plan: Dictionary = {}) -> void:
	var pos := _cell(pose)
	var entry := _entry(pose)
	if entry.dir not in DIRS:
		return
	entry.plan = plan
	entry.belt = owner as ConveyorSegment
	cells[pos] = entry
	owner.tree_exiting.connect(_remove.bind(pos, entry.token), CONNECT_ONE_SHOT)
	_refresh(pos, owner is ConveyorSegment)

func _remove(pos: Vector2i, token: RefCounted) -> void:
	if cells.has(pos) and cells[pos].token == token:
		cells.erase(pos)
		_refresh(pos, false)

func _open(pos: Vector2i, input: bool) -> bool:
	if not cells.has(pos):
		return false
	var belt: ConveyorSegment = cells[pos].belt
	if belt == null:
		return true
	if belt.is_queued_for_deletion() or not belt.is_inside_tree() or _cell(belt.global_transform) != pos:
		return false
	if input:
		return not is_instance_valid(belt.previous_segment) and not is_instance_valid(belt.input_building_port)
	return not belt.has_meta("conveyor_turn") and not is_instance_valid(belt.next_segment) and not is_instance_valid(belt.output_building_port)

# Rotation specifies the incoming heading. Only bend an open output into
# a receiver facing directly away. Never infer a change of receiver input.
func _choice(pos: Vector2i) -> Dictionary:
	if not _open(pos, false):
		return {}
	var forward: Vector2i = cells[pos].dir
	var choices := []
	for d: Vector2i in DIRS:
		if d != -forward and _open(pos + d, true) and cells[pos + d].dir == d:
			if d == forward:
				return {"straight": true}
			choices.append(d)
	if choices.is_empty():
		return {}
	var dest: Vector2i = pos + choices[0]
	for side: Vector2i in [forward, -forward]:
		if _open(dest - side, false) and cells[dest - side].dir == side:
			return {"ambiguous": true}
	return {"dest": dest} if choices.size() == 1 else {"ambiguous": true}

func _label(pos: Vector2i) -> String:
	var d: Vector2i = cells[pos].dir
	var arrow: String = ARROWS[DIRS.find(d)]
	var out := _choice(pos)
	var incoming := _choice(pos - d)
	if out.has("ambiguous") or incoming.has("ambiguous"):
		return arrow + " ? Keep straight"
	if out.has("dest"):
		return arrow + ARROWS[DIRS.find(out.dest - pos)] + " Turn"
	if incoming.get("dest") == pos:
		return arrow + " From turn"
	if incoming.has("straight") or out.has("straight"):
		return arrow + " Straight"
	return arrow

func hint(pose: Transform3D) -> String:
	var pos := _cell(pose)
	if cells.has(pos):
		return ""
	var entry := _entry(pose)
	if entry.dir not in DIRS:
		return ""
	cells[pos] = entry
	var result := _label(pos)
	cells.erase(pos)
	return result

func _refresh(pos: Vector2i, paid: bool) -> void:
	# Only insertion can create a transport link. Removal updates feedback.
	if paid:
		var upstream: Vector2i = pos - cells[pos].dir
		for src: Vector2i in [upstream, pos]:
			var intent := _choice(src)
			if not intent.has("dest"):
				continue
			var a: ConveyorSegment = cells[src].belt
			var b: ConveyorSegment = cells[intent.dest].belt
			if a != null and b != null:
				var pair := ConveyorExistingEndpointFinder.inspect_pair(a, b)
				if pair.get("mode") == "convert_source":
					ConveyorExistingConnection.try_connect_candidate(pair)
	# A competing source can be two cells away from the pivot, and its
	# receiving label one further. Bound the work independently of world size.
	for x in range(-3, 4):
		for z in range(-3, 4):
			if absi(x) + absi(z) > 3:
				continue
			var p := pos + Vector2i(x, z)
			if cells.has(p) and not cells[p].plan.is_empty():
				var plan: Dictionary = cells[p].plan
				var flow := _label(p)
				if plan.get("flow") == flow:
					continue
				plan.flow = flow
				plan.turn_caption = "\nTurn" if flow.ends_with(" Turn") else ""
				var ambiguous := "?" in flow
				plan.arrow.text = flow.get_slice(" ", 0) + ("?" if ambiguous else "")
				plan.arrow.modulate = Color("#ffd169") if ambiguous else Color.WHITE
