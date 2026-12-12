extends Node

# Candidate U1A integrated verification. Uses actual configured successor
# world, same input adapter and single driver. No fake grants or Hub injection.
const WORLD := "res://scenes/core/main_gameplay_u1a.tscn"
const OLD_WORLD := preload("res://scenes/core/main_gameplay_c5b_i2c_c.tscn")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const BELT := preload("res://data/buildings/conveyor_belt.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const AMMO := preload("res://data/items/prototype_ammunition.tres")
const FIRST := Vector3(-4, 0, 1)
const SECOND := Vector3(-1.5, 0, 3.5)
const THIRD := Vector3(-4, 0, 6)
const HUB := Vector3(-4.5, 0, 3.5)
const OUTSIDE := Vector3(2, 0, -3)

var packed: PackedScene
var world: Node3D
var authority: MainOrdinaryConstructionAuthorityC5BI2B
var adapter: MainOrdinaryConstructionInteractionC5BI2B
var driver: Node
var stock: InventoryComponent
var passes := 0

func _ready() -> void:
	call_deferred("_run")

func _frames(n: int = 3) -> void:
	for k in range(n):
		await get_tree().physics_frame
		await get_tree().process_frame

func _wait(check: Callable, label: String, limit: int = 7200) -> bool:
	for k in range(limit):
		if authority._quarantined:
			push_error(label + ": " + str(_snap()))
			return false
		if bool(check.call()):
			return true
		await get_tree().physics_frame
	push_error("U1A timeout " + label + ": " + str(_snap()))
	return false

func _pass(label: String, message: String) -> void:
	passes += 1
	print("PASS " + label + ": " + message)

func _snap() -> Dictionary:
	return driver.call("status_snapshot")

func _idle() -> bool:
	return not authority._quarantined and not authority._i2c_rearm_busy and Engine.get_physics_frames() != authority._i2c_rearm_frame and authority._original_site() == null and authority._c2_phase == &"idle" and authority._i2c_cancel_phase == &"idle" and not authority._settling and authority.preflight_snapshot().can_plan

func _ledger(expected_stock: int, committed: int, storages: int, presses: int) -> bool:
	var s := _snap()
	return not authority._quarantined and authority.i2c_history_snapshot().valid and s.stock == expected_stock and s.committed == committed and s.accounted == 15 and s.storage_count == storages and s.presses == presses

func _setup() -> void:
	get_tree().current_scene = null
	if is_instance_valid(world):
		world.queue_free()
		await _frames(5)
	world = packed.instantiate() as Node3D
	get_tree().root.add_child(world)
	get_tree().current_scene = world
	authority = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	adapter = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B
	driver = world.get_node("InteractiveConstructionDriver")
	stock = world.get_node("MainHub/InventoryComponent") as InventoryComponent
	await _frames(8)
	assert(world.scene_file_path == WORLD and authority.u1a_context() and authority._latched and _idle(), str(authority.preflight_snapshot()))
	assert(stock.max_capacity == 40 and stock.get_total_amount() == 15 and stock.get_mutation_revision() == 1)
	# Test-only isolation after genuine authored startup; natural health
	# loss is exercised separately. F5 must retain the actual enemy.
	assert(world.get_node("PrototypeMovingZombie").can_process())
	world.get_node("PrototypeMovingZombie").process_mode = Node.PROCESS_MODE_DISABLED

func _key(code: Key, ctrl: bool = false) -> void:
	var e := InputEventKey.new()
	e.physical_keycode = code
	e.keycode = code
	e.pressed = true
	e.ctrl_pressed = ctrl
	adapter._unhandled_input(e)

func _action(name: StringName) -> void:
	var e := InputEventAction.new()
	e.action = name
	e.pressed = true
	adapter._unhandled_input(e)

func _open(code: Key, blueprint: bool, turns: int = 0) -> void:
	if adapter.demolition_mode_active:
		_action(&"secondary_action")
	if not adapter.placement_mode_active:
		_action(&"toggle_placement_mode")
	if adapter.blueprint_mode_active != blueprint:
		_key(KEY_P)
	_key(code)
	for k in range(turns):
		_action(&"rotate_placement")
	await _frames(4)

func _aim(point: Vector3) -> void:
	var camera := world.get_node("CameraRig/Camera3D") as Camera3D
	var screen := camera.unproject_position(point)
	assert(world.get_viewport().get_visible_rect().has_point(screen), str(point))
	world.get_viewport().warp_mouse(screen)
	await _frames(6)

func _click() -> void:
	var e := InputEventMouseButton.new()
	e.button_index = MOUSE_BUTTON_LEFT
	e.pressed = true
	e.position = world.get_viewport().get_mouse_position()
	adapter._unhandled_input(e)

func _plan(point: Vector3, definition: BuildingDefinition = STORAGE, turns: int = 0) -> ConstructionSite:
	await _open(KEY_3 if definition == STORAGE else KEY_8, true, turns)
	var placement := Transform3D(Basis(Vector3.UP, deg_to_rad(float(turns) * 90.0)), point)
	var site := adapter._create_blueprint_site(definition, placement)
	assert(is_instance_valid(site), "U1A plan rejected: " + str({"point": point, "definition": definition.building_id, "turns": turns, "adapter_result": adapter.i2_last_result, "geometry_clear": authority._plan_geometry(placement, null, definition), "blueprint_clear": adapter._blueprint_placement_clear(definition, placement), "preflight": authority.preflight_snapshot()}))
	assert(site.job.state == ConstructionJob.State.PLANNED and site.job.i2b_guard_matches(authority, authority._guard_token))
	await _frames(5)
	return site

func _authorize(site: ConstructionSite) -> void:
	assert(is_instance_valid(site))
	_key(KEY_E, true)
	assert(adapter.i2_last_result == &"authorization_requested", str(adapter.i2_last_result))

func _at(definition: BuildingDefinition, point: Vector3) -> Node3D:
	for n: Node in world.get_children():
		if n is Node3D and n != adapter.placement_ghost and not n.is_queued_for_deletion() and n.scene_file_path == definition.building_scene.resource_path and n.global_position.distance_to(point) < 0.1:
			return n as Node3D
	return null

func _complete(point: Vector3, definition: BuildingDefinition = STORAGE, turns: int = 0) -> Node3D:
	var site: ConstructionSite = await _plan(point, definition, turns)
	var job := site.job
	_authorize(site)
	assert(await _wait(_idle, "completion and rearm"))
	assert(job.is_complete() and job._lifecycle.elapsed_seconds == definition.construction_seconds)
	var building := _at(definition, point)
	assert(is_instance_valid(building))
	return building

func _cancel(phase: StringName) -> void:
	var site: ConstructionSite = await _plan(FIRST)
	if phase != &"planned":
		_authorize(site)
		match phase:
			&"reserved": assert(await _wait(func() -> bool: return authority._authorized_unclaimed, "reserved"))
			&"unpicked": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"pickup_outbound", "unpicked"))
			&"loaded": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "loaded"))
			&"staged": assert(await _wait(func() -> bool: return authority._c_controller().phase == &"staged_hold", "staged"))
			&"sealed": assert(await _wait(func() -> bool: return authority._a_token != null, "sealed"))
			&"active": assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "active"))
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(_idle, "cancel " + str(phase)))
	assert(_ledger(15, 0, 0, 0))

func _run() -> void:
	assert(str(ProjectSettings.get_setting("application/run/main_scene")) == WORLD)
	packed = load(WORLD) as PackedScene
	assert(is_instance_valid(packed))
	# Foreign hosted successor must remain inert.
	var hosted := packed.instantiate() as Node3D
	add_child(hosted)
	await _frames(5)
	var foreign := hosted.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	assert(not foreign._latched and not foreign.u1a_context())
	hosted.queue_free()
	await _frames(5)
	var legacy := OLD_WORLD.instantiate() as Node3D
	assert(not legacy.get_node("OrdinaryConstructionAuthority").enable_u1a)
	legacy.free()
	await _setup()
	assert(authority._c_worker() != authority._c2_worker() and not authority.is_physics_processing() and driver.is_physics_processing())
	assert(not authority.configure_foundation() and _ledger(15, 0, 0, 0))
	_pass("A", "Exact successor, hosted denial, preserved historical flag and one finite authority")

	var spec := MainOrdinaryConstructionAuthorityC5BI2B.u1a_definition_contract(STORAGE)
	assert(spec.is_read_only() and spec.amount == 3 and spec.duration == 10.0 and spec.demand == 7 and spec.footprint == Vector2i(1, 3))
	assert(MainOrdinaryConstructionAuthorityC5BI2B.u1a_definition_contract(STORAGE.duplicate() as BuildingDefinition).is_empty())
	assert(MainOrdinaryConstructionAuthorityC5BI2B.u1a_definition_contract(BELT).is_empty())
	await _open(KEY_3, true)
	assert(not authority.preview_planned_admission(STORAGE.duplicate() as BuildingDefinition, Transform3D(Basis.IDENTITY, FIRST), adapter))
	_pass("B", "Canonical definitions, alias rejection and immutable bill")

	assert(authority._plan_geometry(Transform3D(Basis.IDENTITY, FIRST), null, STORAGE))
	assert(authority._plan_geometry(Transform3D(Basis(Vector3.UP, PI / 2.0), FIRST), null, STORAGE))
	assert(not authority._plan_geometry(Transform3D(Basis.IDENTITY, FIRST + Vector3(0.5, 0, 0)), null, STORAGE))
	assert(not authority._plan_geometry(Transform3D(Basis.IDENTITY, Vector3(-4, 0, 3)), null, STORAGE))
	_pass("C", "Both rotations, integer grid, Hub shared edge and physical overlap denial")

	await _aim(FIRST)
	assert(adapter.placement_is_valid and bool(adapter.call("u1a_is_storage_preview", adapter.placement_ghost)))
	_click()
	var site := authority._original_site()
	assert(is_instance_valid(site) and site.job.state == ConstructionJob.State.PLANNED and site.job.get_progress() == 0.0)
	await _frames(30)
	assert(_ledger(15, 0, 0, 0) and not authority._b_helper().has_claim() and site.job.get_progress() == 0.0)
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(_idle, "planned cancellation"))
	_pass("D", "Real blueprint click, inert planning and no-debit cancellation")

	await _open(KEY_3, false)
	await _aim(FIRST)
	assert(adapter.placement_is_valid)
	_click()
	site = authority._original_site()
	assert(is_instance_valid(site) and site.target_definition == STORAGE and authority.u1a_active_amount() == 3)
	assert(_at(STORAGE, FIRST) == null)
	assert(not adapter._authorize_blueprint_site(site))
	assert(await _wait(func() -> bool: return authority._authorized_unclaimed, "direct auto authorize"))
	assert(stock.get_total_amount() == 15 and authority._b_helper().has_claim())
	_pass("E", "Direct click auto queues exactly once and never instant-spawns")

	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "pickup"))
	assert(_snap().stock == 12 and _snap().cargo == 3 and _snap().elapsed == 0.0 and _snap().accounted == 15)
	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"parked", "stage and home"))
	assert(_snap().stage == 3 and _snap().cargo == 0 and _snap().accounted == 15)
	_pass("F", "Physical three-ingot pickup, staging and return")

	assert(await _wait(func() -> bool: return authority._a_token != null, "escrow"))
	assert(_snap().sealed == 3 and _snap().stage == 0 and _snap().elapsed == 0.0)
	var job := site.job
	var generation := authority._guard_token
	assert(not job.i2b2_c_finish_original(authority, generation, RefCounted.new(), 0.1))
	_pass("G", "Real escrow and denied unauthorized terminal advance")

	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"completion_pending", "9.9 boundary"))
	assert(job._lifecycle.elapsed_seconds == 9.9 and job.get_progress() < 1.0 and _snap().grant == 7 and _snap().committed == 0)
	assert(await _wait(_idle, "10s completion"))
	assert(job.is_complete() and job._lifecycle.elapsed_seconds == 10.0 and _ledger(12, 3, 1, 0))
	_pass("H", "Exact ten-second guarded completion and single commitment")

	await _setup()
	site = await _plan(FIRST, STORAGE, 1)
	_authorize(site)
	assert(await _wait(func() -> bool: return _snap().elapsed >= 0.5, "work before outage"))
	job = site.job
	generation = authority._guard_token
	var button := world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator") as Button
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"i2c_parked", "park"))
	var elapsed := job._lifecycle.elapsed_seconds
	await _frames(30)
	assert(job.state == ConstructionJob.State.PAUSED and job._lifecycle.elapsed_seconds == elapsed and _snap().grant == 0)
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"working", "resume"))
	assert(authority._guard_token == generation and site.job == job and job._lifecycle.elapsed_seconds >= elapsed)
	assert(await _wait(_idle, "resume complete"))
	assert(_ledger(12, 3, 1, 0))
	_pass("I", "Rotated Storage finite power pause and same-job resume")

	await _setup()
	await _open(KEY_5, false)
	await _aim(Vector3(-4, 0, -1))
	assert(adapter.placement_is_valid)
	_click()
	await _frames(6)
	var belt := _at(BELT, Vector3(-4, 0, -1)) as ConveyorSegment
	assert(is_instance_valid(belt))
	var first: Node3D = await _complete(FIRST)
	var inventory := first.get_node("InventoryComponent") as InventoryComponent
	var port := first.get_node("OutputPort") as ItemPortComponent
	assert(inventory.max_capacity == 200 and inventory.get_total_amount() == 0 and port.connected_conveyor == belt and belt.input_building_port == port)
	# Fixture cargo only in completed factory Storage; never inject Hub stock.
	assert(inventory.add_item(INGOT, 2) == 2)
	var cargo := belt.get_node("CargoInventory") as InventoryComponent
	assert(await _wait(func() -> bool: return cargo.get_amount(INGOT) > 0, "actual Storage belt transfer"))
	assert(_ledger(12, 3, 1, 0))
	_pass("J", "Single actual Storage activation, existing adjacent belt and physical transfer")

	await _setup()
	for phase: StringName in [&"reserved", &"unpicked", &"loaded"]:
		await _cancel(phase)
	_pass("K", "Reserved, pre-pickup and loaded cancellation return")

	for phase: StringName in [&"staged", &"sealed", &"active"]:
		await _cancel(phase)
	site = await _plan(FIRST)
	_authorize(site)
	assert(await _wait(func() -> bool: return _snap().elapsed >= 0.5, "active cancel outage"))
	button = world.get_node("ConstructionStatus/Panel/Margin/Rows/Generator") as Button
	button.pressed.emit()
	assert(await _wait(func() -> bool: return authority._i2b2_b_controller().phase == &"i2c_parked", "park for cancellation"))
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(func() -> bool: return authority._i2c_cancel_phase != &"idle", "cancel under outage"))
	button.pressed.emit()
	assert(await _wait(_idle, "outage cancellation settled"))
	assert(_ledger(15, 0, 0, 0))
	_pass("L", "Staged, sealed, active and paused recovery")

	site = await _plan(FIRST)
	_authorize(site)
	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "return wait cargo"))
	var dock := world.get_node("MainHub/ReservationPickupDock") as PrototypeDroneStorageDock
	dock.available = false
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(func() -> bool: return authority._i2c_cancel_phase == &"capacity_wait", "unavailable return destination"))
	await _frames(30)
	assert(_snap().cargo == 3 and _snap().accounted == 15)
	dock.available = true
	assert(await _wait(_idle, "retry return"))
	assert(_ledger(15, 0, 0, 0))
	# Same-world mixed missions and subsequent stock shortage.
	first = await _complete(FIRST)
	assert(_ledger(12, 3, 1, 0))
	var press: Node3D = await _complete(SECOND, PRESS)
	assert(_ledger(7, 8, 1, 1))
	var third: Node3D = await _complete(THIRD)
	assert(_ledger(4, 11, 2, 1))
	var history: Dictionary = authority.i2c_history_snapshot()
	var missions: Array = history.missions
	var n := missions.size()
	assert(n >= 3)
	var one: Dictionary = missions[n-3]
	var two: Dictionary = missions[n-2]
	var three: Dictionary = missions[n-1]
	assert(one.committed == 3 and two.committed == 5 and three.committed == 3 and one.generation != two.generation and two.generation != three.generation and one.generation != three.generation)
	assert(not authority.i2c_b_dispatch(driver, RefCounted.new(), &"queue", null, one.generation, &"queue", 0.0))
	# Clear one completed Storage by legitimate demolition, without refund.
	var id := first.get_instance_id()
	if not adapter.placement_mode_active:
		_action(&"toggle_placement_mode")
	if not adapter.demolition_mode_active:
		_action(&"demolish_selected")
	await _aim(first.global_position + Vector3(0, 0.5, 0))
	_click()
	await _frames(5)
	assert(authority._i2c_c_losses.has(id) and _ledger(4, 11, 1, 1), str(_snap()))
	# Destruction leaves a physical wreckage cache even when no cargo
	# was recovered. Rebuilding must not bypass that collision or erase
	# stocked salvage. Exercise the existing empty-wreckage player route.
	var demolished_receipt: Dictionary = authority._i2c_c_losses[id]
	var wreckage := demolished_receipt.cache.get_ref() as WorldSalvageCache
	assert(is_instance_valid(wreckage) and wreckage.global_position.is_equal_approx(FIRST) and demolished_receipt.cargo.is_empty() and wreckage.can_clear_safely())
	var rebuild_transform := Transform3D(Basis.IDENTITY, FIRST)
	assert(not authority._plan_geometry(rebuild_transform, null, STORAGE), "Wreckage must block rebuilding")
	assert(adapter.demolition_mode_active)
	var wreckage_id := wreckage.get_instance_id()
	await _aim(wreckage.global_position + Vector3(0, 0.25, 0))
	_click()
	assert(await _wait(func() -> bool: return not is_instance_id_valid(wreckage_id), "empty wreckage player cleanup"))
	await _frames(5)
	assert(authority._i2c_c_losses[id] == demolished_receipt and _ledger(4, 11, 1, 1), "Cleanup must preserve loss history and finite stock")
	assert(authority._plan_geometry(rebuild_transform, null, STORAGE), "Cleared footprint still blocked")
	print("U1A M/N subtrial: empty wreckage blocks rebuilding until ordinary demolition cleanup; loss ledger preserved PASS")
	_action(&"secondary_action")
	await _frames(4)
	first = await _complete(FIRST)
	assert(_ledger(1, 14, 2, 1))
	site = await _plan(Vector3(-7, 0, 3), STORAGE, 0)
	_authorize(site)
	assert(await _wait(func() -> bool: return authority.b_last_result == &"insufficient_stock", "real shortage"))
	assert(site.job.state == ConstructionJob.State.PLANNED and not authority._b_helper().has_claim() and stock.get_total_amount() == 1)
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(_idle, "shortage cancellation"))
	_pass("M", "Unavailable destination wait/retry and genuine depleted-stock denial")
	_pass("N", "Storage–Press–Storage sequence, exact mixed receipts and stale dispatch denial")

	var third_id := third.get_instance_id()
	inventory = third.get_node("InventoryComponent") as InventoryComponent
	assert(inventory.add_item(INGOT, 2) == 2)
	var health := third.get_node("BuildingHealthComponent") as BuildingHealthComponent
	health.take_damage(health.current_health)
	await _frames(8)
	assert(authority._i2c_c_losses.has(third_id))
	var loss: Dictionary = authority._i2c_c_losses[third_id]
	var cache := loss.cache.get_ref() as WorldSalvageCache
	assert(loss.cause == &"combat" and loss.cargo.get(INGOT, 0) == 2 and is_instance_valid(cache) and cache.inventory.get_amount(INGOT) == 2 and _ledger(1, 14, 1, 1))
	_pass("O", "Guarded demolition, real health depletion and exact cargo salvage without refund")

	var input := press.get_node("InputInventory") as InventoryComponent
	var output := press.get_node("OutputInventory") as InventoryComponent
	assert(input.add_item(INGOT, 2) == 2)
	assert(await _wait(func() -> bool: return output.get_amount(AMMO) >= 4, "Press production"))
	assert(press.get_node("BuildingRuntime").building_definition == PRESS)
	await _open(KEY_8, false)
	await _aim(SECOND)
	_click()
	assert(authority._original_site() == null and adapter.i2_last_result == &"press_requires_blueprint_mode_P", "Press normal-build denial: " + str({"result": adapter.i2_last_result, "site": authority._original_site(), "blueprint": adapter.blueprint_mode_active, "selected": adapter._get_selected_building_definition().building_id, "snapshot": _snap()}))
	assert(_ledger(1, 14, 1, 1) and not authority._quarantined)
	_pass("P", "Preserved Press production/direct denial and ordinary conveyor behavior")
	assert(passes == 16)
	print("ALL 16 U1A UNIVERSAL TIMED CONSTRUCTION TESTS PASSED")
