extends Node
## Preserve the P5C root identity required by the construction authority.
const RESPONSE := preload("res://scripts/organized_response.gd")

static func create_world() -> Node:
	var world := preload("res://scenes/core/main_gameplay_p5c.tscn").instantiate()
	RESPONSE.new().install(world)
	return world

func _ready() -> void:
	_start.call_deferred()

func _start() -> void:
	var world := create_world()
	# The authority only admits a new direct root during the scene gap.
	get_tree().current_scene = null
	get_tree().root.add_child(world)
	get_tree().current_scene = world
	queue_free()
