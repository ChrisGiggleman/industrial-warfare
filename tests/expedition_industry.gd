extends "res://tests/organized_checks.gd"

var hud: Node
var observed: Array[String] = []

func _fresh() -> bool:
	return await preload("res://tests/expedition_fixture.gd").open(self)

# Inherit the original physical production and six-machine routes unchanged.
# Count only the new integrated UI observations.
func _pass(label: String, message: String) -> void:
	print("REUSED ",label," ",message)
	observed.append(label)

func _run() -> void:
	get_tree().create_timer(420).timeout.connect(func(): get_tree().quit(2))
	process_physics_priority = 60
	get_window().grab_focus()
	await _output_path()
	assert(observed == ["OC04","OC05","OC06"] and output_seen)
	print("PASS EF09: manufactured ingots and persistent warning after loss")
	await _building_path()
	assert(observed == ["OC04","OC05","OC06","OC07","OC08"] and industry_seen and attack_seen)
	print("PASS EF10: machine threshold, deployment and immediate danger")
	print("EXPEDITION INDUSTRY VERIFIED 2")
	get_tree().quit()

var output_seen := false
var industry_seen := false
var attack_seen := false

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if not is_instance_valid(hud) or world.is_queued_for_deletion():
		return
	var s: Dictionary = op.snapshot()
	if s.phase == 1 and not hud.remaining.text.is_empty():
		if s.first.kind == "output" and s.current == 0:
			output_seen = true
		if s.first.kind == "press" and s.peak == 6:
			industry_seen = true
	if s.phase == 2 and hud.phase.text.contains("Under attack"):
		attack_seen = true
