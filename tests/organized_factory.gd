extends "res://tests/p5c_checks.gd"

const FOLD := Vector3(-2,0,1)
const PLANT := Vector3(-2.5,0,3.5)
const STORE := Vector3(-2,0,6)
const FEED := Vector3(-2,0,5)
const WATCH := Vector3(-1,0,2)
const JOIN := Vector3(-2,0,2)
var tick := 0
var baseline := false
var response: Node
var op: Node
var release_tick := -1
var qualified := -1
var last_hit := -1
var fired := 0
var deadline := -1.0
var enemy: Node3D
var advanced := false
var trigger := ""
var press_machine: ProducerComponent
var ammo_lane: InventoryComponent

func _fresh() -> bool:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = load(DEFENDED).instantiate() if baseline else load("res://scripts/opening_candidate.gd").create_world()
	if baseline:
		world.get_node("InteractiveConstructionDriver").enemy_preparation_seconds = 266.3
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
	if not baseline:
		response = world.get_node("OrganizedResponse")
		op = response.progression
		assert(authority.opening_observer == op and op.snapshot().phase == 0)
		assert(driver._preparation_movement == null and not world.has_node("PrototypeMovingZombie"))
	return true


var samples := PackedStringArray()
var last := 0
var machine: ProducerComponent
var busy := 0
var probe_us := 0

func _sample() -> void:
	var now := Time.get_ticks_usec()
	if last > 0 and tick >= 0 and tick < 290*60:
		samples.append("%d,%d,%d" % [tick,now-last,busy])
	last = now

func _physics_process(delta: float) -> void:
	tick += 1
	super._physics_process(delta)
	if not is_instance_valid(grid) or grid.budget.is_empty():
		return
	var t := Time.get_ticks_usec()
	busy = int(grid.budget.build > 0) + 2*int(not grid.budget.grants.is_empty())
	if tick > 0 and tick % 15 == 0:
		if press_machine == null:
			var built: Node3D = _at(PRESS,PLANT)
			if built != null:
				press_machine = built.get_node("ProducerComponent")
		if ammo_lane == null:
			var feed: Node3D = _at(BELT,FEED)
			if feed != null:
				ammo_lane = feed.get_node("CargoInventory")
	if press_machine != null and grid.budget.grants.has(press_machine.get_instance_id()):
		busy += 4
	if ammo_lane != null and ammo_lane.get_amount(AMMO) == 1:
		busy += 8
	if op != null:
		var s: Dictionary = op.snapshot()
		if s.phase == 0:
			assert(s.deadline < 0 and s.ingots < 40 and s.peak < 6 and s.deliveries == 0)
		else:
			if qualified < 0:
				qualified = tick
				trigger = s.first.kind
				deadline = s.deadline
				print("TRIGGER ",[tick,s])
			assert(s.first.kind == trigger and s.deadline == deadline and deadline == s.first.at + 120.0)
		if s.phase != 2:
			assert(response.release_count == 0 and not world.has_node("PrototypeMovingZombie"))
			assert(not response.unavailable and defense.shots == 0 and defense.grants == 0)
		else:
			assert(response.release_count == 1 and s.time >= deadline and not response.unavailable)
			if release_tick < 0:
				assert(s.time - deadline < 0.017)
				enemy = response.released
				assert(enemy.get_node("MovementComponent").preparation_remaining == 0)
				print("RELEASE ",[tick,s,response.status_text()])
				release_tick = tick
	elif is_instance_valid(enemy) and release_tick < 0 and enemy.get_node("MovementComponent").preparation_remaining <= 0:
		release_tick = tick
		print("RELEASE ",tick)
	if release_tick >= 0 and not advanced and enemy.position.distance_to(Vector3(8,0,-7)) > 0.001:
		advanced = true
		print("MOVE ",[tick,enemy.position,enemy.get_node("MovementComponent").current_target])
	if defense.shots != fired:
		assert(release_tick >= 0 and advanced and defense.shots == fired+1 and (last_hit < 0 or tick-last_hit >= 60))
		fired += 1
		last_hit = tick
		assert(defense.grants == 2 and enemy.get_node("HealthComponent").current_health == 30-10*fired)
		print("HIT ",[tick,fired,defense.draws,_stock_sample()])
	else:
		assert(defense.grants == 0)
	probe_us += Time.get_ticks_usec()-t

func _at_second(second: int) -> void:
	while tick < second*60:
		await get_tree().physics_frame
	assert(tick == second*60, str([tick,second]))

func _settled(point: Vector3) -> bool:
	var vp := world.get_viewport()
	var camera := adapter.camera as Camera3D
	var consecutive := 0
	for attempt in 90:
		var screen := camera.unproject_position(point)
		if attempt == 0 or vp.get_mouse_position().distance_to(screen) > 1.5:
			_target(point)
			consecutive = 0
		await get_tree().physics_frame
		await get_tree().process_frame
		if vp.get_mouse_position().distance_to(camera.unproject_position(point)) <= 1.5:
			consecutive += 1
			if consecutive >= 3:
				adapter._update_placement_preview()
				return vp.get_mouse_position().distance_to(camera.unproject_position(point)) <= 1.5
	return false

func _stable_put(point: Vector3) -> bool:
	if not await _settled(point):
		print("NO LOCK ",point)
		return false
	var preview: Vector3 = adapter.placement_ghost.global_position
	var n: int = plans.pending.size()
	if not adapter.placement_is_valid or not preview.is_equal_approx(point):
		print("BAD PREVIEW ",point," ",preview)
		return false
	var cursor := world.get_viewport().get_mouse_position()
	_click()
	var committed: Vector3 = plans.pending.back().pose.origin if plans.pending.size() == n+1 else Vector3.INF
	print("POSE ", [point, preview, cursor, committed])
	return committed.is_equal_approx(point)

func _stable_key(point: Vector3, code: Key) -> bool:
	if not await _settled(point):
		return false
	for p in plans.pending:
		if p.pose.origin.is_equal_approx(point):
			var view := world.get_viewport()
			var camera := adapter.camera as Camera3D
			var cursor := view.get_mouse_position()
			var hit = Plane(Vector3.UP, 0).intersects_ray(camera.project_ray_origin(cursor),camera.project_ray_normal(cursor))
			if hit == null or not p.rect.has_point(Vector2(hit.x,hit.z)):
				return false
			_key(code)
			var ok: bool = p.authorized if code == KEY_E else not plans.pending.has(p)
			print("ORDER ", [point, hit, code, ok])
			return ok
	return false

func _trip(n: int) -> bool:
	assert(await _walk(BEND) and await _walk(FACE))
	_press(KEY_F)
	assert(await _wait(func() -> bool:
		if actor.carried < n and not actor._held and actor.available():
			print("resume F",actor.carried)
			_press(KEY_F)
		return actor.carried == n,"harvest",2100))
	_press(KEY_F,false)
	assert(await _walk(BEND) and await _walk(HOME))
	_transfer()
	print("bank",[stock.get_amount(ORE),stock.get_amount(INGOT),actor.carried])
	return actor.carried == 0


func _run() -> void:
	baseline = scene_file_path.ends_with("baseline.tscn")
	get_tree().create_timer(330).timeout.connect(func(): get_tree().quit(2))
	assert(await _fresh())
	get_window().grab_focus()
	if baseline:
		enemy = world.get_node("PrototypeMovingZombie")
	assert(plans.radius() == 9)
	await _frames(60)
	tick = 0
	RenderingServer.frame_post_draw.connect(_sample)
	print("DISPLAY ",[get_window().size,get_viewport().get_visible_rect(),Engine.physics_ticks_per_second,driver.enemy_preparation_seconds])
	await _at_second(3)
	assert(await _trip(4))
	await _open(KEY_1,true,3)
	Input.action_press("move_right")
	await _frames(10)
	Input.action_release("move_right")
	await _frames(8)
	var i := 0
	for row in [[KEY_1,MINE,3],[KEY_4,MILL,0],[KEY_5,LINK,3],[KEY_8,PLANT,3],[KEY_5,FOLD,3],[KEY_5,JOIN,2],[KEY_9,STORE,3],[KEY_5,FEED,2],[KEY_0,WATCH,0]]:
		await _open(row[0],true,row[2])
		assert(await _stable_put(row[1]))
		i += 1
	assert(i == 9)
	var sec := 30
	for point in [MINE,MILL,LINK,PLANT]:
		assert(await _settled(point))
		await _at_second(sec)
		var p: Dictionary = plans.pending.filter(func(q): return q.pose.origin.distance_to(point)<0.01)[0]
		assert(get_viewport().get_mouse_position().distance_to((adapter.camera as Camera3D).unproject_position(point)) <= 1.5)
		_key(KEY_E)
		assert(p.authorized)
		print("AUTHORIZED ",[tick,point])
		sec += 1
	_action(&"toggle_placement_mode")
	assert(await _trip(6))
	for j in 2:
		_tap(KEY_C)
		assert(await _wait(func(): return ledger.crafted == j+1,"craft",500))
	await _at_second(99)
	machine = _at(SM,MILL).get_node("ProducerComponent")
	assert(machine.output_inventory.get_amount(INGOT) >= 8 and await _north())
	_take()
	assert(actor.carried == 8 and await _home())
	_transfer()
	assert(ledger.received_ingots == 8)
	await _open(KEY_5,true,3)
	await _at_second(108)
	_key(KEY_E,true)
	_action(&"toggle_placement_mode")
	print("BULK ",[tick,plans.pending.size()])
	await _at_second(180)
	assert(_idle() and plans.pending.is_empty() and ledger.valid_ledger() and not authority._quarantined)
	var gun := _at(GUN,WATCH)
	var silo := _at(SILO,STORE)
	assert(gun.get_node("AmmunitionInventory").get_amount(AMMO) == 4 and silo.get_node("InventoryComponent").get_amount(AMMO) == 16)
	var belts := []
	for pos in [LINK,FOLD,JOIN,FEED]:
		belts.append(_at(BELT,pos).get_node("ConveyorTransportTimer").successful_transfers)
	assert(belts[3] == 20)
	print("FINAL ",[authority._i2c_retired_history.size(),ledger.crafted,ledger.received_ingots,defense.draws,belts])
	print("PROBE_US ", probe_us)
	if not baseline:
		assert(trigger == "receipt" and op.snapshot().ingots >= 40 and op.snapshot().deliveries == 20)
		assert(response.status_text().contains("Preparation"))
	_audit()
	await _at_second(290)
	RenderingServer.frame_post_draw.disconnect(_sample)
	assert(advanced and defense.kills == 1 and fired == 3 and defense.draws == 7)
	assert(belts[3]+3 == _at(BELT,FEED).get_node("ConveyorTransportTimer").successful_transfers)
	assert(_stock_sample() == [16,4] and grid.budget.firing == 0)
	if not baseline:
		assert(op.snapshot().deliveries == 23 and op.snapshot().phase == 2 and response.release_count == 1)
		assert(response.status_text().contains("active") and op.snapshot().deadline == deadline)
	_audit()
	print("END ",[qualified,release_tick,last_hit,defense.shots,defense.draws,defense.kills,_stock_sample(),probe_us])
	var out := FileAccess.open("res://"+scene_file_path.get_file()+".csv",FileAccess.WRITE)
	out.store_string("tick,us,flags\n"+"\n".join(samples))
	out.close()
	world.queue_free()
	await _frames(6)
	print("PASS FC01: defended factory and replenishment")
	print("FACTORY VERIFIED 1")
	get_tree().quit()

func _stock_sample() -> Array:
	return [_at(SILO,STORE).get_node("InventoryComponent").get_amount(AMMO),_at(GUN,WATCH).get_node("AmmunitionInventory").get_amount(AMMO)]

func _audit() -> void:
	var press := _at(PRESS,PLANT).get_node("ProducerComponent") as ProducerComponent
	var lane := _at(BELT,FEED)
	var cargo: int = lane.get_node("CargoInventory").get_amount(AMMO)
	var store: Array = _stock_sample()
	var delivered: int = lane.get_node("ConveyorTransportTimer").successful_transfers
	var made: int = press.output_inventory.get_amount(AMMO)+cargo+store[0]+store[1]+defense.shots
	assert(made % 4 == 0 and delivered == store[0]+defense.draws and defense.draws == store[1]+defense.shots)
	assert(_at(SILO,STORE).get_node("InventoryComponent").max_capacity == 16)
	assert(_at(GUN,WATCH).get_node("AmmunitionInventory").max_capacity == 4)
	print("AUDIT ",[tick,made,press.output_inventory.get_amount(AMMO),cargo,store,defense.shots,delivered])
