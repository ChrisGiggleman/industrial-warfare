extends "res://tests/exploration_factory.gd"

var hud: Node
var approaching := false

func _fresh() -> bool:
	if not await preload("res://tests/expedition_fixture.gd").open(self):
		return false
	watch = hud.watch
	return true

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if is_instance_valid(hud) and hud.phase.text.contains("approaching"):
		approaching = true

func _audit() -> void:
	super._audit()
	print("HUD AUDIT ", [tick,hud.changes,hud.phase.text,hud.remaining.text,approaching])
	assert(not hud.details.visible and hud.changes < 140)
	if op.snapshot().phase == 1:
		assert(hud.phase.text.contains("response in") and not hud.remaining.text.is_empty())
	else:
		assert(approaching and hud.phase.text.contains("defeated") and hud.remaining.text.is_empty())

# The first authorisation can be several seconds after planning. Re-acquire
# with the existing three-frame check, then retain the inherited exact tick,
# 1.5-pixel cursor gate and per-plan authorization assertion.
func _at_second(second: int) -> void:
	if second >= 30 and second <= 33:
		var point: Vector3 = [MINE,MILL,LINK,PLANT][second - 30]
		while tick < second * 60 - 15:
			await get_tree().physics_frame
		var screen := (adapter.camera as Camera3D).unproject_position(point)
		print("AIM ",[tick,point,world.get_viewport().get_mouse_position(),screen])
		assert(await _settled(point))
	await super._at_second(second)
