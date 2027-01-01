extends CanvasLayer
## Session owner for a single body and its non-fungible starter tool.
const TOOL := &"field_welder_01"
const SLOT := &"utility"
@export var hull := 40
@export var cell := 90.0
@export var recharge := 6.0
@onready var world := get_parent()
@onready var actor: CharacterBody3D = $"../Commander"
@onready var hub: Node3D = $"../MainHub"
@onready var net: Node = $"../Distribution"
@onready var watch: Node = $"../Exploration"
@export var rebuild_seconds := 3.0
var rebuild := preload("res://scripts/reconstruction.gd").new()
var failed := false
var remaining := 0.0
var landing: Transform3D
var recovery := preload("res://scripts/field_recovery.gd").new()
var repair := preload("res://scripts/field_repair.gd").new()
var hp := CombatHealthComponent.new()
var permanent := {&"cell_extension":10.0}
var installed := {SLOT:TOOL}
var pack := {}
var energy := 0.0
var defeats := 0
var down := false
var readout := Label.new()
var delay := 0.0
var observer_attack := ZombieMeleeComponent.new()

func capacity() -> float:
	return cell + permanent.cell_extension

func _ready() -> void:
	process_physics_priority = 55
	add_child(repair)
	add_child(recovery)
	add_child(rebuild)
	landing = actor.global_transform
	hub.get_health().health_depleted.connect(_failure)
	energy = capacity()
	hp.name = "HealthComponent"
	hp.max_health = hull
	hp.health_depleted.connect(defeat)
	actor.add_child(hp)
	observer_attack.set_physics_process(false)
	add_child(observer_attack)
	observer_attack.set_physics_process(false)
	add_child(readout)
	readout.position = Vector2(20,330)
	readout.mouse_filter = Control.MOUSE_FILTER_IGNORE
	readout.add_theme_color_override("font_outline_color",Color.BLACK)
	readout.add_theme_constant_override("outline_size",6)

func refit(slot: StringName, item: StringName, mount: bool) -> bool:
	if down or slot != SLOT or item != TOOL or not actor.available() or not actor.nearby(actor.hub):
		return false
	if mount and pack.has(item) and not installed.has(slot):
		pack.erase(item)
		installed[slot] = item
		return true
	if not mount and installed.get(slot) == item and not pack.has(item):
		installed.erase(slot)
		pack[item] = true
		return true
	return false

func charge(delta: float) -> int:
	if down or energy >= capacity():
		return 0
	var id: int = net.grid_for(net.point(actor))
	if id == -1:
		return 0
	var circuit: Dictionary = net.circuits[id]
	circuit.demand += 1
	if circuit.free < 1:
		return 0
	circuit.free -= 1
	energy = minf(capacity(),energy+delta*recharge)
	return 1

func exposed(enemy: Node3D, reach: float) -> bool:
	if down or enemy.get_parent() != world or enemy.is_queued_for_deletion() or not enemy.is_in_group("hostile_targets"):
		return false
	if net.point(actor).distance_to(net.point(enemy)) > reach:
		return false
	var ray := PhysicsRayQueryParameters3D.create(enemy.global_position+Vector3.UP*0.45,actor.global_position+Vector3.UP*0.45,6,[actor.get_rid()])
	ray.hit_from_inside = true
	if enemy.has_node("SelectableBody"):
		ray.exclude = [actor.get_rid(),enemy.get_node("SelectableBody").get_rid()]
	return actor.get_world_3d().direct_space_state.intersect_ray(ray).is_empty()

func defeat() -> void:
	if down or hp.is_alive():
		return
	down = true
	defeats += 1
	remaining = rebuild_seconds
	repair.cancel()
	recovery.cancel()
	recovery.drop_pack()
	if actor.adapter.placement_mode_active:
		actor.adapter._toggle_placement_mode()
	actor._reset_input()
	actor._rig._latch_held()
	actor.hide()
	actor.get_node("Display/Readout").hide()

func _failure() -> void:
	failed = true
	down = true
	readout.text = "EXPEDITION FAILED   •   Central Hub destroyed"
	readout.modulate = Color("ff9885")
	world.process_mode = PROCESS_MODE_DISABLED

func _reassemble() -> void:
	if failed or not down or remaining > 0 or not hub.get_health().is_intact():
		return
	actor.global_transform = landing
	actor._reset_input()
	actor._rig._latch_held()
	hp.current_health = hull
	actor.show()
	actor.get_node("Display/Readout").show()
	down = false
	watch.rebase()

func _input(event: InputEvent) -> void:
	if down and (event is InputEventKey or event is InputEventAction or event is InputEventMouse):
		get_viewport().set_input_as_handled()
	elif event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_F6:
		if not refit(SLOT,TOOL,not installed.has(SLOT)):
			actor._message("Refit beside the Hub")
		get_viewport().set_input_as_handled()

func _physics_process(delta: float) -> void:
	if failed:
		return
	if down:
		remaining = maxf(0,remaining-delta)
		_reassemble()
	delay = maxf(0,delay-delta)
	if not down and delay == 0 and watch.sight == "Confirmed" and watch._observer_alive() and exposed(watch.observer,observer_attack.attack_range):
		hp.take_damage(observer_attack.attack_damage)
		delay = observer_attack.attack_interval
	var line := "Hull %d/%d   •   Cell %d/%d\nWelder %s   ·   F6 refit at Hub" % [hp.current_health,hull,energy,capacity(),"installed" if installed.has(SLOT) else "uninstalled"]
	line += repair.hint if repair.hint else "\nF7 repair · 1 carried ingot"
	if recovery.rounds:
		line += "\n%d rounds · Z to unload at Silo" % recovery.rounds
	if down:
		line = "COMMANDER DOWN   •   Hub reconstruction %.1f s" % remaining
	if readout.text != line:
		readout.text = line
		readout.modulate = Color("ff9885") if down else Color("b3ffe6")
