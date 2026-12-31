extends Node

const START := preload("res://scripts/opening_candidate.gd")
const SENSOR := preload("res://scenes/core/exploration_watch.tscn")

static func create_world() -> Node:
	var world := START.create_world()
	world.add_child(SENSOR.instantiate())
	return world

func _ready() -> void:
	_launch.call_deferred()

func _launch() -> void:
	var world := create_world()
	get_tree().current_scene = null
	get_tree().root.add_child(world)
	get_tree().current_scene = world
	queue_free()
