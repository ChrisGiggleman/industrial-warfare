extends Node

# Preserve the original physical factory assertions and F6 scenes.
# The collector checks all original output markers before credit.
func _ready() -> void:
	call_deferred("_verify")

func _verify() -> void:
	assert(OS.is_debug_build())
	for scene: PackedScene in [
		preload("res://tests/conveyor_physical_factory_test.tscn"),
		preload("res://tests/extractor_output_port_test.tscn"),
		preload("res://tests/conveyor_physical_only_conservation_test.tscn"),
	]:
		var sample := scene.instantiate()
		get_tree().root.add_child(sample)
		get_tree().current_scene = sample
		for k in 12:
			await get_tree().physics_frame
			await get_tree().process_frame
		get_tree().current_scene = self
		sample.queue_free()
		await get_tree().process_frame
		await get_tree().process_frame
	print("P4 FINITE COMPATIBILITY END")
	get_tree().quit()
