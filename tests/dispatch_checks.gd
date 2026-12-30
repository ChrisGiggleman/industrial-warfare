extends "res://tests/belt_checks.gd"

const PRESS_POINT := Vector3(1.5, 0, 1.5)
const LINE_X := [-4, -3, -2, -1]

func _balance(total: int, reserved: int) -> void:
	var available := total - reserved
	assert(stock.get_amount(INGOT) == total and stock.get_reserved_amount(INGOT) == reserved)
	assert(stock.get_unreserved_amount(INGOT) == available)
	var text: String = driver._label.text
	assert(driver._label.is_visible_in_tree() and text.contains("Hub ingots: %d | Reserved: %d | Free: %d" % [total, reserved, available]), text)
	var readout: Label = world.get_node("Commander/Display/Readout")
	assert(readout.text.contains("%d ingots (%d free)" % [total, available]), readout.text)
	assert(_snap().accounted == 15 and ledger.valid_ledger())

func _clean_end() -> bool:
	var f := ledger.freight
	return _idle() and plans.pending.is_empty() and f.mission.is_empty() and f.records.is_empty() and f.assigned.is_empty()

func _early_delivery() -> void:
	assert(await _fresh())
	get_window().grab_focus()
	await _open(KEY_8, true)
	assert(await _put(PRESS_POINT))
	await _open(KEY_5, true, 3)
	for x in LINE_X:
		assert(await _put(Vector3(x, 0, 1)))
	var second: Dictionary = plans.pending[1]
	var book := ledger.freight
	var drone := authority._c_worker()
	var builder := authority._c2_worker()
	var home := drone.global_position
	var bay := builder.global_position
	_key(KEY_E, true)
	assert(await _wait(func() -> bool: return stock.get_reserved_amount(INGOT) == 9, "bills", 120))
	await _frames(2)
	_balance(15, 9)
	_pass("V01", "both HUD readouts distinguish total fifteen reserved nine and free six")
	assert(await _wait(func() -> bool: return _snap().stage == 5, "Press deposit"))
	assert(drone.global_position.is_equal_approx(PRESS_POINT + Vector3.UP * 2) and drone.cargo_amount() == 0)
	assert(book.mission.is_empty() and authority._i2b2_b_token == null)
	assert(await _wait(func() -> bool: return _snap().sealed == 5, "guarded release"))
	var released := Engine.get_physics_frames()
	assert(drone.global_position.is_equal_approx(home) and book.mission.is_empty())
	assert(await _wait(func() -> bool: return book.mission.get("phase") == "collect", "release", 12))
	assert(Engine.get_physics_frames() - released <= 6 and drone.global_position.distance_to(home) > 0.1)
	assert(book.mission.key == second.key and authority._i2b2_b_token == null and _snap().elapsed == 0)
	_pass("V02", "first free quantum launches next pickup before builder assignment")
	assert(await _wait(func() -> bool: return book.ready(second.key), "early deposit"))
	assert(builder.global_position.distance_to(bay) > 0.5 and _snap().builder == &"outbound" and _snap().elapsed == 0)
	assert(drone.global_position.is_equal_approx(second.pose.origin + Vector3.UP * 2) and drone.cargo_amount() == 0)
	_pass("V03", "physical belt deposit while builder is still outbound")
	assert(await _wait(func() -> bool: return _snap().elapsed >= 10, "ten seconds"))
	assert(book.ready(second.key) and book.ready(plans.pending[1].key))
	var ticket: RefCounted = book.records[second.key].lots[INGOT].token
	await _cancel_plan(second.pose.origin)
	assert(not book.cancel(ledger, second.key) and not stock.consume_drone_stock_claim(ticket, INGOT, 1))
	assert(await _wait(func() -> bool: return book.mission.get("phase") == "refund", "recovery"))
	assert(drone.cargo_amount() == 1 and drone.global_position.is_equal_approx(second.pose.origin + Vector3.UP * 2))
	_balance(6, 0)
	assert(await _wait(func() -> bool: return stock.get_amount(INGOT) == 7, "return"))
	await _frames(2)
	_balance(7, 0)
	assert(_snap().elapsed > 10 and authority._job.state == ConstructionJob.State.CONSTRUCTING)
	_pass("V04", "real recovery updates physical and free ingots once during work")
	assert(await _wait(func() -> bool: return book.mission.is_empty(), "carrier home"))
	assert(book.claims() == 0 and book.away(INGOT) == 3 and drone.global_position.is_equal_approx(home))
	_pass("V05", "idle carrier has no eligible remaining freight")
	_action(&"toggle_placement_mode")
	assert(await _wait(_clean_end, "final", 3200))
	await _frames(12)
	_balance(7, 0)
	assert(_snap().committed == 8 and _snap().sealed == 0 and _snap().stage == 0 and _snap().cargo == 0)
	assert(stock._drone_stock_claims.is_empty() and stock._drone_return_claims.is_empty() and ledger.mixed == null)
	assert(_at(PRESS, PRESS_POINT) != null and started.size() == 4 and _unit(second.pose.origin) == null)
	assert(authority.i2c_history_snapshot().valid and authority._guard_token == null and authority._i2b2_b_token == null)
	_pass("V06", "settled seven physical seven free eight committed with no orphan custody")

func _power_return() -> void:
	assert(await _fresh())
	await _open(KEY_8, true)
	assert(await _put(PRESS_POINT))
	_key(KEY_E, true)
	assert(await _wait(func() -> bool: return _snap().elapsed > 0.5, "press work"))
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return _snap().builder == &"i2c_parked", "power park"))
	var book := ledger.freight
	var drone := authority._c_worker()
	var home := drone.global_position
	await _add(A, 3, false)
	await _frames(18)
	assert(book.mission.is_empty() and drone.global_position.is_equal_approx(home) and not _snap().generator)
	var paused: float = _snap().elapsed
	generator.pressed.emit()
	assert(await _wait(func() -> bool: return book.mission.get("phase") == "deliver", "resume pickup", 100))
	assert(authority._i2c_open and _snap().elapsed == paused and drone.cargo_amount() == 1 and _snap().generator)
	assert(await _wait(func() -> bool: return book.ready(plans.pending[0].key), "resume supply"))
	assert(_snap().elapsed == paused and _snap().builder == &"i2c_resume_outbound")
	_pass("V07", "outage prevents ineligible dispatch and restored coverage supplies during builder power pause")
	assert(await _wait(func() -> bool: return _snap().completion == &"returning", "return"))
	await _add(B, 2, false)
	assert(await _wait(func() -> bool: return book.mission.get("phase") == "deliver", "return launch", 100))
	assert(_snap().completion == &"returning" and drone.cargo_amount() == 1)
	assert(await _wait(_clean_end, "line"))
	assert(_joined(A,B) and _snap().committed == 7)
	_pass("V08", "new order departs during builder return and both supplied belts connect")

func _run() -> void:
	get_tree().create_timer(185).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	await _early_delivery()
	await _power_return()
	assert(passes == 8)
	world.queue_free()
	await _frames(5)
	print("DISPATCH VERIFIED ", passes)
	get_tree().quit()
