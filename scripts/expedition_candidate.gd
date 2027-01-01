extends Node
## Opt-in only. Preserve the direct-root startup required by construction.
static func create_world() -> Node:
	var world := preload("res://scripts/exploration_candidate.gd").create_world()
	world.get_node("InteractiveConstructionDriver").separate_threat_display = true
	world.add_child(preload("res://scenes/core/threat_display.tscn").instantiate())
	return world

func _ready() -> void:
	_launch.call_deferred()

func _launch() -> void:
	var world := create_world()
	get_tree().current_scene = null
	get_tree().root.add_child(world)
	get_tree().current_scene = world
	queue_free()
