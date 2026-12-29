extends "res://tests/belt_checks.gd"

# Exercise the service before automatic queue policy is installed. Freeze
# only plan selection, never the ordinary driver, physics, power or drones.
const SITE_FIRST := Vector3(-1.5, 0, 1.5)
const SITE_SECOND := Vector3(-4, 0, 1)
const SITE_THIRD := Vector3(-3, 0, 1)
var book: RefCounted

func _intent_plan(definition: BuildingDefinition, point: Vector3, turns := 0) -> Dictionary:
	var pose := Transform3D(Basis(Vector3.UP, turns * PI / 2), point)
	assert(plans.place(definition, pose, {"kind": "auto"}, false) == &"planned", str([point, plans.preview_hint]))
	var p: Dictionary = plans.pending.back()
	p.key = RefCounted.new()
	p.order = p.id
	return p

func _reserve(p: Dictionary) -> void:
	p.authorized = true
	assert(book.reserve(ledger, p))
	assert(ledger.valid_ledger())

func _drop(p: Dictionary) -> void:
	assert(book.cancel(ledger, p.key))
	assert(not book.cancel(ledger, p.key))
	plans.pending.erase(p)
	p.marker.queue_free()

func _alone() -> void:
	assert(await _fresh())
	book = ledger.freight
	plans.set_physics_process(false)
	await get_tree().physics_frame

func _blocker() -> void:
	assert(await _fresh())
	var first := _intent_plan(PRESS, SITE_FIRST)
	first.authorized = true
	assert(await _wait(func() -> bool: return _snap().elapsed > 0.15, "active", 900))
	var original: ConstructionJob = authority._job
	plans.set_physics_process(false)
	var second := _intent_plan(BELT, SITE_SECOND, 3)
	var third := _intent_plan(BELT, SITE_THIRD, 3)
	book = ledger.freight
	assert(not book.reserve(ledger, second))
	_reserve(second)
	_reserve(third)
	assert(not book.reserve(ledger, third) and stock.get_reserved_amount(INGOT) == 2 and stock.get_unreserved_amount(INGOT) == 8)
	_pass("K01", "exclusive independent bills and unauthorized or duplicate rejection")
	assert(await _wait(func() -> bool: return book.ready(second.key), "B arrival", 420))
	var worker := authority._c_worker()
	assert(worker.global_position.is_equal_approx(SITE_SECOND + Vector3.UP * 2) and worker.cargo_amount() == 0)
	var remaining: RefCounted = book.records[third.key].lots[INGOT].token
	var elapsed: float = _snap().elapsed
	_drop(second)
	assert(book.away(INGOT) == 1 and stock.get_amount(INGOT) == 9 and stock.has_drone_stock_claim(remaining, INGOT, 1))
	assert(authority._job == original and original.state == ConstructionJob.State.CONSTRUCTING)
	_pass("K02", "A working B cancelled at real deposit C claim survives")
	var replacement := _intent_plan(BELT, SITE_SECOND, 3)
	assert(not book.ready(replacement.key) and replacement.key != second.key)
	assert(await _wait(func() -> bool: return book.mission.get("phase") == "refund", "return pickup", 420))
	assert(worker.global_position.is_equal_approx(SITE_SECOND + Vector3.UP * 2) and worker.cargo_amount() == 1)
	assert(await _wait(func() -> bool: return stock.get_amount(INGOT) == 10, "return dock", 300))
	assert(worker.global_position.is_equal_approx(ledger._dock_ref.get_ref().global_position) and worker.cargo_amount() == 0)
	assert(_snap().elapsed > elapsed and authority._job == original and stock.has_drone_stock_claim(remaining, INGOT, 1))
	_pass("K03", "physical recovery during unrelated work and replacement isolation")
	assert(await _wait(func() -> bool: return book.ready(third.key) and book.mission.is_empty(), "third"))
	assert(await _wait(_idle, "first retired"))
	assert(_at(PRESS, SITE_FIRST) != null and book.ready(third.key) and stock.get_amount(INGOT) + book.away(INGOT) + _snap().committed == 15)
	_pass("K04", "scoped paid retirement with independent deposit intact")
	plans._submit(third)
	assert(book.bind(third, authority._original_site(), authority._guard_token))
	await _frames(5)
	assert(await _wait(func() -> bool: return _unit(SITE_THIRD) != null and _idle(), "adopt"))
	assert(book.records.is_empty() and stock.get_amount(INGOT) == 9 and _snap().committed == 6)
	_pass("K05", "same location escrow handoff consumes once without another pickup")

func _returns_gate() -> void:
	await _alone()
	_supply(2)
	var p := _intent_plan(EX, MINE, 3)
	_reserve(p)
	assert(stock.get_reserved_amount(INGOT) == 3 and stock.get_reserved_amount(ORE) == 2)
	_drop(p)
	assert(stock._drone_stock_claims.is_empty() and stock.get_total_amount() == 17)
	_pass("K06", "complete mixed reservation released once before departure")
	p = _intent_plan(EX, MINE, 3)
	_reserve(p)
	assert(await _wait(func() -> bool: return book.records[p.key].lots[ORE].state == "stage", "ore deposited"))
	assert(stock.get_reserved_amount(INGOT) == 3 and stock.get_amount(ORE) == 0)
	plans.pending.erase(p)
	p.marker.queue_free()
	assert(await _wait(func() -> bool: return book.records.is_empty(), "orphan recovery"))
	assert(stock.get_amount(ORE) == 2 and stock.get_amount(INGOT) == 15 and book.mission.is_empty())
	_pass("K07", "retired destination recovers partial mixed load and releases remainder")
	p = _intent_plan(BELT, SITE_SECOND, 3)
	_reserve(p)
	assert(await _wait(func() -> bool: return book.mission.get("phase") == "deliver", "airborne"))
	var token: RefCounted = book.mission.token
	_drop(p)
	assert(book.mission.token != token and not stock.consume_drone_stock_claim(token, INGOT, 1))
	assert(await _wait(func() -> bool: return book.records.is_empty(), "airborne return"))
	assert(stock.get_total_amount() == 17 and not stock.consume_drone_return_claim(token, INGOT, 1))
	_pass("K08", "stale delivery and credit denied after loaded cancellation")
	p = _intent_plan(BELT, SITE_THIRD, 3)
	_reserve(p)
	assert(await _wait(func() -> bool: return book.ready(p.key), "full stage"))
	_drop(p)
	# Isolated full-Hub fixture. Fill remaining real slots and then
	# free one through the normal two-ore crafting exchange.
	ledger._writing_ingots = true
	assert(stock.add_item(INGOT, 24) == 24)
	ledger._writing_ingots = false
	ledger._expected_revision += 1
	ledger._ingot_transactions += 1
	ledger._expected_stock += 24
	ledger._i2c_base_stock += 24
	ledger.received_ingots += 24
	assert(await _wait(func() -> bool: return book.waiting != "", "full dock"))
	await _frames(20)
	assert(stock.get_total_amount() == 40 and authority._c_worker().cargo_amount() == 1)
	_tap(KEY_C)
	assert(await _wait(func() -> bool: return book.records.is_empty(), "capacity freed", 900))
	assert(stock.get_amount(INGOT) == 40 and stock.get_amount(ORE) == 0 and ledger.crafted == 1 and book.mission.is_empty())
	_pass("K09", "full Hub retains physical cargo until crafting frees one slot")

func _run() -> void:
	get_tree().create_timer(150).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	await _blocker()
	await _returns_gate()
	assert(passes == 9)
	world.queue_free()
	await _frames(5)
	print("CUSTODY VERIFIED ", passes)
	get_tree().quit()
