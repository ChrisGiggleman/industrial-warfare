extends "res://tests/p5c_checks.gd"

# All mutations below are confined to the disposable test world.
const POINT := Vector3(-2, 0, 1)
var expecting_quarantine := false

func _physics_process(delta: float) -> void:
	if expecting_quarantine:
		assert(stock.get_amount(INGOT) == 14 and authority._original_site() == null)
	else:
		super._physics_process(delta)

func _identities() -> void:
	await get_tree().physics_frame
	assert(authority._i2c_b_context() and driver._context())
	assert(authority._census_tick == Engine.get_physics_frames())
	for i in 20:
		assert(driver._context() and _snap().ready and ledger.valid_ledger())
	_pass("R01", "valid identities and repeatable read-only access")
	var holder := Node.new()
	world.add_child(holder)
	var extra := Node.new()
	holder.add_child(extra)
	assert(authority._i2c_b_context())
	extra.set_script(driver.get_script())
	assert(not authority._i2c_b_context())
	extra.set_script(null)
	assert(authority._i2c_b_context())
	extra.set_script(authority.get_script())
	assert(not authority._i2c_b_context())
	extra.set_script(null)
	assert(authority._i2c_b_context())
	_pass("R02", "same-tick script swaps detect duplicate driver and authority")
	var duplicate := Node.new()
	duplicate.set_script(driver.get_script())
	holder.add_child(duplicate)
	assert(not driver._context())
	holder.remove_child(duplicate)
	assert(driver._context())
	duplicate.free()
	var original_name: StringName = driver.name
	driver.reparent(holder)
	assert(not driver._context())
	var replacement := Node.new()
	replacement.name = original_name
	replacement.set_script(driver.get_script())
	world.add_child(replacement)
	assert(not authority._i2c_b_context())
	holder.remove_child(driver)
	assert(not authority._i2c_b_context())
	holder.add_child(driver)
	replacement.free()
	driver.reparent(world)
	assert(driver._context())
	holder.free()
	_pass("R03", "insertion removal reparenting and replacement invalidate identity")
	driver.enable_interactive_driver = false
	assert(not driver._context())
	driver.enable_interactive_driver = true
	get_tree().current_scene = null
	assert(not driver._context())
	get_tree().current_scene = world
	assert(driver._context() and not authority._caller_valid(driver))
	_pass("R04", "live enablement caller and current scene remain authoritative")

func _missions() -> void:
	await _open(KEY_5, true, 3)
	assert(await _put(POINT))
	_target(POINT)
	_key(KEY_E)
	assert(await _wait(func() -> bool: return _snap().cargo == 1, "in flight"))
	var old_token: RefCounted = authority._guard_token
	_target(POINT)
	_key(KEY_X)
	assert(await _wait(_idle, "physical return"))
	assert(stock.get_amount(INGOT) == 15 and not ledger.has_claim() and _at(BELT, POINT) == null)
	assert(_snap().accounted == 15 and _snap().cargo == 0 and _snap().stage == 0)
	_pass("R05", "loaded cancellation returns stock and clears mission")
	assert(await _put(POINT))
	_target(POINT)
	_key(KEY_E)
	assert(await _wait(func() -> bool: return _snap().elapsed > 0.1, "powered work"))
	var site := authority._original_site()
	assert(is_instance_valid(site) and old_token != authority._guard_token)
	assert(driver.request_intent(adapter, site, &"cancel"))
	driver._intent.generation = old_token
	assert(await _wait(func() -> bool: return driver.last_result == &"stale_intent", "reject stale token", 30))
	assert(authority._original_site() == site and driver._intent.is_empty())
	_pass("R06", "retired token cannot cancel the successor job")
	assert(await _wait(_idle, "retirement"))
	assert(is_instance_valid(_at(BELT, POINT)) and _snap().accounted == 15)
	assert(stock.get_amount(INGOT) == 14 and authority.i2c_history_snapshot().valid)
	assert(_snap().committed == 1 and _snap().site_id == 0 and ledger.valid_ledger())
	driver._refresh_hud()
	assert(driver._label.text.contains("Hub ingots: 14") and driver._label.text.contains("Committed: 1"))
	assert(driver._label.text.contains("Site: 0") and driver._label.text.contains("Accounted: 15/15"))
	_pass("R07", "paid completion retires once and HUD shows current custody")

func _run() -> void:
	get_tree().create_timer(120).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build() and ProjectSettings.get_setting("application/run/main_scene") == DEFENDED)
	assert(await _fresh())
	await _identities()
	await _missions()
	expecting_quarantine = true
	var extra := Node.new()
	extra.set_script(driver.get_script())
	world.add_child(extra)
	await _frames(3)
	assert(authority._quarantined and not _snap().ready and driver._button.disabled)
	extra.free()
	await _frames(2)
	assert(authority._quarantined and not _snap().ready and driver._context())
	_pass("R08", "duplicate during operation quarantines and removal cannot rearm")
	assert(passes == 8)
	world.queue_free()
	expecting_quarantine = false
	await _frames(5)
	print("PERFORMANCE VERIFIED ", passes)
	get_tree().quit()
