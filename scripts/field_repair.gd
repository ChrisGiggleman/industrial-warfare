extends Node
## One interruptible pulse. Nothing changes hands until the last validation.
@export var seconds := 1.5
@export var draw := 10.0
@export var hub_units := 10
@onready var life := get_parent()
@onready var actor: CharacterBody3D = $"../../Commander"
var ticket := {}
var spent := 0
var left := 0.0
var hint := ""

func _quote(target: Node3D) -> Dictionary:
	if not is_instance_valid(target) or target.is_queued_for_deletion() or target.get_parent() != life.world:
		return {}
	var belt := target is ConveyorSegment
	var hp := target.get_node_or_null("ConveyorHealthComponent" if belt else "BuildingHealthComponent")
	if hp == null or not hp.is_intact() or hp.current_health >= hp.max_health:
		return {}
	var body := target.get_node_or_null("ConveyorBody" if belt else "BuildingBody") as StaticBody3D
	if body == null or not _within(body):
		return {}
	var units := hub_units
	if target != life.hub:
		var receipt: Dictionary = actor.authority._i2c_c_committed_identity(target)
		if receipt.is_empty():
			return {}
		var definition: BuildingDefinition = receipt.get("definition_spec",{}).get("definition",actor.authority.PRESS)
		if definition == null or definition.building_scene.resource_path != target.scene_file_path:
			return {}
		var ore := 0
		units = 0
		for line in definition.construction_materials:
			if line.item == actor.INGOT:
				units += line.amount
			elif line.item == actor.ORE:
				ore += line.amount
			else:
				return {}
		units += ceili(ore * 0.5)
	if units <= 0:
		return {}
	return {"target":target,"hp":hp,"pose":target.global_transform,"points":ceili(float(hp.max_health)/units)}

func _within(body: StaticBody3D) -> bool:
	var origin := actor.global_position + Vector3.UP*0.25
	var end := body.global_position
	end.y = origin.y
	var ray := PhysicsRayQueryParameters3D.create(origin,end,14,[actor.get_rid()])
	ray.hit_from_inside = true
	var hit := actor.get_world_3d().direct_space_state.intersect_ray(ray)
	return hit.get("collider") == body and origin.distance_to(hit.position) <= actor.reach

func ready_tool() -> bool:
	return actor.available() and life.installed.get(life.SLOT) == life.TOOL and life.energy >= draw and actor.ingot_cargo and actor.carried > 0 and actor._cargo_valid()

func start(target: Node3D) -> bool:
	if not ticket.is_empty() or not ready_tool():
		return false
	ticket = _quote(target)
	left = seconds
	return not ticket.is_empty()

func cancel() -> void:
	ticket.clear()
	hint = ""
	left = 0

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		cancel()

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo or event.physical_keycode != KEY_F7:
		return
	get_viewport().set_input_as_handled()
	if not ticket.is_empty():
		cancel()
		return
	var nearest: Node3D
	var best := 4.0
	for n in life.world.get_children():
		if n is Node3D:
			var distance := actor.global_position.distance_to(n.global_position)
			if distance < best and not _quote(n).is_empty():
				nearest = n
				best = distance
	if not start(nearest):
		actor._message("Repair needs damage in reach, welder, 1 ingot and %d charge" % draw)

func _physics_process(delta: float) -> void:
	if ticket.is_empty():
		return
	if not ready_tool() or not is_instance_valid(ticket.target) or _quote(ticket.target) != ticket:
		cancel()
		return
	left -= delta
	hint = "\nRepair %.1fs   ·   F7 cancel" % left
	if left > 0:
		return
	var hp: Node = ticket.hp
	var restored := mini(ticket.points,hp.max_health-hp.current_health)
	cancel()
	actor.carried -= 1
	actor.ingot_cargo = actor.carried > 0
	spent += 1
	life.energy -= draw
	hp.current_health += restored
	actor._message("Repaired +%d HP" % restored)
