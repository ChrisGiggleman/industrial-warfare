extends Node
## OP-C only. The actor cannot enter hostile_targets or acquire a legacy
## timer before release. No references to the preplaced instance survive.
const OP := preload("res://scripts/opening_progression.gd")
const ZOMBIE := preload("res://scenes/enemies/prototype_moving_zombie.tscn")
var progression := OP.new()
var released: Node3D
var release_count := 0
var unavailable := false
var _spawn: Transform3D
var _handled := false

func _valid(actor: Node) -> bool:
	if not is_instance_valid(actor) or actor.is_queued_for_deletion() or not actor is Node3D:
		return false
	var movement := actor.get_node_or_null("MovementComponent") as ZombieApproachComponent
	var melee := actor.get_node_or_null("MeleeComponent") as ZombieMeleeComponent
	return actor.scene_file_path == ZOMBIE.resource_path and actor.is_in_group("hostile_targets") \
		and movement != null and melee != null and melee.movement == movement \
		and actor.get_node_or_null("HealthComponent") is CombatHealthComponent \
		and actor.process_mode != PROCESS_MODE_DISABLED and movement.preparation_remaining == 0.0

# Called only by the opt-in launcher on a newly instantiated P5C world.
func install(world: Node) -> void:
	name = "OrganizedResponse"
	var original := world.get_node_or_null("PrototypeMovingZombie") as Node3D
	unavailable = not _valid(original)
	if original != null:
		_spawn = original.transform
		original.free()
	world.add_child(progression)
	world.add_child(self)
	progression.organized_activated.connect(_activate, CONNECT_ONE_SHOT)

func _activate(event_id: String, deadline: float) -> void:
	var state := progression.snapshot()
	if _handled or state.phase != OP.Phase.ACTIVE or state.activation != event_id or state.deadline != deadline:
		return
	_handled = true
	if unavailable or get_parent().has_node("PrototypeMovingZombie"):
		unavailable = true
		return
	var actor := ZOMBIE.instantiate() as Node3D
	if not _valid(actor):
		unavailable = true
		if actor != null:
			actor.free()
		return
	actor.transform = _spawn
	get_parent().add_child(actor)
	released = actor
	release_count += 1

func status_text() -> String:
	var s := progression.snapshot()
	var warning := " / actor unavailable" if unavailable else ""
	if s.phase == OP.Phase.WAITING:
		return "Organized: waiting for progression • %.1fs%s" % [s.time, warning]
	var phase := "Preparation: %ds left" % ceili(s.deadline - s.time) if s.phase == OP.Phase.PREPARING else "Organized response active"
	var reason: String = {"receipt": "Silo delivery", "output": "Ingots", "territory": "Territory 1", "detection": "Observer 1"}.get(s.first.kind, "Industry built")
	return "%s • %.1fs%s\n%s at %.2f • due %.2f • released %d" % [phase, s.time, warning, reason, s.first.at, s.deadline, release_count]
