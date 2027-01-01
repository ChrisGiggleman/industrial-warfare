extends "res://tests/electric_factory.gd"

func _fresh() -> bool:
	if not await preload("res://tests/survival_fixture.gd").open(self):
		return false
	watch = hud.watch
	fort = world.get_node("Perimeter")
	return true

func _at_second(second: int) -> void:
	if second == 290:
		assert(tick == 180*60)
		# Inject a terminal hit separately from the real organized assault.
		var life := world.get_node("Survival")
		var state: Dictionary = op.snapshot()
		assert(state.phase == 1 and actor.carried == 0)
		life.hp.take_damage(life.hull)
		assert(life.down and life.recovery.chests.is_empty())
		assert(await _wait(func(): return not life.down,"factory reconstruction",220))
		assert(op.snapshot().deadline == state.deadline and life.defeats == 1 and actor._cargo_valid())
		print("FACTORY REASSEMBLED ",[tick,state.deadline,op.snapshot().deadline])
	await super._at_second(second)
