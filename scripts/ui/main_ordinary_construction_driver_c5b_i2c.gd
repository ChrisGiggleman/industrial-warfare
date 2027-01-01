extends Node

@export var enable_interactive_driver: bool = false
@export_range(0.0, 600.0, 1.0) var enemy_preparation_seconds: float = 0.0
var separate_threat_display := false
var _preparation_movement: ZombieApproachComponent
var _authorization_feedback: StringName = &"not_attempted"
var _feedback_site_id: int = 0
const QUANTUM := 0.1
var _enabled_at_start: bool = false
var _owner: MainOrdinaryConstructionAuthorityC5BI2B
var _intent: Dictionary = {}
var _capacity_fixture_intent: Dictionary = {}
var _capacity_fixture_ref: WeakRef
var _generator_intent: int = -1
var _dispatch: Dictionary = {}
var _busy: bool = false
var _last_frame: int = -1
var _credit: float = 0.0
var _label: Label
var _button: Button
var last_result: StringName = &"initializing"
var _tick_count: int = 0
var _last_action: StringName = &""
var _last_action_frame: int = -1

func _ready() -> void:
	_enabled_at_start = enable_interactive_driver
	_owner = get_parent().get_node_or_null("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	_label = get_parent().get_node_or_null("ConstructionStatus/Panel/Margin/Rows/Status") as Label
	_button = get_parent().get_node_or_null("ConstructionStatus/Panel/Margin/Rows/Generator") as Button
	if is_instance_valid(_button):
		_button.pressed.connect(_generator_pressed)
	# Existing isolated fixtures explicitly start their enemy disabled.
	var world := get_parent()
	if _enabled_at_start and world.scene_file_path in ["res://scenes/core/main_gameplay_c5b_i2c_c.tscn", "res://scenes/core/main_gameplay_u1a.tscn", "res://scenes/core/main_gameplay_u1b.tscn", "res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] and world.get_parent() == get_tree().root:
		var enemy := world.get_node_or_null("PrototypeMovingZombie")
		if is_instance_valid(enemy) and enemy.process_mode != Node.PROCESS_MODE_DISABLED:
			_preparation_movement = enemy.get_node_or_null("MovementComponent") as ZombieApproachComponent
			if is_instance_valid(_preparation_movement):
				_preparation_movement.preparation_remaining = maxf(0.0, enemy_preparation_seconds)
	set_process(false)
	set_physics_process(_enabled_at_start)

func _live(n: Variant) -> bool:
	return is_instance_valid(n) and n is Node and n.is_inside_tree() and not n.is_queued_for_deletion()

func _context() -> bool:
	return _enabled_at_start and enable_interactive_driver and _live(_owner) and _owner._i2c_b_driver() == self and _owner._i2c_b_context() and not is_processing()

func request_intent(caller: Node, site: ConstructionSite, action: StringName) -> bool:
	if not _context() or not _owner._latched or _owner._quarantined or caller != get_parent().get_node_or_null("WorldInteraction") or not _owner._caller_valid(caller) or not _live(site) or site != _owner._original_site() or action not in [&"authorize", &"cancel"]:
		return false
	if _owner._settling or _owner._c2_phase != &"idle" or _owner._i2c_cancel_phase != &"idle":
		return false
	if action == &"authorize" and (_owner._authorized_unclaimed or not _intent.is_empty() or _owner._job.state != ConstructionJob.State.PLANNED):
		return false
	if action == &"cancel" and not _intent.is_empty() and _intent.action == &"cancel":
		return false
	_intent = {"site": weakref(site), "id": site.get_instance_id(), "generation": _owner._guard_token, "action": action}
	last_result = &"intent_queued"
	if action == &"authorize":
		_feedback_site_id = site.get_instance_id()
		_authorization_feedback = &"request_pending"
	return true

# Exact F6 fixture only; still consumed by the one ordinary frame driver.
func request_u1a_capacity_fixture(fixture: Node, site: ConstructionSite, action: StringName) -> bool:
	if not _context() or not _owner.u1a_capacity_fixture_context(fixture) or not _live(site) or site != _owner._original_site() or not _capacity_fixture_intent.is_empty() or not _intent.is_empty() or action not in [&"cancel_capacity_fill", &"cancel_capacity_drain"]:
		return false
	var helper := _owner._b_helper()
	if not _live(helper):
		return false
	if action == &"cancel_capacity_fill":
		if _owner._i2c_cancel_phase != &"idle" or _owner._a_token != null or _owner._i2b2_b_token != null or _owner._c_controller().phase not in [&"cargo_held", &"staged_hold"] or helper._d_aux_added:
			return false
	elif _owner._i2c_cancel_phase != &"capacity_wait" or not helper._d_aux_added or helper._d_aux_removed:
		return false
	_capacity_fixture_intent = {"fixture": weakref(fixture), "site": weakref(site), "generation": _owner._guard_token, "action": action}
	return true

func u1a_capacity_fixture_caller() -> Node:
	return _capacity_fixture_ref.get_ref() as Node if _capacity_fixture_ref != null else null

func request_generator(caller: Node, enabled: bool) -> bool:
	if not _context() or not _owner._latched or _owner._quarantined or caller != _button or not _live(_button):
		return false
	_generator_intent = 1 if enabled else 0
	return true

func _generator_pressed() -> void:
	if _context() and _live(_owner._c2_hub()):
		request_generator(_button, not _owner._c2_hub().generator_enabled)

func _take_dispatch(owner: Node, token: RefCounted, family: StringName, site: ConstructionSite, generation: RefCounted, action: StringName, delta: float, frame: int) -> bool:
	if not _busy or not _context() or owner != _owner or _dispatch.is_empty() or _dispatch.token != token or _dispatch.family != family or _dispatch.site != site or _dispatch.generation != generation or _dispatch.action != action or _dispatch.delta != delta or _dispatch.frame != frame or frame != Engine.get_physics_frames():
		return false
	_dispatch.clear()
	return true

func _send(family: StringName, site: ConstructionSite, action: StringName, delta: float = 0.0) -> bool:
	if not Engine.is_in_physics_frame() or not _busy or not _context() or not _dispatch.is_empty():
		return false
	var frame := Engine.get_physics_frames()
	var token := RefCounted.new()
	var generation := _owner._guard_token
	_dispatch = {"token": token, "family": family, "site": site, "generation": generation, "action": action, "delta": delta, "frame": frame}
	var ok := _owner.i2c_b_dispatch(self, token, family, site, generation, action, delta)
	var taken := _dispatch.is_empty()
	_dispatch.clear()
	if ok and taken:
		_tick_count += 1
		_last_action = action
		_last_action_frame = frame
		last_result = action
	else:
		last_result = &"action_wait_or_denied"
	return ok and taken

func _physics_process(delta: float) -> void:
	if _busy or not Engine.is_in_physics_frame():
		return
	if not _context():
		if _live(_owner) and _owner._latched and _owner._i2c_b_driver() == self:
			_owner._quarantined = true
		last_result = &"scope_unavailable"
		_credit = 0.0
		_refresh_hud()
		return
	if not _owner._latched or _owner._quarantined:
		last_result = &"quarantined" if _owner._quarantined else &"initializing"
		_credit = 0.0
		_refresh_hud()
		return
	var frame := Engine.get_physics_frames()
	if frame == _last_frame or not is_finite(delta) or delta <= 0.0:
		return
	_last_frame = frame
	if get_parent().scene_file_path in [_owner.P5A_WORLD, _owner.P5A1_WORLD, _owner.P5B_WORLD, _owner.P5C_WORLD]:
		var source := _owner._c2_hub()
		if _live(source) and _live(_owner._a_allocator()):
			_owner._a_allocator().begin_industry_tick(source.get_power_node())
	_busy = true
	# The only time accumulation is this bounded driver quantum. No debt
	# is banked while idle and excess elapsed time is discarded.
	_credit = minf(QUANTUM, _credit + minf(delta, QUANTUM))
	if _generator_intent >= 0:
		var hub := _owner._c2_hub()
		var requested := _generator_intent == 1
		_generator_intent = -1
		if _live(hub) and _live(hub.get_health()) and hub.get_health().is_intact() and hub.service_enabled:
			last_result = &"generator_switched" if hub.set_generator_enabled(requested) else &"generator_denied"
		_credit = 0.0
	elif _credit + 0.000001 >= QUANTUM:
		_credit = 0.0
		_advance()
	_busy = false
	_refresh_hud()

func _advance() -> void:
	if not _busy or not _context() or not Engine.is_in_physics_frame():
		return
	var a := _owner
	var site := a._original_site()
	var hub := a._c2_hub()
	var helper := a._b_helper()
	if not _live(hub) or not _live(helper) or not _live(a._c_worker()) or not _live(a._c2_worker()) or not _live(a._c_controller()) or not _live(a._i2b2_b_controller()) or not _live(a._a_escrow()) or not _live(a._c_stage()) or not _live(a._a_allocator()) or not a._i2c_history_valid() or not helper.valid_ledger() or not _live(hub.get_health()) or not _live(hub.get_power_node()) or not hub.get_health().is_intact() or not hub.service_enabled:
		a._quarantined = true
		last_result = &"dependency_or_custody_fault"
		return
	var powered := hub.generator_enabled
	var bp: StringName = a._i2b2_b_controller().phase
	var cp: StringName = a._i2c_cancel_phase
	var terminal: StringName = a._c2_phase
	if not helper.freight.records.is_empty():
		var cancelling_active: bool = _intent.get("action") == &"cancel"
		# The carrier is released by the guarded return and escrow handoff.
		# Builder allocation, flight, work and retirement do not own it.
		var released := a._job == null or (a._a_token != null and a._c_controller().i2b_a_handoff_matches(a, a._a_token, a._a_escrow().snapshot().sealed))
		var can_dispatch: bool = not cancelling_active and cp == &"idle" and released and (a._park.is_empty() or a._job != null) and not a.direct_arrived() and not a._c2_retirement.has("handoff")
		if not helper.freight.step(helper, self, QUANTUM, can_dispatch):
			a._quarantined = true
			last_result = &"independent_custody_fault"
			return
		# Retain the cancel intent until the single carrier is free.
		if cancelling_active and not helper.freight.mission.is_empty():
			last_result = &"waiting_for_carrier"
			return
	if powered and a.recover_transfer(self, _intent.get("action") == &"cancel"):
		last_result = &"returning_unassigned_builder"
		return
	# External-capacity fixture intent never originates from player input.
	if not _capacity_fixture_intent.is_empty():
		var request := _capacity_fixture_intent
		_capacity_fixture_intent = {}
		var fixture := request.fixture.get_ref() as Node
		if not a.u1a_capacity_fixture_context(fixture) or not _live(site) or request.site.get_ref() != site or request.generation != a._guard_token:
			last_result = &"capacity_fixture_intent_denied"
			return
		_capacity_fixture_ref = weakref(fixture)
		_send(&"recovery", site, request.action)
		_capacity_fixture_ref = null
		return
	# A mixed mission uses this same driver and worker. Finish the first
	# trip before ordinary dispatch, and the last return before settlement.
	if helper.mixed != null and _live(site):
		var cancelling: bool = not _intent.is_empty() and _intent.action == &"cancel" and _intent.generation == a._guard_token and _intent.site.get_ref() == site
		if helper.mixed.needs_trip(a, cancelling):
			if powered and not a._c_controller().mixed_step(a, helper, cancelling, QUANTUM):
				a._quarantined = true
				last_result = &"mixed_custody_fault"
			return
	# Consume user intent before any ordinary advance or final tick.
	if not _intent.is_empty():
		var requested := _intent
		if not _live(site) or requested.site.get_ref() != site or requested.id != site.get_instance_id() or requested.generation != a._guard_token:
			_intent = {}
			last_result = &"stale_intent"
			return
		if requested.action == &"cancel":
			if not powered and a._i2b2_b_token == null:
				last_result = &"cancel_waiting_for_power"
				return
			_intent = {}
			if a._c_launched:
				_send(&"recovery", site, &"cancel_begin")
			else:
				# A player can cancel in the single frame between promotion
				# and queue admission. No Hub claim exists in that interval.
				var book := helper.freight
				if not a._authorized_unclaimed and book.matches(site, a._guard_token):
					var key: RefCounted = book.assigned.key
					book.assigned = {}
					if not book.cancel(helper, key):
						a._quarantined = true
						return
				_send(&"early_cancel", site, &"cancel")
			return
		if not powered:
			last_result = &"waiting_for_power"
			_authorization_feedback = &"construction_power_offline"
			return
		if not a._b_geometry_ready:
			_authorization_feedback = &"waiting_for_geometry_sync"
			return
		_intent = {}
		var approved := _send(&"queue", site, &"queue")
		_authorization_feedback = &"approved" if approved else (a.b_last_result if a.c1r_admission_detail == &"eligible" else a.c1r_admission_detail)
		if not a._authorized_unclaimed:
			last_result = a.b_last_result
		print("C1R authorization: ", _authorization_feedback, " | site ", _feedback_site_id)
		return
	if cp != &"idle":
		if cp == &"retired":
			if powered:
				_send(&"recovery", null, &"rearm")
			return
		if cp == &"site_exited":
			_send(&"recovery", null, &"cancel_confirm")
			return
		if cp == &"site_pending" or not _live(site):
			return
		if bp == &"i2c_park_return":
			_send(&"recovery", site, &"cancel_builder_step", QUANTUM)
			return
		match cp:
			&"capacity_wait":
				var dock := a._b_dock_ref.get_ref() as PrototypeDroneStorageDock
				if _live(dock) and dock.available and helper.stock().get_available_space() >= a.u1a_active_amount():
					_send(&"recovery", site, &"cancel_retry")
				else:
					last_result = &"waiting_for_return_destination"
			&"to_stage": _send(&"recovery", site, &"cancel_to_stage", QUANTUM)
			&"at_stage": _send(&"recovery", site, &"cancel_pickup")
			&"loaded", &"to_dock": _send(&"recovery", site, &"cancel_to_dock", QUANTUM)
			&"at_dock": _send(&"recovery", site, &"cancel_deposit")
			&"returned", &"to_home": _send(&"recovery", site, &"cancel_to_home", QUANTUM)
			&"home": _send(&"recovery", site, &"cancel_finish")
		return
	if terminal != &"idle":
		if not powered:
			last_result = &"retirement_waiting_for_power"
			return
		match terminal:
			&"site_exited": _send(&"completion", null, &"confirm_exit")
			&"return_ready": _send(&"completion", null, &"return_begin")
			&"returning":
				if helper.freight.mission.is_empty() and a.direct_arrived():
					_send(&"completion", null, &"retire")
				else:
					_send(&"completion", null, &"return_step", QUANTUM)
			&"home": _send(&"completion", null, &"retire")
			&"retired":
				var completed := a._c2_building()
				if _send(&"recovery", null, &"rearm") and a._i2c_c_mode and _live(completed):
					var interaction := get_parent().get_node_or_null("WorldInteraction")
					if _live(interaction):
						interaction.call("c1r_connect_completed_press", completed)
		return
	if not _live(site) or a._settling or not a._authorized_unclaimed:
		# An idle, settled world still has the original authoritative ledger.
		# A missing or replaced service must not become an implicit reset.
		if not a._settling and powered and not a._foundation_snapshot(site).ready:
			a._quarantined = true
			last_result = &"idle_integrity_fault"
		elif a._settling:
			last_result = &"waiting_for_site_exit"
		elif not powered:
			last_result = &"waiting_for_power"
		elif not _live(site):
			last_result = &"ready_for_planning"
		elif last_result != &"insufficient_stock":
			last_result = &"planned_waiting_authorization"
		return
	if get_parent().has_node("Distribution") and powered and not get_parent().get_node("PowerNetwork").covers_site(site):
		last_result = &"waiting_for_power"
		return
	if powered and a.barrier(site.target_definition) and get_parent().get_node("Perimeter").occupied(site.global_position):
		last_result = &"clear_barrier_site"
		return
	if a._i2c_open:
		match bp:
			&"i2c_park_return": _send(&"recovery", site, &"park_step", QUANTUM)
			&"i2c_parked":
				if powered and a._a_allocation_matches(site):
					_send(&"recovery", site, &"resume_begin")
				else:
					last_result = &"paused_waiting_for_power"
			&"i2c_resume_outbound", &"i2c_resume_arrived":
				if not powered:
					_send(&"recovery", site, &"repark")
				elif bp == &"i2c_resume_outbound":
					_send(&"recovery", site, &"resume_step", QUANTUM)
				else:
					_send(&"recovery", site, &"resume_grant")
		return
	if not powered:
		if a._job.state == ConstructionJob.State.CONSTRUCTING and bp in [&"working", &"completion_pending"]:
			_send(&"recovery", site, &"pause")
		else:
			last_result = &"waiting_for_power"
		return
	if not a._c_launched:
		_send(&"logistics", site, &"launch")
		return
	if a._a_token == null:
		match a._c_controller().phase:
			&"pickup_outbound", &"delivery_outbound", &"return_home": _send(&"logistics", site, &"step", QUANTUM)
			&"at_pickup": _send(&"logistics", site, &"collect")
			&"cargo_held": _send(&"logistics", site, &"begin_delivery")
			&"at_delivery": _send(&"logistics", site, &"unload")
			&"staged_hold": _send(&"logistics", site, &"home")
			&"parked": _send(&"escrow", site, &"seal")
		return
	if a._a_allocation_order < 0:
		_send(&"escrow", site, &"allocate")
		return
	if not a._a_allocation_matches(site):
		last_result = &"waiting_for_finite_allocation"
		return
	if a._i2b2_b_token == null:
		_send(&"builder", site, &"dispatch")
		return
	match bp:
		&"outbound": _send(&"builder", site, &"step", QUANTUM)
		&"arrived": _send(&"builder", site, &"grant")
		&"working": _send(&"builder", site, &"work", QUANTUM)
		&"completion_pending": _send(&"completion", site, &"terminal", QUANTUM)

func status_snapshot() -> Dictionary:
	var result := {"ready": false, "reason": last_result, "ticks": _tick_count, "last_action": _last_action, "last_frame": _last_action_frame}
	if not _live(_owner) or not _owner._latched:
		return result
	var a := _owner
	var stock := a._c2_stock()
	var hub := a._c2_hub()
	var worker := a._c_worker()
	var builder := a._c2_worker()
	var stage := a._c_stage()
	var escrow := a._a_escrow()
	var allocator := a._a_allocator()
	var site := a._original_site()
	# The display consumes only totals. _advance and the authority still
	# validate the full retirement chain before acting on a mission.
	var retired := 0
	for entry: Dictionary in a._i2c_retired_history:
		retired += int(entry.committed)
	var es: Dictionary = escrow.snapshot() if _live(escrow) else {}
	var active_committed: int = int(es.get("committed_amount", 0))
	result.merge({"ready": _context() and not a._quarantined, "quarantined": a._quarantined, "site_id": a._plan_id, "generation": a._guard_token, "generation_id": a._guard_token.get_instance_id() if a._guard_token != null else 0, "job_state": a._job.state if a._job != null else -1, "stock": stock.get_amount(preload("res://data/items/test_ingot.tres")) if get_parent().scene_file_path in ["res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] and _live(stock) else stock.get_total_amount() if _live(stock) else -1, "reserved": stock.get_reserved_amount(preload("res://data/items/test_ingot.tres")) if _live(stock) else -1, "unreserved": stock.get_unreserved_amount(preload("res://data/items/test_ingot.tres")) if _live(stock) else -1, "cargo": worker.cargo_amount() if _live(worker) else -1, "stage": stage.physical_amount() if _live(stage) else -1, "sealed": int(es.get("sealed_amount", 0)), "committed": retired + active_committed, "generator": _live(hub) and hub.generator_enabled, "grant": allocator.get_allocated_units(site) if _live(site) and _live(allocator) else 0, "demand": 7, "bill": a.u1a_active_amount() if a.u1a_context() else 5, "elapsed": a._job._lifecycle.elapsed_seconds if a._job != null else 0.0, "logistics": a._c_controller().phase if _live(a._c_controller()) else &"missing", "builder": a._i2b2_b_controller().phase if _live(a._i2b2_b_controller()) else &"missing", "worker_state": worker.get_flight_state() if _live(worker) else -1, "builder_state": builder.get_flight_state() if _live(builder) else -1, "cancel": a._i2c_cancel_phase, "completion": a._c2_phase, "paused": a._i2c_open, "presses": a._c2_press_count(), "fault": str(a._a_fault_reason) + " " + str(a._c2_fault_reason) + " " + str(a._i2c_cancel_fault_reason)}, true)
	if a.u1a_context():
		result["duration"] = a.u1a_active_duration()
		result["construction_building"] = str(a.u1a_active_spec().get("building_id", &"none")) if not a._u1a_mission_contract.is_empty() else "CONSTRUCTION"
		result["storage_count"] = a.u1a_storage_count()
	if a._i2c_c_mode:
		result["proved_losses"] = a._i2c_c_losses.size()
	result["authorization_feedback"] = _authorization_feedback if _feedback_site_id == int(result.site_id) and int(result.site_id) != 0 else &"not_attempted"
	result["preparation_remaining"] = _preparation_movement.preparation_remaining if _live(_preparation_movement) else 0.0
	result["covered_corners"] = -1
	var network := get_parent().get_node_or_null("PowerNetwork") as ConstructionPowerCoverageNetwork
	var interaction := get_parent().get_node_or_null("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2B
	if _live(network):
		if _live(site):
			result["covered_corners"] = network.footprint_covered_corners(site.global_transform, site.footprint)
		elif a.u1a_context():
			if _live(interaction) and interaction.placement_mode_active and not interaction.demolition_mode_active and _live(interaction.placement_ghost):
				var definition := interaction._get_selected_building_definition()
				var spec := a.mission_spec(definition)
				if not spec.is_empty() and interaction._u1a_plan_mode(definition):
					result["covered_corners"] = network.footprint_covered_corners(interaction.placement_ghost.global_transform, spec.footprint)
		elif _live(interaction) and interaction.placement_mode_active and interaction.blueprint_mode_active and interaction._get_selected_building_definition() == preload("res://data/buildings/prototype_ammunition_press.tres") and _live(interaction.placement_ghost):
			result["covered_corners"] = network.footprint_covered_corners(interaction.placement_ghost.global_transform, Vector2i(2, 2))
	# This total is expressed in ingots. The separate ore line shows
	# the first flight and its custody through settlement.
	if get_parent().scene_file_path in ["res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] and _live(worker) and worker.cargo_item() == preload("res://data/items/test_ore.tres"):
		result["cargo"] = 0
	if _live(a._b_helper()):
		var book := a._b_helper().freight
		if not book.records.is_empty():
			var held := book.away(a._b_helper().INGOT)
			if book.flying(worker):
				held -= int(result.cargo)
				result["logistics"] = book.mission.phase
			result["stage"] += held
	result["accounted"] = int(result.stock) + int(result.cargo) + int(result.stage) + int(result.sealed) + int(result.committed)
	return result

func _refresh_hud() -> void:
	if not _live(_label):
		return
	var s := status_snapshot()
	if not s.has("stock"):
		_label.text = ("Interactive construction\n" if get_parent().scene_file_path in ["res://scenes/core/main_gameplay_u1a.tscn", "res://scenes/core/main_gameplay_u1b.tscn", "res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] else "Interactive Press construction\n") + str(s.reason)
		return
	var display_text := "PRESS CONSTRUCTION | %s\nSite: %s | Mission: %s | Bill: %s ingots\nHub: %s/40 | Reserved: %s | Free: %s\nCargo: %s | Stage: %s | Sealed: %s | Committed: %s\nPower: %s/%s | Work: %.1f/18 s\nLogistics: %s | Builder: %s\nCancel: %s | Completion: %s | Paused: %s\nPresses: %s | Accounted: %s/15\n%s\nP: blueprint  E/Ctrl+E: authorize  X: cancel" % [s.reason, s.site_id, s.generation_id, s.bill, s.stock, s.reserved, s.unreserved, s.cargo, s.stage, s.sealed, s.committed, s.grant, s.demand, s.elapsed, s.logistics, s.builder, s.cancel, s.completion, s.paused, s.presses, s.accounted, s.fault]
	if _owner.u1a_context():
		display_text = display_text.replace("PRESS CONSTRUCTION", str(s.get("construction_building", "CONSTRUCTION")).to_upper()).replace("/18 s", "/%.1f s" % float(s.get("duration", 18.0)))
		display_text += "\nStorage: %s" % s.get("storage_count", 0)
	if not _owner._direct.is_empty() and s.completion == &"returning":
		display_text = display_text.replace("Builder: returning", "Builder: direct #%d" % _owner._direct.id).replace("Completion: returning", "Completion: settled")
	if _owner._i2c_c_mode:
		if _owner.u1a_context():
			display_text += "\nDestroyed buildings: %s | Finite starter budget" % s.get("proved_losses", 0)
		else:
			display_text += "\nDestroyed Presses: %s | Finite starter budget" % s.get("proved_losses", 0)
		display_text += "\nAuthorization: %s" % s.authorization_feedback
		if s.covered_corners >= 0:
			display_text += " | Footprint coverage: %s/4" % s.covered_corners
		var response := get_parent().get_node_or_null("OrganizedResponse")
		if response != null:
			if not separate_threat_display:
				display_text += "\n" + response.status_text()
		else:
			display_text += ("\nEnemy preparation: %ds" % ceili(s.preparation_remaining)) if s.preparation_remaining > 0.0 else "\nEnemy phase: active"
	if get_parent().scene_file_path in ["res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"]:
		display_text = display_text.replace("Hub: %s/40" % s.stock, "Hub ingots: %s" % s.stock)
	if get_parent().scene_file_path in ["res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"]:
		var ledger := get_parent().get_node("ReservationVerification") as MainConstructionReservationsC5BI2B
		display_text = display_text.replace("/15\n", "/%d\n" % (15 + ledger.crafted + ledger.received_ingots))
		if get_parent().scene_file_path in ["res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] and _owner.u1a_active_spec().has("materials"):
			var status := str(ledger.mixed.phase) if ledger.mixed != null else "waiting"
			display_text += "\nBill 2 ore + %d ingots • Ore %s" % [s.bill, status]
			if ledger.mixed == null and s.authorization_feedback == &"insufficient_stock":
				var inventory := ledger.stock()
				display_text += "\nMissing %d ore, %d ingots" % [maxi(0, 2 - inventory.get_unreserved_amount(ledger.ORE)), maxi(0, s.bill - inventory.get_unreserved_amount(ledger.INGOT))]
	if _label.text != display_text:
		_label.text = display_text
	var logistics_label := get_parent().get_node_or_null("LogisticsDrone/RoleLabel") as Label3D
	var builder_label := get_parent().get_node_or_null("ConstructionDrone/RoleLabel") as Label3D
	if _live(logistics_label):
		logistics_label.text = "LOGISTICS / " + str(s.logistics)
	if _live(builder_label):
		builder_label.text = "BUILDER / " + str(s.builder)
	if _live(_button):
		_button.text = "Turn generator OFF" if s.generator else "Turn generator ON"
		_button.disabled = not s.ready
