extends Node

# These historical F6 scenes finish their assertions but keep the editor
# window open. Run their original scenes as current_scene, unchanged.
# The external observer must independently see all 48 labels and all three
# original summaries, with matching logs, no diagnostics and a natural exit.
const CASES := [
	preload("res://tests/main_ordinary_construction_material_reservation_c5b_i2b1b_test.tscn"),
	preload("res://tests/main_ordinary_construction_physical_logistics_c5b_i2b1c_test.tscn"),
	preload("res://tests/main_ordinary_construction_physical_return_c5b_i2b1d_test.tscn"),
]

func _ready() -> void:
	call_deferred("_run")

func _run() -> void:
	get_tree().create_timer(230).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build())
	for scene: PackedScene in CASES:
		var test := scene.instantiate()
		get_tree().root.add_child(test)
		get_tree().current_scene = test
		while int(test.get("passed")) < 16:
			await get_tree().process_frame
		for frame in 12:
			await get_tree().physics_frame
			await get_tree().process_frame
		assert(int(test.get("passed")) == 16)
		get_tree().current_scene = self
		test.queue_free()
		await get_tree().process_frame
		await get_tree().process_frame
	print("P4 HISTORICAL CUSTODY VERIFIED 48")
	get_tree().quit()
