extends Node3D
## Only the fortified launcher installs this world-local controller.
const WALL := preload("res://data/buildings/perimeter_wall.tres")
const GATE := preload("res://data/buildings/personnel_gate.tres")
const MODES := ["Auto","Open","Locked","Manual"]
const DIRS := [Vector3.LEFT,Vector3.RIGHT,Vector3.FORWARD,Vector3.BACK]
@export var seconds := 0.75
@export var hand_seconds := 3.0
@export var detection := 1.65
@export var demand := 1
@onready var world := get_parent()
@onready var actor: CharacterBody3D = $"../Commander"
@onready var plans: Node = $"../ConstructionPlans"
@onready var adapter: Node = $"../WorldInteraction"
@onready var authority: Node = $"../OrdinaryConstructionAuthority"
var pieces := {}
var gates := {}
var debris := {}
var revision := 0
var router := preload("res://scripts/perimeter_route.gd").new()
var tool := preload("res://scripts/perimeter_tool.gd").new()
var _last := []
var connections := {}
var gaps := 0
var notice := ""
var notice_left := 0.0
var _links := Node3D.new()

func _ready() -> void:
	add_child(_links)
	add_child(tool)
	world.child_entered_tree.connect(_incoming)
	world.child_exiting_tree.connect(_leaving)
	process_physics_priority = 35

func _incoming(n: Node) -> void:
	if n is ConstructionSite:
		_site.call_deferred(n)
	elif n.is_in_group("player_built") and not n.is_in_group("construction_preview"):
		_register.call_deferred(n)

func _site(n: Node) -> void:
	if is_instance_valid(n) and n.target_definition in [WALL,GATE]:
		actor.add_collision_exception_with(n.get_node("ReservedFootprint"))

func _register(n: Node3D) -> void:
	if not is_instance_valid(n) or n.is_queued_for_deletion() or n.is_in_group("construction_preview") or not n.can_process():
		return
	revision += 1
	if not n.is_in_group("fortification"):
		return
	var key := n.global_position
	pieces[key] = n
	if debris.has(key):
		debris[key].queue_free()
		debris.erase(key)
	if n.scene_file_path == GATE.building_scene.resource_path:
		gates[n] = {"mode":0,"manual":false,"hand":false,"progress":0.0,"status":"Closed","power":0}
	_visual(n)

func _leaving(n: Node) -> void:
	if not n.is_in_group("player_built") or n.is_in_group("construction_preview"):
		return
	revision += 1
	if not n is Node3D or pieces.get(n.position) != n:
		return
	var pos: Vector3 = n.position
	pieces.erase(pos)
	gates.erase(n)
	if not world.is_queued_for_deletion() and is_inside_tree():
		_breach.call_deferred(pos)

func _breach(pos: Vector3) -> void:
	if not is_inside_tree() or pieces.has(pos):
		return
	# Retain the guarded receipt. Empty barrier wreckage has no selectable
	# cargo and its default selection body would obstruct both ground routes.
	for cache in get_tree().get_nodes_in_group("salvage_caches"):
		if cache is WorldSalvageCache and cache.get_parent() == world and cache.global_position.is_equal_approx(pos) and cache.inventory.get_total_amount() == 0:
			cache.get_node("SelectableBody").collision_layer = 0
			cache.visible = false
	debris[pos] = box(self,pos+Vector3.UP*0.06, Vector3(0.8,0.12,0.65),Color("694236"))
	notice = "Barrier lost at (%d, %d) · breach open" % [pos.x,pos.z]
	notice_left = 5.0

func box(parent: Node, pos: Vector3, size: Vector3, color: Color) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mesh.material = mat
	var item := MeshInstance3D.new()
	item.mesh = mesh
	item.position = pos
	parent.add_child(item)
	return item

func occupied(at: Vector3) -> bool:
	for unit in [actor,world.get_node_or_null("PrototypeMovingZombie"),world.get_node_or_null("PrototypeZombieTarget")]:
		if not is_instance_valid(unit) or unit.is_queued_for_deletion():
			continue
		var hp: Node = unit.get_node_or_null("HealthComponent")
		if hp != null and not hp.is_alive():
			continue
		var offset: Vector3 = (at-unit.global_position).abs()
		if maxf(offset.x,offset.z) < 0.85:
			return true
	return false

func is_open(gate: Node) -> bool:
	return gates.has(gate) and gates[gate].progress >= 1.0

func nearest() -> Node3D:
	var best: Node3D
	var distance := 2.6
	for gate in gates:
		var d := actor.global_position.distance_to(gate.global_position)
		if d < distance:
			best = gate
			distance = d
	return best

func command(gate: Node3D, mode: int, opened := false) -> bool:
	if gate != nearest() or not gates.has(gate) or mode < 0 or mode >= MODES.size():
		return false
	gates[gate].mode = mode
	gates[gate].manual = opened
	var grid := world.get_node_or_null("Distribution")
	gates[gate].hand = mode == 3 and (not grid.online(grid.consumer(gate)) if grid != null else world.get_node("Industry").budget.get("supply",0) == 0)
	return true

# Called once by the allocator after construction, crafting, shots and industry.
func settle_gates(free: int, online: bool, delta: float, grid: Node = null) -> int:
	var drawn := 0
	var sequence := gates.keys()
	if grid != null and sequence.size() > 1:
		var offset := Engine.get_physics_frames() % sequence.size()
		sequence = sequence.slice(offset)+sequence.slice(0,offset)
	for gate in sequence:
		var g: Dictionary = gates[gate]
		g.power = 0
		if gate.is_queued_for_deletion():
			continue
		var near := actor.global_position.distance_to(gate.global_position) <= detection
		var want: bool = [near,true,false,g.manual][g.mode]
		var goal := float(want)
		var progress: float = g.progress
		if progress == goal:
			g.status = "Open" if want else "Closed"
			continue
		if not want and occupied(gate.global_position):
			g.status = "Occupied"
			continue
		var account := {}
		if grid != null:
			var id: int = grid.consumer(gate)
			online = grid.online(id)
			account = grid.circuits.get(id,{})
			if not account.is_empty():
				account.demand += demand
		if online:
			g.hand = false
		var hand: bool = not online and g.mode == 3 and near and g.hand
		if not hand and (not online or (free-drawn if grid == null else int(account.get("free",0))) < demand):
			g.status = "No power"
			continue
		if not hand:
			g.power = demand
			drawn += demand
			if grid != null:
				account.free -= demand
				account.gates += demand
		g.progress = move_toward(progress,goal,delta / (hand_seconds if hand else seconds))
		g.status = ("Hand " if hand else "") + ("Opening" if want else "Closing")
		gate.get_node("BuildingMesh").position.y = 0.5 - g.progress * 1.12
		if (progress == 1.0) != (g.progress == 1.0):
			gate.get_node("BuildingBody").collision_layer = 8 if g.progress == 1.0 else 6
			revision += 1
	return drawn

func _visual(n: Node3D) -> void:
	var hp := n.get_node("BuildingHealthComponent") as BuildingHealthComponent
	var level := ceili(4.0 * hp.current_health / hp.max_health)
	if n.get_meta("level",-1) == level:
		return
	n.set_meta("level",level)
	var label := n.get_node("Integrity") as Label3D
	var mat := StandardMaterial3D.new()
	mat.albedo_color = [Color.DARK_RED,Color.INDIAN_RED,Color.CORAL,Color.KHAKI,
		Color("38aaa4") if gates.has(n) else Color("566772")][clampi(level,0,4)]
	n.get_node("BuildingMesh").material_override = mat
	label.text = "Gate" if gates.has(n) else ""

func _physics_process(delta: float) -> void:
	notice_left = maxf(0,notice_left-delta)
	var keys := pieces.keys()
	for pos in pieces:
		var piece: Node3D = pieces[pos]
		_visual(piece)
		var hp: Node = piece.get_node("BuildingHealthComponent")
		var caption := ""
		if gates.has(piece):
			var g: Dictionary = gates[piece]
			caption = MODES[g.mode] + " · " + g.status
		if hp.total_damage_taken:
			caption += " %d/%d" % [hp.current_health,hp.max_health]
		var label := piece.get_node("Integrity") as Label3D
		if label.text != caption:
			label.text = caption
	for p in plans.pending:
		if p.definition in [WALL,GATE]:
			keys.append(p.pose.origin)
	var site: Node = authority._original_site()
	if is_instance_valid(site) and site.target_definition in [WALL,GATE]:
		keys.append(site.global_position)
	var signature := [keys,revision]
	if signature != _last:
		_last = signature
		_connect_tiles(keys)

func _connect_tiles(keys: Array) -> void:
	for node in _links.get_children():
		node.queue_free()
	connections.clear()
	gaps = 0
	for pos: Vector3 in keys:
		connections[pos] = 0
		for dir: Vector3 in DIRS:
			if pos+dir not in keys:
				continue
			connections[pos] += 1
			if dir.x+dir.z < 0:
				continue
			var built := pieces.has(pos) and pieces.has(pos+dir)
			box(_links,pos+dir*0.5+Vector3.UP*1.04,Vector3(0.19,0.19,0.19),
					Color("ebbb59") if built else Color("87f6ff"))
		for dz in [-1,1]:
			var z := Vector3(0,0,dz)
			if pos+Vector3.RIGHT+z in keys and pos+Vector3.RIGHT not in keys and pos+z not in keys:
				gaps += 1
				box(_links,pos+(Vector3.RIGHT+z)*0.5+Vector3.UP*1.14,Vector3(0.22,0.22,0.22),Color.ORANGE_RED)

func navigate(movement: Node, mover: Node3D, delta: float) -> bool:
	if pieces.is_empty():
		if is_instance_valid(movement.current_target) and movement.current_target.is_in_group("fortification"):
			movement.current_target = null
		return false
	return router.step(self,movement,mover,delta)
