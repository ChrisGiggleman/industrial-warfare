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

# Prefer a straight join, then a source bend with the original input.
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

# A rotated receiver can also be the pivot. Require a through route:
# an incoming run, one side feed, a straight continuation, and no rival
# for either end. A lone adjacent or opposing pair is not sufficient.
func _receiver(pos: Vector2i) -> Dictionary:
	if not _open(pos, true):
		return {}
	var d: Vector2i = cells[pos].dir
	var dest := pos + d
	if not cells.has(dest) or cells[dest].dir != d:
		return {}
	var pivot: ConveyorSegment = cells[pos].belt
	if pivot != null and (pivot.has_meta("conveyor_turn") or is_instance_valid(pivot.output_building_port)):
		return {}
	if cells.has(pos - d) and (cells[pos - d].dir == d or _choice(pos - d).get("dest") == pos):
		return {}
	var result := {}
	var normal := Vector2i(-d.y, d.x)
	for side: Vector2i in [normal, -normal]:
		var src := pos - side
		if not _open(src, false) or cells[src].dir != side:
			continue
		if not result.is_empty() or not _choice(src).is_empty():
			return {"ambiguous": true}
		result = {"src": src, "incoming": side}
	if result.is_empty():
		return {}
	var source: ConveyorSegment = cells[result.src].belt
	if source != null and (is_instance_valid(source.previous_segment) or is_instance_valid(source.input_building_port)):
		return result
	var feed: Vector2i = result.src - result.incoming
	var upstream := _choice(feed)
	if upstream.get("dest") == result.src or (upstream.has("straight") and cells[feed].dir == result.incoming):
		return result
	return {}

func _connect(src: Vector2i, dest: Vector2i, mode: String) -> void:
	var a: ConveyorSegment = cells[src].belt
	var b: ConveyorSegment = cells[dest].belt
	if a == null or b == null:
		return
	if mode == "convert_receiver":
		# Both supporting links must actually exist. In particular a pending
		# continuation must never make two previously paid lines operational.
		if not (is_instance_valid(a.previous_segment) or is_instance_valid(a.input_building_port)):
			return
		if b.next_segment == null or b.next_segment != cells[dest + cells[dest].dir].belt:
			return
	var pair := ConveyorExistingEndpointFinder.inspect_pair(a, b)
	if pair.get("mode") == mode and ConveyorExistingConnection.try_connect_candidate(pair):
		var pivot := b if mode == "convert_receiver" else a
		pivot.get_node("OutputEndpoint/DirectionArrow").show_corner(pivot.get_node("InputEndpoint"))

func _label(pos: Vector2i) -> String:
	var d: Vector2i = cells[pos].dir
	var arrow: String = ARROWS[DIRS.find(d)]
	var receiver := _receiver(pos)
	if receiver.has("ambiguous"):
		return arrow + " ? Keep straight"
	if receiver.has("src"):
		return ARROWS[DIRS.find(receiver.incoming)] + arrow + " Turn"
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

func _try_receiver(pos: Vector2i) -> void:
	var intent := _receiver(pos)
	if intent.has("src"):
		_connect(intent.src, pos, "convert_receiver")

func _refresh(pos: Vector2i, paid: bool) -> void:
	# Only insertion can create a transport link. Removal updates feedback.
	if paid:
		var upstream: Vector2i = pos - cells[pos].dir
		for src: Vector2i in [upstream, pos]:
			var intent := _choice(src)
			if not intent.has("dest"):
				continue
			_connect(src, intent.dest, "convert_source")
		# Insertion can finish either supporting link, including the feeder
		# two cells before a receiver. Resolve only on these four axes.
		_try_receiver(pos)
		for d: Vector2i in DIRS:
			_try_receiver(pos + d)
			_try_receiver(pos + d * 2)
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
