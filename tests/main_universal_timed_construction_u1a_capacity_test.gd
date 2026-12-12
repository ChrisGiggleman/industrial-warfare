extends "res://tests/main_universal_timed_construction_u1a_test.gd"

# Disposable actual-capacity worlds; external stock is not gameplay supply.
func _capacity_trial(phase: StringName) -> void:
	await _setup()
	var site: ConstructionSite = await _plan(FIRST)
	_authorize(site)
	assert(await _wait(func() -> bool: return authority._c_controller().phase == phase, "physical custody " + str(phase)))
	var helper := authority._b_helper()
	var generation := authority._guard_token
	var original_job := site.job
	assert(stock.get_total_amount() == 12 and _snap().accounted == 15)
	assert(not bool(driver.call("request_u1a_capacity_fixture", adapter, site, &"cancel_capacity_fill")))
	assert(bool(driver.call("request_u1a_capacity_fixture", self, site, &"cancel_capacity_fill")))
	assert(not bool(driver.call("request_u1a_capacity_fixture", self, site, &"cancel_capacity_fill")))
	assert(await _wait(func() -> bool: return helper._d_aux_added, "audited fill"))
	assert(helper.valid_ledger() and helper._d_aux_balance == 26 and stock.get_total_amount() == 38 and stock.get_available_space() == 2)
	assert(adapter._cancel_blueprint_site(site))
	assert(await _wait(func() -> bool: return authority._i2c_cancel_phase == &"capacity_wait", "real insufficient capacity"))
	var dock := world.get_node("MainHub/ReservationPickupDock") as PrototypeDroneStorageDock
	assert(dock.available)
	var revision := stock.get_mutation_revision()
	await _frames(40)
	assert(authority._i2c_cancel_phase == &"capacity_wait" and authority._guard_token == generation and site.job == original_job)
	assert(stock.get_total_amount() == 38 and stock.get_mutation_revision() == revision and helper._d_return_token == null and _snap().cargo + _snap().stage == 3 and _snap().accounted == 41)
	assert(bool(driver.call("request_u1a_capacity_fixture", self, site, &"cancel_capacity_drain")))
	assert(not bool(driver.call("request_u1a_capacity_fixture", self, site, &"cancel_capacity_drain")))
	assert(await _wait(_idle, "exact three-ingot retry and retirement"))
	var history := authority.i2c_history_snapshot()
	assert(history.valid and history.external == 25 and history.committed == 0 and stock.get_total_amount() == 40 and stock.get_available_space() == 0)
	var receipt: Dictionary = history.missions.back()
	assert(receipt.job == original_job and receipt.generation == generation and receipt.external == 25 and receipt["return"].amount == 3 and receipt["return"].item == INGOT and receipt["return"].generation == generation)
	assert(stock.get_mutation_revision() == receipt["return"].credit_revision and _snap().accounted - int(history.external) == 15)
	# Replay the actual consumed tokens, not fabricated lookalikes.
	assert(not stock.consume_drone_return_claim(receipt["return"].return_token, INGOT, 3))
	assert(not stock.consume_drone_stock_claim(receipt["return"].pickup_token, INGOT, 3))
	await _frames(30)
	assert(stock.get_mutation_revision() == receipt["return"].credit_revision and stock.get_total_amount() == 40 and authority.i2c_history_snapshot().valid)

func _run() -> void:
	assert(str(ProjectSettings.get_setting("application/run/main_scene")) == WORLD)
	packed = load(WORLD) as PackedScene
	await _capacity_trial(&"cargo_held")
	_pass("C01", "Loaded real capacity wait and exact one-time three-ingot physical return")
	await _capacity_trial(&"staged_hold")
	_pass("C02", "Staged real capacity wait and exact one-time three-ingot physical return")
	assert(passes == 2)
	print("ALL 2 U1A SUPPLEMENTAL CAPACITY TESTS PASSED")
