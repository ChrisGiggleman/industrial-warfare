extends "res://tests/p2b_craft_test.gd"

const EX := preload("res://data/buildings/test_extractor.tres")
const SM := preload("res://data/buildings/test_smelter.tres")
const TU := preload("res://data/buildings/prototype_defensive_turret.tres")

func _order(definition: BuildingDefinition, point: Vector3) -> ConstructionSite:
	await _open({EX: KEY_1, SM: KEY_4, TU: KEY_9}[definition], true)
	assert(adapter._get_selected_building_definition() == definition and authority.p3_fixture())
	var placement := Transform3D(Basis.IDENTITY, point)
	var site := adapter._create_blueprint_site(definition, placement)
	assert(is_instance_valid(site), str([adapter.i2_last_result, authority.mission_spec(definition), authority._plan_geometry(placement, null, definition), adapter._blueprint_placement_clear(definition, placement)]))
	await _frames(5)
	_authorize(site)
	_action(&"toggle_placement_mode")
	assert(await _wait(func() -> bool: return driver._intent.is_empty(), "authorization", 60))
	return site

func _physics_process(_delta: float) -> void:
	if not is_instance_valid(authority) or not is_instance_valid(world) or world.is_queued_for_deletion():
		return
	if authority._quarantined:
		push_error(str([_snap(), driver.last_result, authority._i2c_cancel_phase, authority._c2_phase]))
		get_tree().quit(2)
	if ledger.mixed != null:
		assert(ledger.valid_ledger())
		var worker := authority._c_worker()
		var record := ledger.mixed
		var ore := stock.get_amount(ORE) + ledger.committed_ore + 2 * ledger.crafted
		if worker.cargo_item() == ORE:
			ore += worker.cargo_amount()
		if is_instance_valid(record._stage):
			ore += record._stage.get_amount(ORE)
		if record.phase == &"sealed":
			ore += int(record._receipt.amount)
		assert(ore == ledger._received_ore)
		var ingots := stock.get_amount(INGOT) + authority._c_stage().physical_amount()
		if worker.cargo_item() == INGOT:
			ingots += worker.cargo_amount()
		var escrow := authority._a_escrow().snapshot()
		ingots += int(escrow.sealed_amount) + int(escrow.committed_amount)
		assert(ingots == ledger._i2c_base_stock, str([ingots, ledger._i2c_base_stock, _snap()]))
		for item in [ORE, INGOT]:
			assert(stock.get_reserved_amount(item) <= stock.get_amount(item))
		if ledger.mixed.phase not in [&"sealed", &"committed", &"refunding", &"empty", &"returned"]:
			assert(authority._job.get_progress() == 0 and authority._i2b2_b_token == null)

func _finish_order(site: ConstructionSite, amount: int) -> bool:
	var record := ledger.mixed
	var job := site.job
	var before := stock.get_mutation_revision()
	assert(record != null and record.phase == &"claimed", str(_snap()))
	assert(stock.get_reserved_amount(ORE) == 2 and stock.get_reserved_amount(INGOT) == amount)
	assert(not stock.consume_drone_stock_claim(record._claim, ORE, 2))
	assert(not stock.release_drone_stock(record._claim))
	assert(not stock.consume_drone_stock_claim(ledger._claim_token, INGOT, amount))
	assert(not driver.request_intent(adapter, site, &"authorize"))
	assert(not ledger.reserve_original(authority, site, ConstructionJob.new(), RefCounted.new(), INGOT, amount))
	assert(not record.step(authority, ledger, authority._c_controller(), false, 0.1))
	assert(ledger.receive_ore(actor, before - 1) == 0)
	assert(await _wait(func() -> bool: return record.phase == &"cargo", "ore cargo", 300))
	assert(stock.get_reserved_amount(INGOT) == amount and stock.get_mutation_revision() == before + 1)
	assert(authority._c_worker().cargo_item() == ORE and authority._c_worker().cargo_amount() == 2)
	assert(await _wait(func() -> bool: return record.phase == &"staged", "ore stage", 400))
	assert(not record._stage.remove_item(ORE, 2) and not record._unstage())
	assert(record.seal(ledger, RefCounted.new()).is_empty())
	assert(record._stage.get_amount(ORE) == 2 and stock.get_reserved_amount(INGOT) == amount)
	assert(not authority._c_controller().i2b_debit_at_pickup(authority._c_worker(), RefCounted.new(), INGOT, amount))
	assert(await _wait(func() -> bool: return authority._c_controller().phase == &"cargo_held", "ingot cargo", 600))
	assert(authority._c_worker().cargo_item() == INGOT and authority._c_worker().cargo_amount() == amount)
	assert(stock.get_mutation_revision() == before + 2 and stock.get_reserved_amount(INGOT) == 0)
	assert(await _wait(func() -> bool: return record.phase == &"sealed", "full escrow", 700))
	assert(record._stage.get_total_amount() == 0 and record._receipt.job == job)
	assert(not record.commit(ledger, record._receipt))
	if amount == 4:
		assert(await _wait(func() -> bool: return _snap().elapsed > 0, "powered work"))
		generator.pressed.emit()
		await _frames(12)
		var elapsed: float = _snap().elapsed
		await _frames(15)
		assert(_snap().elapsed == elapsed and _snap().grant == 0)
		generator.pressed.emit()
		assert(await _wait(func() -> bool: return _snap().elapsed > elapsed, "restored work"))
	assert(await _wait(_idle, "mixed completion"))
	assert(job.is_complete() and ledger.mixed == null and record.phase == &"committed")
	assert(not record.commit(ledger, record._receipt) and not record.step(authority, ledger, authority._c_controller(), false, 0.01))
	assert(stock.get_mutation_revision() == before + 2 and authority.i2c_history_snapshot().valid)
	return true

func _bills() -> bool:
	assert(await _fresh())
	assert(authority.mission_spec(EX.duplicate(true)).is_empty())
	var ore_line := EX.construction_materials[0]
	var original := ore_line.amount
	ore_line.amount = 0
	assert(authority.mission_spec(EX).is_empty())
	ore_line.amount = original
	assert(stock.get_mutation_revision() == 1 and ledger.valid_ledger())
	_supply(6)
	assert(await _finish_order(await _order(EX, Vector3(-2, 0, 3.5)), 3))
	assert(stock.get_amount(ORE) == 4 and stock.get_amount(INGOT) == 12)
	_pass("M01", "Extractor sequential custody and single terminal consumption")
	assert(await _finish_order(await _order(SM, Vector3(-4.5, 0, 0.5)), 4))
	assert(stock.get_amount(ORE) == 2 and stock.get_amount(INGOT) == 8)
	_pass("M02", "Smelter bill with independent claims and staging")
	assert(await _finish_order(await _order(TU, Vector3(-4, 0, 6)), 6))
	assert(stock.get_amount(ORE) == 0 and stock.get_amount(INGOT) == 2 and ledger.committed_ore == 6)
	_pass("M03", "Turret bill, three generations and exact aggregate consumption")
	var receipt: Node3D = authority._i2c_retired_history.back().building.get_ref()
	var id := receipt.get_instance_id()
	var health := receipt.get_node("BuildingHealthComponent") as BuildingHealthComponent
	health.take_damage(health.max_health)
	await _frames(5)
	assert(not is_instance_valid(receipt) and authority._i2c_c_losses.has(id))
	var loss: Dictionary = authority._i2c_c_losses[id]
	assert(loss.cargo.is_empty() and loss.credited.is_empty() and loss.commit.sealed.ore.amount == 2)
	assert(authority.i2c_history_snapshot().valid and ledger.committed_ore == 6 and stock.get_total_amount() == 2)
	_pass("M04", "combat loss retires the inert receipt without refunding construction")
	return passes == 4

func _reject(definition: BuildingDefinition, point: Vector3) -> bool:
	var revision := stock.get_mutation_revision()
	var site := await _order(definition, point)
	assert(site.job.state == ConstructionJob.State.PLANNED and authority.b_last_result == &"insufficient_stock")
	assert(ledger.mixed == null and stock._drone_stock_claims.is_empty() and ledger.valid_ledger())
	assert(adapter._cancel_blueprint_site(site) and await _wait(_idle, "denied retirement"))
	return revision == stock.get_mutation_revision()

func _cancel_at(check: Callable, label: String, full := false) -> bool:
	var site := await _order(EX, Vector3(-2, 0, 3.5))
	var record := ledger.mixed
	if label == "ore loaded":
		_tap(KEY_C)
		await get_tree().physics_frame
		assert(craft.batch == null and stock.get_reserved_amount(ORE) == 2)
	assert(record != null and await _wait(check, label))
	if full:
		assert(stock.get_total_amount() == 35 and ledger.ore_space() == 0)
		_transfer()
		assert(actor.carried == 2)
		_tap(KEY_C)
		assert(await _wait(func() -> bool: return ledger.crafted == 1, "concurrent batch", 450))
		assert(ledger.ore_space() == 1)
		_transfer()
		assert(actor.carried == 1 and ledger.ore_space() == 0)
	assert(adapter._cancel_blueprint_site(site))
	assert(not adapter._cancel_blueprint_site(site))
	assert(await _wait(_idle, label + " return"))
	assert(ledger.mixed == null and not ledger.has_claim() and ledger.valid_ledger())
	assert(stock._drone_return_claims.is_empty() and stock._drone_stock_claims.is_empty())
	assert(authority._c_worker().cargo_amount() == 0 and ledger.committed_ore == 0)
	return stock.get_amount(ORE) == (24 if full else 2) and stock.get_amount(INGOT) == (16 if full else 15)

func _cancel_matrix() -> bool:
	assert(await _fresh())
	assert(await _reject(EX, Vector3(-2, 0, 3.5)))
	_supply(2)
	assert(await _cancel_at(func() -> bool: return ledger.mixed.phase == &"claimed", "before pickup"))
	_pass("K01", "ore shortfall and cancellation with both materials reserved")
	assert(await _cancel_at(func() -> bool: return ledger.mixed.phase == &"cargo", "ore loaded"))
	_pass("K02", "loaded first trip returns physically")
	assert(await _cancel_at(func() -> bool: return ledger.mixed.phase == &"staged", "partial stage"))
	_pass("K03", "partial stage retrieved with second reservation intact")
	assert(await _cancel_at(func() -> bool: return authority._c_controller().phase == &"pickup_outbound", "second pickup"))
	_pass("K04", "second pickup interrupted before debit")
	assert(await _cancel_at(func() -> bool: return authority._c_controller().phase == &"delivery_outbound", "second loaded"))
	_pass("K05", "loaded second trip and staged first load both returned")
	assert(await _cancel_at(func() -> bool: return authority._c_controller().phase == &"staged_hold", "fully delivered"))
	_pass("K06", "fully staged cancellation")
	for k in 3:
		_supply(8)
	_supply(1)
	assert(actor.carried == 2 and stock.get_total_amount() == 40)
	assert(await _cancel_at(func() -> bool: return _snap().elapsed > 0, "powered cancellation", true))
	_pass("K07", "full Hub, protected deposits, attended craft, escrow and powered return")
	assert(await _fresh())
	_supply(4)
	var site := await _order(EX, Vector3(-2, 0, 3.5))
	_tap(KEY_C)
	await get_tree().physics_frame
	assert(stock.get_reserved_amount(ORE) == 4 and stock.get_amount(ORE) == 4)
	assert(await _wait(func() -> bool: return ledger.mixed.phase == &"cargo", "concurrent pickup"))
	assert(stock.get_reserved_amount(ORE) == 2 and stock.get_amount(ORE) == 2 and craft.batch != null)
	assert(adapter._cancel_blueprint_site(site) and await _wait(_idle, "independent return"))
	assert(await _wait(_finished, "independent craft"))
	assert(ledger.crafted == 1 and stock.get_amount(ORE) == 2 and stock.get_amount(INGOT) == 16)
	_pass("K08", "concurrent crafting and construction own disjoint ore claims")
	return passes == 8

func _economic() -> bool:
	assert(await _recovery())
	assert(await _reject(SM, Vector3(-6.5, 0, 1.5)))
	_pass("R04", "ingot shortage leaves exact recovered stock untouched")
	assert(await _finish_order(await _order(EX, Vector3(-7, 0, 1.5)), 3))
	assert(stock.get_total_amount() == 0 and ledger.crafted == 3 and actor.carried == 0)
	_pass("R05", "unassisted recovery funds exact Extractor bill")
	assert(await _reject(TU, Vector3(-2, 0, 1)))
	_pass("R06", "both materials short without partial reservations")
	return passes == 6

func _run() -> void:
	get_tree().create_timer(320).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == ENTRY)
	var ok := false
	if scene_file_path.ends_with("p3_bills.tscn"):
		ok = await _bills()
	elif scene_file_path.ends_with("p3_cancel.tscn"):
		ok = await _cancel_matrix()
	else:
		ok = await _economic()
	if ok:
		print("P3 VERIFIED ", passes)
	get_tree().quit(0 if ok else 1)
