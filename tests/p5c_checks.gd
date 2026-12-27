extends "res://tests/p5b_checks.gd"

const DEFENDED := "res://scenes/core/main_gameplay_p5c.tscn"
const GUN := preload("res://data/buildings/regional_turret.tres")
const POST := Vector3(3, 0, 0)
const DUMMY := preload("res://scenes/enemies/prototype_zombie_target.tscn")
var defense: Node

func _fresh() -> bool:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = load(DEFENDED).instantiate()
	get_tree().root.add_child(world)
	get_tree().current_scene = world
	authority = world.get_node("OrdinaryConstructionAuthority")
	adapter = world.get_node("WorldInteraction")
	driver = world.get_node("InteractiveConstructionDriver")
	stock = world.get_node("MainHub/InventoryComponent")
	ledger = world.get_node("ReservationVerification")
	actor = world.get_node("Commander")
	craft = world.get_node("HubCraft")
	generator = world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator")
	defense = world.get_node("Defense")
	await _frames(8)
	assert(_idle() and authority.u1b_context() and ledger.valid_ledger(), str(_snap()))
	assert(stock.get_amount(INGOT) == 15 and stock.get_total_amount() == 15 and stock.get_mutation_revision() == 1)
	assert(stock.has_method("begin_batch") and actor.carried == 0 and craft.batch == null)
	plans = world.get_node("ConstructionPlans")
	grid = world.get_node("Industry")
	assert(grid.budget.free == 12 and grid.budget.grants.is_empty())
	supply = world.get_node("RegionalSupply")
	assert(supply.radius == 6.0)
	return true

func _physics_process(_delta: float) -> void:
	if not is_instance_valid(grid) or world.is_queued_for_deletion() or grid.budget.is_empty():
		return
	var b: Dictionary = grid.budget
	assert(b.build in [0, 7] and b.craft in [0, 1] and b.supply in [0, 12])
	assert(b.firing + b.build + b.craft + b.grants.size() * 2 + b.free == b.supply and b.free >= 0)
	assert(b.firing == defense.grants and b.firing % 2 == 0)
	assert(not authority._quarantined and ledger.valid_ledger())
	for item in [ORE, INGOT]:
		assert(stock.get_reserved_amount(item) <= stock.get_amount(item))
	var count := 0
	for child in world.get_children():
		if child is ConstructionSite and not child.is_queued_for_deletion():
			count += 1
			started[child.get_instance_id()] = child.job
	assert(count <= 1)

func _release() -> void:
	var event := InputEventKey.new()
	event.pressed = true
	event.physical_keycode = KEY_Y
	get_viewport().push_input(event, true)

func _normal() -> bool:
	assert(await _fresh())
	_release()
	await _frames(3)
	assert(plans.radius() == 4.5 and supply.probe == null and defense.released == null)
	assert(world.get_node("PrototypeMovingZombie").can_process())
	_pass("N01", "normal coverage and hostile without verification controls")
	return passes == 1

func _dummy(where: Vector3) -> Node3D:
	var enemy := DUMMY.instantiate() as Node3D
	enemy.position = where
	world.add_child(enemy)
	return enemy

func _build() -> bool:
	assert(await _fresh())
	_supply(2)
	await _open(KEY_0, true)
	assert(await _put(POST))
	_key(KEY_E)
	assert(await _wait(func() -> bool: return _snap().elapsed > 0.2 and grid.budget.build == 7, "powered turret"))
	assert(defense.attempts == 0 and defense.shots == 0 and _at(GUN, POST) == null)
	_target(POST)
	_key(KEY_X)
	assert(await _wait(_idle, "turret return"))
	assert(stock.get_amount(ORE) == 2 and stock.get_amount(INGOT) == 15 and not ledger.has_claim())
	_pass("C01", "inactive site and powered cancellation return both materials")
	await _open(KEY_9, true)
	assert(await _put(BIN_A) and await _put(BIN_B))
	await _open(KEY_0, true)
	assert(await _put(POST))
	assert(await _finish_queue())
	var gun := _at(GUN, POST)
	var mag := gun.get_node("AmmunitionInventory") as InventoryComponent
	assert(started.size() == 4 and stock.get_total_amount() == 3 and stock.get_amount(INGOT) == 3)
	assert(authority._i2c_c_committed_identity(gun).job._lifecycle.elapsed_seconds == 15.0)
	assert(mag.max_capacity == 4 and mag.get_total_amount() == 0 and not gun.has_node("InputPort"))
	_pass("C02", "queued paid turret completes empty in fifteen powered seconds")
	generator.pressed.emit()
	await _frames(5)
	var first := _at(SILO, BIN_A)
	var second := _at(SILO, BIN_B)
	var a: InventoryComponent = supply._stock(first)
	var b: InventoryComponent = supply._stock(second)
	# Isolated ammunition fixture. All construction above is paid.
	a.add_item(AMMO, 1)
	b.add_item(AMMO, 5)
	var one := _dummy(POST + Vector3.RIGHT * 7)
	var two := _dummy(POST + Vector3.FORWARD * 7)
	await get_tree().physics_frame
	assert(defense.target_for(gun) == one and one.get_instance_id() < two.get_instance_id())
	two.position.z = -6
	assert(defense.target_for(gun) == two)
	two.position.z = -7.01
	one.position = Vector3(-2, 0, 0)
	assert(defense.target_for(gun) == null)
	one.position = POST + Vector3.RIGHT * 6
	_pass("C03", "inclusive seven nearest stable tie range and terrain rejection")
	assert(await _wait(func() -> bool: return defense.draws == 1, "first round"))
	assert(a.get_total_amount() == 0 and b.get_total_amount() == 5)
	var frame := Engine.get_physics_frames()
	assert(await _wait(func() -> bool: return mag.is_full(), "alternative Silo"))
	assert(Engine.get_physics_frames() - frame >= 178)
	var count: int = defense.attempts
	await _frames(80)
	assert(defense.attempts == count and defense.shots == 0 and grid.budget.supply == 0 and b.get_total_amount() == 2)
	_pass("C04", "outage draw fallback rate capacity and suppression")
	second.get_node("BuildingHealthComponent").take_damage(100)
	await _frames(5)
	assert(mag.get_amount(AMMO) == 4 and supply.candidates(POST).is_empty())
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return defense.shots == 1, "first shot"))
	assert(one.get_node("HealthComponent").current_health == 20 and mag.get_total_amount() == 3)
	assert(grid.budget.firing == 2 and not world.get_node("PowerAllocator").grant_shot(defense))
	frame = Engine.get_physics_frames()
	assert(await _wait(func() -> bool: return defense.kills == 1, "third shot"))
	assert(Engine.get_physics_frames() - frame >= 118 and defense.shots == 3 and mag.get_total_amount() == 1)
	await _frames(80)
	assert(grid.budget.free == 12 and defense.shots == 3)
	_pass("C05", "three charged spaced hits after source loss then idle")
	two.position.z = -5
	assert(await _wait(func() -> bool: return defense.shots == 4, "last round"))
	await _frames(80)
	assert(two.get_node("HealthComponent").current_health == 20 and grid.budget.free == 12 and mag.get_total_amount() == 0)
	assert(defense.draws == defense.shots)
	_pass("C06", "empty magazine conserves charges and stops firing")
	return passes == 6

func _run() -> void:
	get_tree().create_timer(2400).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	var ok := false
	match scene_file_path.get_file().get_basename():
		"p5c_build": ok = await _build()
		"p5c_normal": ok = await _normal()
	if ok:
		world.queue_free()
		await _frames(5)
		print("P5C VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
