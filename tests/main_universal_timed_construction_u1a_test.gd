extends Node

# PROVISIONAL U1A foundation only. Not the final A–P integrated suite.
const OWNER := preload("res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const BELT := preload("res://data/buildings/conveyor_belt.tres")

func _ready() -> void:
	var press: Dictionary = OWNER.u1a_definition_contract(PRESS)
	var storage: Dictionary = OWNER.u1a_definition_contract(STORAGE)
	assert(press.is_read_only() and press.amount == 5 and press.duration == 18.0 and press.footprint == Vector2i(2, 2) and press.demand == 7)
	assert(storage.is_read_only() and storage.amount == 3 and storage.duration == 10.0 and storage.footprint == Vector2i(1, 3) and storage.demand == 7)
	assert(OWNER.u1a_definition_matches(press, PRESS) and OWNER.u1a_definition_matches(storage, STORAGE))
	assert(not OWNER.u1a_definition_matches(storage, PRESS))
	print("PASS P1: Canonical immutable Press and Storage definition contracts")
	var alias := STORAGE.duplicate() as BuildingDefinition
	assert(OWNER.u1a_definition_contract(alias).is_empty())
	assert(OWNER.u1a_definition_contract(BELT).is_empty())
	assert(OWNER.u1a_definition_contract(null).is_empty())
	assert(not OWNER.u1a_definition_matches(storage.duplicate(), STORAGE))
	print("PASS P2: Aliases, unsupported definitions and mutable copies rejected")
	var site := ConstructionSite.new()
	assert(site.setup_with_definition_job(STORAGE))
	assert(site.job.state == ConstructionJob.State.PLANNED and site.job.get_remaining_seconds() == 10.0 and site.footprint == Vector2i(1, 3))
	var job := site.job
	var clock := job._lifecycle
	var generation := RefCounted.new()
	assert(not job.u1a_storage_clock_authorized(clock, generation))
	assert(not clock.i2b2_b_latch(job, generation, 10.0))
	assert(not clock.i2b2_b_latch(job, generation, 18.0))
	assert(not clock.i2b2_b_latch(job, generation, 9.0))
	assert(clock.state == ConstructionLifecycle.State.PLANNED and clock.elapsed_seconds == 0.0)
	site.free()
	print("PASS P3: Definition-driven Storage stays planned; unauthorized guarded clocks rejected")
	var press_job := ConstructionJob.new()
	assert(press_job.configure(18.0))
	assert(press_job._lifecycle.i2b2_b_terminal_boundary() == 17.9)
	assert(not press_job._lifecycle.i2b2_b_latch(press_job, generation))
	assert(press_job.state == ConstructionJob.State.PLANNED)
	print("PASS P4: Existing Press terminal boundary and denied unauthorized latch")
	print("ALL 4 PROVISIONAL U1A FOUNDATION SUBTRIALS PASSED; FINAL A-P SUITE NOT READY")
