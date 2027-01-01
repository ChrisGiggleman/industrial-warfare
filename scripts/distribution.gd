extends Node
## World-local distribution view. Only PowerAllocator can settle a tick.
const POLE := preload("res://data/buildings/line_pole.tres")
const PANEL := preload("res://data/buildings/solar_array.tres")
const Rotation := preload("res://scripts/p5a_rotation.gd")
@export var station_reach := 12.0
@export var link_range := 6.0
@export var pole_radius := 6.0
@export var solar_radius := 4.0
@export var rated := 8
@onready var world := get_parent()
@onready var hub: Node3D = $"../MainHub"
@onready var sun: DirectionalLight3D = $"../DirectionalLight3D"
@onready var allocator: Node = $"../PowerAllocator"
@onready var overlay: Node = $"../ElectricalCoverage"
@onready var adapter: Node = $"../WorldInteraction"
@onready var actor: Node3D = $"../Commander"
var members := {}
var circuits := {}
var links := []
var rotations := {}
var builds := 0
var topology_us := 0
var settle_us := 0
var settle_max := 0
var ticks := 0
var version := 0
var signature := []
var last_generation := []
var settled := -1
var _dirty := true
var _lines := MeshInstance3D.new()

func _ready() -> void:
	overlay.add_child(_lines)
	world.child_entered_tree.connect(_incoming)
	world.child_exiting_tree.connect(_leaving)
	refresh()

func _incoming(n: Node) -> void:
	if n.is_in_group("distribution") and not n.is_in_group("construction_preview"):
		_admit.call_deferred(n)

func _admit(n: Node3D) -> void:
	if not is_instance_valid(n) or n.is_queued_for_deletion() or n.get_parent() != world or n.is_in_group("construction_preview"):
		return
	if world.get_node("OrdinaryConstructionAuthority")._i2c_c_committed_identity(n).is_empty():
		return
	var solar := n.scene_file_path == PANEL.building_scene.resource_path
	members[n] = {"solar":solar,"enabled":true,"hp":n.get_node("BuildingHealthComponent"),"radius":solar_radius if solar else pole_radius}
	_dirty = true
	refresh()

func _leaving(n: Node) -> void:
	if members.erase(n):
		_dirty = true

func point(n: Node3D) -> Vector2:
	return Vector2(n.global_position.x,n.global_position.z)

func output(n: Node3D) -> int:
	if n == hub:
		return hub.available_nameplate_generation()
	var data: Dictionary = members[n]
	if not data.solar or not data.enabled or not sun.is_visible_in_tree():
		return 0
	var hp: Node = data.hp
	var condition := ceilf(4.0*hp.current_health/hp.max_health)/4.0
	return floori(rated*condition*clampf(sun.light_energy,0,1))

func refresh() -> void:
	var state := [hub.available_nameplate_generation()]
	for n in members.keys():
		if not is_instance_valid(n) or n.is_queued_for_deletion() or not members[n].hp.is_intact():
			members.erase(n)
			_dirty = true
		else:
			state.append(output(n))
	if _dirty:
		rebuild()
	elif state == last_generation:
		return
	last_generation = state
	version += 1
	for c in circuits.values():
		c.supply = 0
		for n in c.nodes:
			c.supply += output(n)
		# A changed component has no usable grants until the next settlement.
		c.free = c.supply
		c.served = 0
		c.demand = 0
	draw_links()

func rebuild() -> void:
	var start := Time.get_ticks_usec()
	var nodes := members.keys()
	nodes.sort_custom(func(a,b): return point(a) < point(b))
	nodes.push_front(hub)
	var edges := {}
	links.clear()
	circuits.clear()
	for a in nodes:
		edges[a] = []
		for b in edges:
			if a != b and point(a).distance_to(point(b)) <= link_range:
				edges[a].append(b)
				edges[b].append(a)
				links.append([a,b])
	var seen := {}
	for root in nodes:
		if seen.has(root):
			continue
		var id: int = 0 if root == hub else root.get_instance_id()
		var queue := [root]
		seen[root] = true
		var c := {"id":id,"nodes":[],"supply":0,"free":0,"demand":0,"shots":0,"gates":0,"served":0}
		while not queue.is_empty():
			var node: Node3D = queue.pop_front()
			c.nodes.append(node)
			if node != hub:
				members[node].grid = id
			for next in edges[node]:
				if not seen.has(next):
					seen[next] = true
					queue.append(next)
		circuits[id] = c
		if not rotations.has(id):
			rotations[id] = Rotation.new()
	for id in rotations.keys():
		if not circuits.has(id):
			rotations.erase(id)
	_dirty = false
	builds += 1
	topology_us = maxi(topology_us,Time.get_ticks_usec()-start)

func radius(n: Node3D) -> float:
	return hub.get_power_node().coverage_radius if n == hub else members[n].radius

# Prefer energized, then nearest eligible node, then stable grid/position order.
func grid_for(at: Vector2, half := Vector2.ZERO) -> int:
	var best := INF
	var selected := -1
	for id in circuits:
		var c: Dictionary = circuits[id]
		for n in c.nodes:
			var offset := (at-point(n)).abs()
			if (offset+half).length() > radius(n)+0.0001:
				continue
			var score := offset.length_squared() + (0.0 if c.supply else 10000.0)
			if score < best:
				best = score
				selected = id
	return selected

func consumer(n: Node3D, size := Vector2i.ONE) -> int:
	var dims := Vector2(size)
	if absf(n.global_basis.x.z) > 0.5:
		dims = Vector2(dims.y,dims.x)
	return grid_for(point(n),dims*0.5)

func online(id: int) -> bool:
	return circuits.has(id) and circuits[id].supply > 0

# Hub station service is physically limited, even with grid extensions.
func reachable(rect: Rect2) -> bool:
	return ((rect.get_center()-point(hub)).abs()+rect.size*0.5).length() <= station_reach

func covered(rect: Rect2) -> bool:
	if not reachable(rect) or not circuits.has(0):
		return false
	for n in circuits[0].nodes:
		if ((rect.get_center()-point(n)).abs()+rect.size*0.5).length() <= radius(n)+0.0001:
			return true
	return false

func corner_count(detail: Dictionary) -> int:
	var best := 0
	if not circuits.has(0) or hub.available_nameplate_generation() == 0:
		return best
	for n in circuits[0].nodes:
		var count := 0
		var mask := 0
		for i in 4:
			var at: Vector3 = detail.corners[i]
			var p := Vector2(at.x,at.z)
			if p.distance_to(point(n)) <= radius(n)+0.0001 and p.distance_to(point(hub)) <= station_reach:
				mask |= 1 << i
				count += 1
		if count > best:
			detail.source = n.get_instance_id()
			detail.mask = mask
			best = count
	return best

func shot(gun: Node3D) -> bool:
	if not allocator._shots_open or settled != Engine.get_physics_frames():
		return false
	var id := consumer(gun)
	if id == -1:
		return false
	var c: Dictionary = circuits[id]
	c.demand += 2
	if c.free < 2:
		return false
	c.free -= 2
	c.shots += 2
	return true

func settle(source: Node, build: int, craft: int, ready: Array[int], delta: float) -> Dictionary:
	if not Engine.is_in_physics_frame() or allocator._settled_frame != Engine.get_physics_frames() or allocator._shots_open or settled == allocator._settled_frame:
		return {}
	var start := Time.get_ticks_usec()
	settled = allocator._settled_frame
	var loads := {}
	for id in circuits:
		var c: Dictionary = circuits[id]
		c.demand = build+craft if id == 0 else 0
		c.free = c.supply-c.demand
		c.shots = 0
		c.gates = 0
		var group: Array[int] = []
		loads[id] = group
	for key in ready:
		var machine: Node = instance_from_id(key)
		var id := consumer(machine.get_parent(),Vector2i(1,2) if machine is ExtractorComponent else Vector2i(2,2))
		if id != -1:
			loads[id].append(key)
			circuits[id].demand += 2
	allocator._shots_open = true
	world.get_node("Defense").settle(allocator,source,delta)
	allocator._shots_open = false
	var wins: Array[int] = []
	for id in circuits:
		var c: Dictionary = circuits[id]
		var grants: Array[int] = rotations[id].allocate(loads[id],c.free,delta)
		wins.append_array(grants)
		c.free -= grants.size()*2
	var gates: int = world.get_node("Perimeter").settle_gates(0,false,delta,self)
	var life := world.get_node_or_null("Survival")
	var charging: int = life.charge(delta) if life != null else 0
	var total := 0
	var spare := 0
	var shots := 0
	for c in circuits.values():
		total += c.supply
		spare += c.free
		shots += c.shots
		c.served = c.supply-c.free
	wins.make_read_only()
	var result := {"frame":Engine.get_physics_frames(),"world":world.get_instance_id(),"source":source.get_instance_id(),
		"supply":total,"build":build,"craft":craft,"grants":wins,"free":spare,"waiting":(ready.size()-wins.size())*2,"firing":shots,"gates":gates,"charging":charging}
	result.make_read_only()
	var us := Time.get_ticks_usec()-start
	settle_us += us
	settle_max = maxi(settle_max,us)
	ticks += 1
	return result

func draw_links() -> void:
	if links.is_empty():
		_lines.mesh = null
		return
	var mesh := ImmediateMesh.new()
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.vertex_color_use_as_albedo = true
	mesh.surface_begin(Mesh.PRIMITIVE_LINES,material)
	for edge in links:
		mesh.surface_set_color(overlay.ONLINE if online(members[edge[0]].grid) else overlay.OFFLINE)
		for n in edge:
			mesh.surface_add_vertex(overlay.to_local(n.global_position+Vector3.UP*1.65))
	mesh.surface_end()
	_lines.mesh = mesh

func nearest_panel() -> Node3D:
	var near: Node3D
	var distance := 2.6
	for n in members:
		if members[n].solar:
			var d := point(n).distance_to(point(actor))
			if d < distance:
				near = n
				distance = d
	return near

func _unhandled_input(e: InputEvent) -> void:
	if not e is InputEventKey or not e.pressed or e.echo:
		return
	var key: int = e.physical_keycode if e.physical_keycode else e.keycode
	if key == KEY_I and not adapter.placement_mode_active:
		var panel := nearest_panel()
		if panel == null:
			return
		members[panel].enabled = not members[panel].enabled
		refresh()
	elif adapter.placement_mode_active and not adapter.demolition_mode_active and key in [KEY_COMMA,KEY_PERIOD]:
		if not adapter.blueprint_mode_active:
			adapter._toggle_blueprint_mode()
		adapter._select_building(12 if key == KEY_COMMA else 13)
	else:
		return
	get_viewport().set_input_as_handled()

func hud() -> String:
	var id := grid_for(point(actor))
	var text := "No local grid"
	if id != -1:
		var c: Dictionary = circuits[id]
		text = "%s  •  Supply %d   Demand %d   Free %d" % ["Hub" if id == 0 else "Island",c.supply,c.demand,c.free]
		if not c.supply:
			text += "  •  Offline"
		elif c.demand > c.supply:
			text += "  •  Shortage"
	var near := nearest_panel()
	for n in members:
		var m: Dictionary = members[n]
		var tag: Label3D = n.get_node("Integrity")
		var line := "Hub" if m.grid == 0 else "Island"
		if m.solar:
			line += (" +%d" % output(n)) if m.enabled else " OFF"
		if not online(m.grid):
			line += " · Dark"
		if m.hp.total_damage_taken:
			line += " · %d HP" % m.hp.current_health
		tag.visible = overlay.visible or n == near or not online(m.grid) or m.hp.total_damage_taken > 0
		if tag.text != line:
			tag.text = line
	if near != null and not adapter.placement_mode_active:
		text += "\nI · Toggle nearby solar"
	return text
