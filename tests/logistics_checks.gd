extends "res://tests/belt_checks.gd"

const FACTORY := Vector3(1.5, 0, 1.5)
const ROW := [Vector3(-4,0,1), Vector3(-3,0,1), Vector3(-2,0,1), Vector3(-1,0,1)]
var freight: RefCounted
var elapsed_before := 0.0

func _orders() -> void:
	assert(await _fresh())
	get_window().grab_focus()
	freight = ledger.freight
	await _open(KEY_8, true)
	assert(await _put(FACTORY))
	await _open(KEY_5, true, 3)
	for point: Vector3 in ROW:
		assert(await _put(point))
	assert(plans.pending.size() == 5 and stock.get_amount(INGOT) == 15)
	_key(KEY_E, true)
	assert(await _wait(func() -> bool: return stock.get_reserved_amount(INGOT) == 9, "five bills", 120))
	assert(stock.get_unreserved_amount(INGOT) == 6 and freight.claims() == 4)
	var keys := []
	for p in plans.pending:
		keys.append(p.key)
		assert(not freight.reserve(ledger, p))
	_pass("L01", "bulk authorization locks complete bills once against fifteen physical ingots")
	var worker := authority._c_worker()
	# The first extra belt is now supplied before work. Keep the original
	# in-work loaded flight and arrival assertions on the next belt.
	assert(await _wait(func() -> bool: return freight.ready(keys[0]) and freight.mission.get("phase") == "deliver", "overlap"))
	assert(worker.cargo_amount() == 1 and worker.cargo_item() == INGOT and _snap().elapsed > 0)
	var token: RefCounted = authority._guard_token
	var from_dock := worker.global_position
	assert(await _wait(func() -> bool: return freight.ready(keys[1]), "C"))
	assert(worker.global_position.is_equal_approx(ROW[1] + Vector3.UP * 2) and from_dock.distance_to(worker.global_position) > 1 and worker.cargo_amount() == 0)
	assert(authority._guard_token == token and authority._job.state == ConstructionJob.State.CONSTRUCTING)
	_pass("L02", "another destination physically receives cargo during active work")
	assert(freight.ready(keys[0]) and _snap().accounted == 15 and _snap().stage == 2)
	assert(started.size() == 1 and authority._guard_token == token and _snap().elapsed < 18)
	print("TWO SUPPLIED ", _snap().elapsed, " Hub ", stock.get_amount(INGOT))
	_pass("L03", "two independently staged orders with a single active builder")
	elapsed_before = _snap().elapsed
	await _cancel_plan(ROW[0])
	assert(freight.records[keys[0]].cancelled and freight.ready(keys[1]))
	assert(await _wait(func() -> bool: return freight.mission.get("phase") == "refund", "recovery"))
	assert(worker.cargo_amount() == 1 and worker.global_position.is_equal_approx(ROW[0] + Vector3.UP * 2))
	var before := stock.get_amount(INGOT)
	assert(await _wait(func() -> bool: return stock.get_amount(INGOT) == before + 1, "physical credit"))
	assert(worker.global_position.is_equal_approx(ledger._dock_ref.get_ref().global_position))
	assert(_snap().elapsed > elapsed_before and authority._guard_token == token and freight.ready(keys[1]))
	_pass("L04", "cancel supplied order and recover physically while work advances")
	assert(await _wait(func() -> bool: return plans.pending.is_empty() and _idle(), "row", 4200))
	assert(_at(PRESS, FACTORY) != null and _unit(ROW[0]) == null and _joined(ROW[1], ROW[2]) and _joined(ROW[2], ROW[3]))
	assert(stock.get_amount(INGOT) == 7 and _snap().committed == 8 and _snap().accounted == 15)
	assert(freight.records.is_empty() and freight.assigned.is_empty() and freight.mission.is_empty() and worker.cargo_amount() == 0)
	assert(stock._drone_stock_claims.is_empty() and stock._drone_return_claims.is_empty() and started.size() == 4)
	_pass("L05", "four paid retirements with seven left and no orphan claims cargo or deposits")
	assert(_unit(ROW[1]).get_node("CargoInventory").add_item(ORE, 1) == 1)
	assert(await _wait(func() -> bool: return _unit(ROW[3]).get_node("CargoInventory").get_amount(ORE) == 1, "transport", 300))
	_pass("L06", "paid conveyors move physical cargo after overlapping construction")

func _priority() -> void:
	assert(await _fresh())
	freight = ledger.freight
	await _open(KEY_1, true, 3)
	assert(await _put(MINE))
	await _open(KEY_3, true)
	assert(await _put(C))
	await _add(ROW[0], 3)
	await _add(ROW[1], 3)
	_target(MINE)
	_key(KEY_E)
	_target(C)
	_key(KEY_E)
	assert(await _wait(func() -> bool: return _snap().elapsed > 0.1, "storage"))
	assert(authority._original_site().target_definition == STORAGE and freight.records.is_empty())
	_pass("L07", "unfunded mixed job bypassed and unauthorized neighbors excluded")
	_target(ROW[1])
	_key(KEY_E)
	_target(ROW[0])
	_key(KEY_E)
	assert(await _wait(func() -> bool: return freight.mission.get("phase") == "deliver", "priority"))
	assert(freight.mission.record.identity.pose.origin == ROW[1])
	await _cancel_plan(ROW[0])
	assert(stock.get_reserved_amount(INGOT) == 0)
	_pass("L08", "authorization order beats placement and unpicked cancellation releases once")
	generator.pressed.emit()
	await _frames(5)
	var frozen := authority._c_worker().global_position
	var elapsed: float = _snap().elapsed
	await _frames(40)
	assert(frozen == authority._c_worker().global_position and _snap().elapsed == elapsed)
	await _cancel_plan(ROW[1])
	assert(authority._c_worker().cargo_amount() == 1 and stock.get_amount(INGOT) == 11)
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return freight.records.is_empty() and _snap().elapsed > elapsed, "power"))
	assert(stock.get_amount(INGOT) == 12)
	_pass("L09", "power restoration resumes construction and returns cancelled airborne load")
	_action(&"toggle_placement_mode")
	_supply(2)
	assert(await _wait(func() -> bool: return freight.records.has(plans.pending[0].key), "late ore", 180))
	assert(stock.get_reserved_amount(INGOT) == 3)
	assert(await _wait(func() -> bool: return freight.ready(plans.pending[0].key), "mixed stage", 1200))
	assert(stock.get_amount(ORE) == 0 and freight.away(ORE) == 2)
	assert(await _wait(func() -> bool: return _idle() and plans.pending.is_empty(), "mixed completion", 2400))
	assert(_at(EX,MINE) != null and _at(STORAGE,C) != null and ledger.committed_ore == 2 and stock.get_amount(INGOT) == 9)
	_pass("L10", "oldest blocked order recovers with two real trips and one mixed commitment")

func _late_flight() -> void:
	assert(await _fresh())
	freight = ledger.freight
	await _open(KEY_3, false)
	assert(await _put(C))
	assert(await _wait(func() -> bool: return _snap().elapsed > 8.8, "late dispatch"))
	await _add(INSIDE, 3, false)
	assert(await _wait(func() -> bool: return _at(STORAGE,C) != null, "settlement"))
	var worker := authority._c_worker()
	assert(worker.cargo_amount() == 1 and freight.flying(worker))
	var flight: RefCounted = freight.mission.token
	var position_before := worker.global_position
	assert(await _wait(func() -> bool: return authority._job == null, "builder home", 300))
	assert(worker.cargo_amount() == 1 and worker.global_position.distance_to(position_before) > 1 and freight.mission.token == flight)
	_pass("L11", "live cargo and flight identity survive unrelated settlement and builder return")
	assert(await _wait(func() -> bool: return _unit(INSIDE) != null and _idle(), "late build"))
	assert(stock.get_amount(INGOT) == 11 and _snap().committed == 4)
	_pass("L12", "delivery continues after rearm and settles exactly once")

func _interrupt() -> void:
	assert(await _fresh())
	freight = ledger.freight
	await _open(KEY_3, false)
	assert(await _put(C))
	await _add(ROW[0], 3, false)
	await _add(INSIDE, 3, false)
	assert(await _wait(func() -> bool: return freight.mission.get("phase") == "deliver" and freight.mission.record.identity.pose.origin == INSIDE, "second flight"))
	var invalid: Dictionary = plans.pending.back()
	var key: RefCounted = invalid.key
	invalid.marker.queue_free()
	assert(await _wait(func() -> bool: return freight.mission.get("phase") == "refund", "invalidated", 60))
	assert(not freight.cancel(ledger, key))
	_target(C)
	_key(KEY_X)
	assert(await _wait(func() -> bool: return _idle() and plans.pending.is_empty() and _unit(ROW[0]) != null, "active cancellation"))
	assert(_at(STORAGE,C) == null and _unit(INSIDE) == null and stock.get_amount(INGOT) == 14 and _snap().committed == 1)
	assert(freight.records.is_empty() and freight.mission.is_empty() and ledger.valid_ledger())
	_pass("L13", "destination loss and active cancellation preserve the other paid site")

func _promotion_cancel() -> void:
	assert(await _fresh())
	freight = ledger.freight
	await _open(KEY_3, false)
	assert(await _put(C))
	await _add(ROW[0], 3, false)
	assert(await _wait(func() -> bool: return not freight.assigned.is_empty(), "handoff"))
	var site := authority._original_site()
	assert(site.job.state == ConstructionJob.State.PLANNED and not ledger.has_claim())
	assert(driver.request_intent(adapter, site, &"cancel"))
	assert(await _wait(func() -> bool: return freight.mission.get("phase") == "refund", "handoff recovery"))
	assert(authority._c_worker().cargo_amount() == 1 and stock.get_amount(INGOT) == 11)
	assert(await _wait(func() -> bool: return _idle() and freight.records.is_empty() and freight.mission.is_empty(), "clear"))
	assert(stock.get_amount(INGOT) == 12 and _unit(ROW[0]) == null and freight.assigned.is_empty())
	_pass("L14", "cancel at exact promotion boundary before queue admission recovers the deposit")

func _run() -> void:
	get_tree().create_timer(260).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	await _orders()
	await _priority()
	await _late_flight()
	await _interrupt()
	await _promotion_cancel()
	assert(passes == 14)
	world.queue_free()
	await _frames(5)
	print("LOGISTICS VERIFIED ", passes)
	get_tree().quit()
