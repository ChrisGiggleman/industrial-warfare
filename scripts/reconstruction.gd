extends Node
## Record intent, never a refundable bill. Connections are historical hints.
@onready var life := get_parent()
@onready var plans: Node = $"../../ConstructionPlans"
@onready var fort: Node = $"../../Perimeter"
@onready var authority: Node = $"../../OrdinaryConstructionAuthority"
var records := {}

func _ready() -> void:
	get_node("../..").child_entered_tree.connect(_entered)

func capture(source: Node3D, completion: Dictionary) -> Dictionary:
	var definition: BuildingDefinition = completion.get("definition_spec",{}).get("definition",authority.PRESS)
	var links := []
	var config := {}
	if source is ConveyorSegment:
		for neighbor in [source.previous_segment,source.next_segment,source.input_building_port,source.output_building_port]:
			links.append(neighbor.get_instance_id() if is_instance_valid(neighbor) else 0)
	if fort.gates.has(source):
		var gate: Dictionary = fort.gates[source]
		config = {"mode":gate.mode,"manual":gate.manual}
	if fort.pieces.has(source.position):
		for dir in fort.DIRS:
			if fort.pieces.has(source.position+dir):
				links.append(source.position+dir)
	if life.net.members.has(source):
		config.enabled = life.net.members[source].enabled
		for pair in life.net.links:
			if pair[0] == source or pair[1] == source:
				links.append(pair[1 if pair[0] == source else 0].position)
	config.make_read_only()
	links.make_read_only()
	return {"id":source.get_instance_id(),"pose":completion.transform,"definition":definition,"links":links,"config":config}

func remember(snapshot: Dictionary) -> void:
	if snapshot.is_empty() or records.has(snapshot.id):
		return
	var loss: Dictionary = authority._i2c_c_losses.get(snapshot.id,{})
	if loss.is_empty() or loss.cause != &"combat" or loss.transform != snapshot.pose:
		return
	snapshot.make_read_only()
	var marker := Label3D.new()
	life.world.add_child(marker)
	marker.position = snapshot.pose.origin+Vector3.UP*0.25
	marker.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	marker.font_size = 30
	marker.pixel_size = 0.005
	marker.modulate = Color("ffd182")
	marker.text = "%s · Backspace rebuild" % snapshot.definition.display_name
	records[snapshot.id] = {"spec":snapshot,"marker":marker,"replacement":0}

func authorize(id: int) -> bool:
	if not life.actor.available() or not records.has(id) or records[id].replacement:
		return false
	var spec: Dictionary = records[id].spec
	if life.actor.global_position.distance_to(spec.pose.origin) > 3.0 or not authority._i2c_c_losses.has(id):
		return false
	var route := {"kind":"auto"} if spec.definition == authority.BELT else {}
	if plans.place(spec.definition,spec.pose,route,true) != &"queued":
		return false
	plans.pending.back()["replaces"] = id
	return true

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or event.physical_keycode != KEY_BACKSPACE or not event.pressed or event.echo or not life.actor.available():
		return
	get_viewport().set_input_as_handled()
	var best := 3.01
	var key := 0
	for id in records:
		if not records[id].replacement:
			var distance: float = life.actor.global_position.distance_to(records[id].spec.pose.origin)
			if distance < best:
				key = id
				best = distance
	if authorize(key):
		life.actor._message("Rebuild queued · normal materials and work")
	else:
		life.actor._message("Move beside loss · clear cargo, footprint and check coverage")

func _entered(node: Node) -> void:
	if node.is_in_group("player_built") and not node.is_in_group("construction_preview") and not records.is_empty():
		_restore.call_deferred(node)

func _restore(node: Node3D) -> void:
	if not is_instance_valid(node) or node.is_queued_for_deletion():
		return
	var receipt: Dictionary = authority._i2c_c_committed_identity(node)
	if receipt.is_empty():
		return
	for id in records:
		var row: Dictionary = records[id]
		if row.replacement or not node.global_transform.is_equal_approx(row.spec.pose):
			continue
		row.replacement = node.get_instance_id()
		row.marker.queue_free()
		if receipt.job.get_meta(&"replaces",0) != id or node.scene_file_path != row.spec.definition.building_scene.resource_path:
			continue
		var config: Dictionary = row.spec.config
		if config.has("mode") and fort.gates.has(node):
			fort.gates[node].mode = config.mode
			fort.gates[node].manual = config.manual
		if config.has("enabled") and life.net.members.has(node):
			life.net.members[node].enabled = config.enabled
			life.net.refresh()
