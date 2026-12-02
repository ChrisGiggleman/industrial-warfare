extends Node3D

# C5B-A: opt-in presentation and command adapter only. No shared runtime edits.
const SCOPE := preload("res://scenes/core/playable_specialized_drones_e3d5c6f.tscn")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const POLE := preload("res://scenes/buildings/prototype_power_pole.tscn")
const TICK_OWNER := &"e3d5c6f_single_tick_owner"
const QUANTUM: float = 0.1
const MAX_CATCH_UP: int = 5
const POWER_WAITS = [&"hub_offline", &"site_uncovered", &"insufficient_supply", &"allocation_wait"]
const EMPTY_CANCEL = [&"c1_ready", &"c1_reserved", &"c1_outbound", &"c1_at_pickup", &"c5p_empty_return", &"c5p_empty_parked"]
const LOADED_CANCEL = [&"c2_loaded", &"c2_delivery", &"c2_at_delivery", &"c5p_loaded_return", &"c5p_loaded_parked"]
const STAGED_CANCEL = [&"c3_staged", &"c3_escrow", &"c3_return", &"c3_docked"]
const BUILDER_CANCEL = [&"c4_flight", &"c4_work", &"c4_parking", &"c4_parked"]
const BAD_RESULTS = [&"rejected", &"blocked", &"source_quarantined", &"quarantined", &"foreign_assignment", &"energy_wait", &"dock_wait", &"charging", &"charging_wait", &"charged"]

@export var manual_driver: bool = false
var scope: Node3D
var b2: SpecializedDroneLogisticsE3d5c6fB2
var b3: SpecializedDroneBuilderE3d5c6fB3
var hub: PrototypePowerStructure
var pole: PrototypePowerStructure
var site: ConstructionSite
var job: ConstructionJob
var stock: InventoryComponent
var buffer: InventoryComponent
var escrow: BlueprintConstructionMaterialEscrow
var scheduler: BlueprintConstructionSlotScheduler
var supplier: PrototypeDroneSupplierReservations
var logistics: PrototypeConstructionWorkerDrone
var builder: PrototypeConstructionWorkerDrone
var logistics_home: Vector3
var builder_home: Vector3
var logistics_marker: MeshInstance3D
var builder_marker: MeshInstance3D

var generation: int = 0
var started: bool = false
var running: bool = false
var fault: String = ""
var last_action: StringName = &"initializing"
var quanta: int = 0
var last_frame_quanta: int = 0
var _accumulator: float = 0.0
var _driving: bool = false
var _pending: Dictionary = {}
var _capacity_window: bool = false
var _discard_generation: int = -1
var _status: Label
var _buttons: Dictionary = {}
var _discard_dialog: ConfirmationDialog

func _ready() -> void:
	set_process(false)
	_create_presentation()
	_prepare()
	set_process(not manual_driver)
	_refresh_hud()

func _live(value: Variant) -> bool:
	return is_instance_valid(value) and value is Node and value.is_inside_tree() and not value.is_queued_for_deletion()

func _stop(reason: String) -> bool:
	fault = reason
	running = false
	_accumulator = 0.0
	_pending.clear()
	last_action = &"stopped"
	push_warning("C5B-A stopped: " + reason)
	return false

func _prepare() -> bool:
	# Called once per disposable scope, never to rearm a live assignment.
	running = false
	started = false
	_pending.clear()
	_accumulator = 0.0
	_capacity_window = false
	fault = ""
	quanta = 0
	last_action = &"initializing"
	generation += 1
	if is_instance_valid(scope):
		scope.free()
	job = null
	scope = SCOPE.instantiate() as Node3D
	add_child(scope)
	var b1 := scope.get_node("SingleTickController") as PlayableSpecializedDronesE3d5c6f
	b1.enable_b1_controller = false
	b2 = scope.get_node("B2LogisticsController") as SpecializedDroneLogisticsE3d5c6fB2
	b3 = scope.get_node("B3BuilderController") as SpecializedDroneBuilderE3d5c6fB3
	logistics = scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	builder = scope.get_node("ConstructionDrone") as PrototypeConstructionWorkerDrone
	hub = scope.get_node("MainHub") as PrototypePowerStructure
	var queue := scope.get_node("PriorityQueue") as BlueprintConstructionPriorityQueue
	var registry := scope.get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry
	escrow = scope.get_node("MaterialEscrow") as BlueprintConstructionMaterialEscrow
	scheduler = scope.get_node("WorkerScheduler") as BlueprintConstructionSlotScheduler
	supplier = scope.get_node("SupplierReservations") as PrototypeDroneSupplierReservations
	site = ConstructionSite.new()
	if not site.setup_with_definition_job(PRESS):
		site.free()
		return _stop("Press setup rejected")
	scope.add_child(site)
	site.position = Vector3(10, 0, 0)
	site.set_process(false)
	job = site.job
	b2.enable_b2_logistics = true
	b2.enable_c5p_automated_lifecycle = true
	b2.enable_c5p_building_power = true
	b2.enable_c5p_empty_suspension = true
	b2.enable_c5p_loaded_suspension = true
	b2.enable_c5p_staged_custody = true
	b2.enable_c5p_powered_handoff = true
	b2.enable_c5p_construction_power = true
	b2.enable_c5p_construction_ticks = true
	var storage := STORAGE.building_scene.instantiate() as Node3D
	scope.add_child(storage)
	storage.position = Vector3(5, 0, 0)
	storage.add_to_group("player_built")
	storage.add_to_group("logistics_storage")
	(storage.get_node("BuildingRuntime") as BuildingRuntime).initialize(STORAGE)
	stock = storage.get_node("InventoryComponent") as InventoryComponent
	stock.enable_isolated_drone_claims = true
	stock.max_capacity = 20
	if stock.add_item(INGOT, 15) != 15:
		return _stop("Initial stock rejected")
	var dock := PrototypeDroneStorageDock.new()
	storage.add_child(dock)
	dock.position = Vector3.UP * 2.0
	dock.enable_isolated_dock = true
	registry.enable_isolated_site_registry = true
	var staging := BlueprintConstructionMaterialStaging.new()
	scope.add_child(staging)
	staging.enable_isolated_staging = true
	if not staging.configure(stock, PRESS, 5):
		return _stop("Owned staging setup rejected")
	buffer = staging.get_staged_inventory()
	var port := BlueprintConstructionStagingInputPort.new()
	var anchor := Node3D.new()
	scope.add_child(anchor)
	anchor.global_position = site.global_position + Vector3.UP * 2.0
	anchor.add_child(port)
	port.enable_isolated_input = true
	port.show_port_label = false
	if not port.bind_staging(staging) or not job.authorize() or not queue.register_queued_site(site) or not registry.claim_site(site, staging, port):
		return _stop("Original site authorization/staging rejected")
	if not b2.configure_b2(site, storage, staging, port, dock):
		return _stop("configure_b2 rejected")
	b2.enable_c1_pre_pickup_cancel = true
	if not b2.configure_c1():
		return _stop("configure_c1 rejected")
	b2.enable_c2_loaded_cancel = true
	if not b2.configure_c2():
		return _stop("configure_c2 rejected")
	b2.enable_c3_staging_recovery = true
	if not b2.configure_c3(staging, port):
		return _stop("configure_c3 rejected")
	pole = POLE.instantiate() as PrototypePowerStructure
	scope.add_child(pole)
	pole.position = Vector3(8, 0, 0)
	if not b2.configure_c5p_power(pole):
		return _stop("configure_c5p_power rejected")
	b3.enable_b3_builder = true
	b3.enable_c4a_blackout = true
	b3.enable_c4b_terminal_cancel = true
	logistics_home = logistics.global_position
	builder_home = builder.global_position
	logistics_marker = _marker(logistics, Color(0.20, 0.62, 1.0), "LOGISTICS")
	builder_marker = _marker(builder, Color(1.0, 0.50, 0.12), "BUILDER")
	_world_label(hub, "HUB", Vector3(0, 4.0, 0))
	_world_label(storage, "STORAGE", Vector3(0, 3.0, 0))
	_world_label(pole, "POWER RELAY", Vector3(0, 3.8, 0))
	_world_label(site, "PRESS SITE", Vector3(0, 3.0, 0))
	if tick_owner() != b2 or b2.phase != &"c1_ready":
		return _stop("Unexpected prepared owner/phase")
	last_action = &"prepared_authorized_not_dispatched"
	return true

func tick_owner() -> Node:
	if not _live(scope) or not scope.has_meta(TICK_OWNER):
		return null
	var token: Variant = scope.get_meta(TICK_OWNER)
	if not token is WeakRef:
		return null
	var owner: Variant = token.get_ref()
	return owner as Node if _live(owner) else null

func current_phase() -> StringName:
	var owner := tick_owner()
	if _live(b2) and owner == b2:
		return b2.phase
	if _live(b3) and owner == b3:
		return b3.phase
	return &"unavailable"

func is_terminal() -> bool:
	return fault.is_empty() and current_phase() in [&"c1_complete", &"c2_complete", &"c3_complete", &"c4_complete"]

func _terminal_settled() -> bool:
	if not is_terminal() or job == null or not _live(stock) or not _live(buffer) or not _live(escrow) or not _live(scheduler) or not _live(supplier) or not _live(b3) or not _live(logistics) or not _live(builder):
		return false
	if _live(site) or is_instance_valid(site) or stock.get_reserved_amount(INGOT) != 0 or stock.get_reserved_return_space() != 0 or supplier.reservation_count() != 0 or buffer.get_total_amount() != 0 or escrow.held_count() != 0 or scheduler.get_active_count() != 0 or logistics.cargo_amount() != 0 or builder.cargo_amount() != 0:
		return false
	if not logistics.global_position.is_equal_approx(logistics_home) or not builder.global_position.is_equal_approx(builder_home):
		return false
	if scheduler.has_drone_binding(logistics) or scheduler.has_drone_binding(builder):
		return false
	if job.state == ConstructionJob.State.COMPLETE:
		return current_phase() == &"c4_complete" and stock.get_amount(INGOT) == 10 and _live(b3.completed_building)
	return job.state == ConstructionJob.State.CANCELLED and stock.get_amount(INGOT) == 15 and not is_instance_valid(b3.completed_building)

func _can_cancel() -> bool:
	if not _live(site) or job == null or site.job != job:
		return false
	var owner := tick_owner()
	var phase := current_phase()
	return (owner == b2 and (phase in EMPTY_CANCEL or phase in LOADED_CANCEL or phase in STAGED_CANCEL)) or (owner == b3 and phase in BUILDER_CANCEL)

func _capacity_allowed() -> bool:
	return _capacity_window and tick_owner() == b2 and b2.phase == &"c3_cancelled" and _live(stock) and _live(buffer) and stock.get_amount(INGOT) == 10 and stock.get_reserved_return_space() == 0 and stock.get_reserved_amount(INGOT) == 0 and buffer.get_amount(INGOT) == 5 and escrow.held_count() == 0

func can_request(command: StringName) -> bool:
	if not _pending.is_empty() or _driving:
		return false
	if command == &"discard":
		return _live(scope) # Explicitly confirmed disposable world, not a refund.
	if not fault.is_empty() or not _live(scope):
		return false
	if command == &"reset":
		return _terminal_settled()
	if is_terminal():
		return false
	match command:
		&"start":
			return not started and current_phase() == &"c1_ready"
		&"pause":
			return started and running
		&"resume", &"step":
			return started and not running
		&"generator", &"service":
			return _live(hub)
		&"cancel":
			return started and _can_cancel()
		&"block":
			return _capacity_allowed() and stock.max_capacity == 20
		&"restore":
			return _capacity_allowed() and stock.max_capacity == 10
	return false

# UI and smoke use the same queue. No callback mutates gameplay directly.
func request(command: StringName, expected_generation: int) -> bool:
	if expected_generation != generation or not can_request(command):
		return false
	_pending = {"command": command, "generation": expected_generation}
	return true

func _process(delta: float) -> void:
	if not manual_driver:
		_drive_frame(delta)
	_refresh_hud()

func manual_frame(delta: float) -> bool:
	if not manual_driver or is_processing():
		return false
	var ok := _drive_frame(delta)
	_refresh_hud()
	return ok

func _drive_frame(delta: float) -> bool:
	if _driving or not is_finite(delta) or delta < 0.0:
		return false
	_driving = true
	last_frame_quanta = 0
	var ok: bool = true
	if not _pending.is_empty():
		var entry := _pending
		_pending = {}
		if int(entry["generation"]) != generation:
			ok = false
		else:
			ok = _execute(entry["command"])
	elif running and fault.is_empty():
		_accumulator = minf(_accumulator + delta, QUANTUM * MAX_CATCH_UP)
		while running and _accumulator + 0.0000001 >= QUANTUM and last_frame_quanta < MAX_CATCH_UP:
			_accumulator = maxf(0.0, _accumulator - QUANTUM)
			if not _quantum():
				ok = false
				break
			# A genuine queued-free boundary must reach the SceneTree.
			if is_instance_valid(site) and site.is_queued_for_deletion():
				_accumulator = 0.0
				break
	_driving = false
	return ok

func _execute(command: StringName) -> bool:
	if command == &"discard":
		return _prepare()
	if not fault.is_empty():
		return false
	match command:
		&"start":
			started = true
			running = true
			last_action = &"started"
		&"pause":
			running = false
			last_action = &"paused"
		&"resume":
			running = true
			last_action = &"resumed"
		&"step":
			return _quantum()
		&"generator":
			if not _live(hub) or not hub.set_generator_enabled(not hub.generator_enabled):
				return _stop("Generator toggle rejected")
			last_action = &"generator_toggled"
		&"service":
			if not _live(hub):
				return _stop("Hub service unavailable")
			hub.set_service_enabled(not hub.service_enabled)
			last_action = &"service_toggled"
		&"cancel":
			return _cancel()
		&"block", &"restore":
			if not _capacity_allowed():
				return _stop("Recovery capacity window closed")
			stock.max_capacity = 10 if command == &"block" else 20
			last_action = command
		&"reset":
			if not _terminal_settled():
				return false
			return _prepare()
		_:
			return false
	_accumulator = 0.0
	return true

func _cancel() -> bool:
	if not _can_cancel():
		return _stop("Cancel phase/identity unavailable")
	var owner := tick_owner()
	var phase := current_phase()
	var ok: bool = false
	if owner == b2:
		if phase in EMPTY_CANCEL:
			ok = b2.cancel_c1(site, logistics, b2.lease_id)
		elif phase in LOADED_CANCEL:
			ok = b2.cancel_c2(site, logistics, b2.lease_id)
		elif phase in STAGED_CANCEL:
			ok = b2.cancel_c3(site, logistics, b2.lease_id)
	elif owner == b3:
		ok = b3.cancel_c4b(site, builder, b3.receipt_id)
	if not ok:
		return _stop("Cancel rejected at " + String(phase) + " | " + _diagnostics())
	last_action = &"cancel_requested"
	_accumulator = 0.0
	return true

func _diagnostics() -> String:
	var parts: Array[String] = []
	if _live(b2):
		parts.append("B2 %s / %s / %s / %s" % [b2.phase, b2.c5p_empty_diagnostic, b2.c5p_loaded_diagnostic, b2.c5p_staged_diagnostic])
	if _live(b3):
		parts.append("B3 %s / %s / %s" % [b3.phase, b3.c5p_handoff_diagnostic, b3.c5p_runtime_diagnostic])
	return " | ".join(parts)

func _quantum() -> bool:
	if not started or not fault.is_empty() or is_terminal():
		return false
	var owner := tick_owner()
	if not _live(b2) or not _live(b3) or not _live(logistics) or not _live(builder) or owner == null or (owner != b2 and owner != b3):
		return _stop("Missing or foreign single tick owner")
	if is_instance_valid(site) and site.is_queued_for_deletion():
		last_action = &"site_exit_wait"
		return true
	var phase := current_phase()
	var action: StringName = &"rejected"
	var ok: bool = false
	quanta += 1
	last_frame_quanta += 1
	# Only the matching controller receives an operation. No caller motion,
	# work progress, allocation, charge, scheduler or escrow tick.
	if owner == b2:
		match phase:
			&"c1_ready":
				var power := b2.c5p_power_snapshot()
				if not power.get("forecast_available", false):
					action = power.get("reason", &"invalid_authority")
					ok = action in POWER_WAITS
				else:
					ok = b2.c1_reserve()
					action = &"reserved"
			&"c1_reserved":
				ok = b2.c1_launch()
				action = &"launched"
				if not ok and b2.phase in [&"c5p_empty_return", &"c5p_empty_parked"]:
					ok = b2.c5p_empty_diagnostic in POWER_WAITS
					action = &"empty_suspended"
			&"c1_outbound", &"c5p_empty_return", &"c5p_empty_parked", &"c5p_empty_cancelled", &"c1_cancelled":
				ok = b2.step_c1(QUANTUM)
				action = b2.phase
				if b2.phase in [&"c5p_empty_return", &"c5p_empty_parked"] and b2.c5p_empty_diagnostic == &"invalid_authority":
					ok = false
			&"c1_at_pickup":
				ok = b2.c2_collect()
				action = &"collected"
				if not ok and b2.phase in [&"c5p_empty_return", &"c5p_empty_parked"]:
					ok = b2.c5p_empty_diagnostic in POWER_WAITS
					action = &"empty_suspended"
			&"c2_loaded":
				ok = b2.c2_begin_delivery()
				action = &"delivery_started"
				if not ok and b2.phase in [&"c5p_loaded_return", &"c5p_loaded_parked"]:
					ok = b2.c5p_loaded_diagnostic in POWER_WAITS or b2.c5p_loaded_diagnostic == &"receiver_wait"
					action = &"loaded_suspended"
			&"c2_delivery", &"c5p_loaded_return", &"c5p_loaded_parked", &"c2_cancelled":
				action = b2.step_c2(QUANTUM)
				ok = action in [&"delivery", &"loaded_suspended", &"loaded_return", &"loaded_wait", &"loaded_resume", &"recovery", &"recovery_wait", &"complete"]
				if action in [&"loaded_wait", &"loaded_suspended"] and b2.c5p_loaded_diagnostic not in POWER_WAITS and b2.c5p_loaded_diagnostic != &"receiver_wait":
					ok = false
			&"c2_at_delivery":
				ok = b2.c3_unload()
				action = &"unloaded"
				if not ok and b2.phase in [&"c5p_loaded_return", &"c5p_loaded_parked"]:
					ok = b2.c5p_loaded_diagnostic in POWER_WAITS or b2.c5p_loaded_diagnostic == &"receiver_wait"
					action = &"loaded_suspended"
			&"c3_staged":
				ok = b2.c3_reserve_escrow()
				action = &"escrow_sealed"
			&"c3_escrow":
				ok = b2.c3_begin_empty_return()
				action = &"empty_return_started"
			&"c3_return", &"c3_cancelled", &"c3_recovery":
				action = b2.step_c3(QUANTUM)
				ok = action in [&"empty_return", &"escrow_settled", &"escrow_wait", &"ready_recovery", &"destination_wait", &"recovery_started", &"site_flight", &"pickup_wait", &"collected", &"return_started", &"storage_flight", &"unloaded", &"home_flight", &"rearmed"]
				_capacity_window = b2.phase == &"c3_cancelled" and action in [&"ready_recovery", &"destination_wait"]
				# Pause at the real pre-reservation boundary so the player can
				# choose a controlled capacity test before recovery starts.
				if action == &"ready_recovery":
					running = false
					_accumulator = 0.0
			&"c3_docked":
				if b3.phase == &"disabled":
					ok = b3.configure_c4a(pole)
					action = &"builder_configured"
				elif b3.phase == &"c4_ready":
					var status := b3.c5p_handoff_status()
					if status in POWER_WAITS or status == &"ready":
						# start_c4a owns reconciliation; do not wait forever for
						# an allocation that only this guarded API may request.
						ok = b3.start_c4a()
						action = &"builder_admitted"
						if not ok and tick_owner() == b2 and b3.phase == &"c4_ready" and b3.c5p_handoff_committed.is_empty() and b3.c5p_handoff_quarantine.is_empty() and b3.c5p_handoff_diagnostic in POWER_WAITS:
							ok = true
							action = b3.c5p_handoff_diagnostic
	elif owner == b3:
		if phase in [&"c4_flight", &"c4_work", &"c4_parking", &"c4_parked", &"c4_complete_return"]:
			action = b3.step_c4a(QUANTUM)
			ok = action in [&"flight", &"admitted", &"work", &"parking_started", &"parking", &"blackout_wait", &"resumed_flight", &"built", &"complete_return", &"complete"]
			if action == &"blackout_wait" and b3.c5p_runtime_diagnostic == &"invalid_authority":
				ok = false
		elif phase == &"c4b_terminal":
			action = b3.step_c4b(QUANTUM)
			ok = action in [&"terminal_return", &"handed_back"]
	last_action = action
	if not ok or action in BAD_RESULTS or String(b2.phase).contains("quarantine") or String(b3.phase).contains("quarantine"):
		return _stop("%s / %s rejected or unsupported | %s" % [phase, action, _diagnostics()])
	if is_terminal():
		running = false
		_accumulator = 0.0
		if not _terminal_settled():
			return _stop("Terminal outcome failed settlement verification")
	return true

func telemetry() -> Dictionary:
	var result: Dictionary = {"phase": current_phase(), "generation": generation, "action": last_action, "fault": fault, "running": running, "started": started}
	var owner := tick_owner()
	result["owner"] = String(owner.name) if _live(owner) else "unavailable"
	if job != null:
		result["job_state"] = ConstructionJob.State.keys()[job.state]
		result["progress"] = job.get_progress()
	if _live(hub):
		result["generator"] = hub.generator_enabled
		result["service"] = hub.service_enabled
		result["generation_units"] = hub.available_nameplate_generation()
	if _live(b2) and _live(site) and job != null and job.state not in [ConstructionJob.State.COMPLETE, ConstructionJob.State.CANCELLED]:
		result["power"] = b2.c5p_power_snapshot()
	if _live(stock):
		result["stock"] = stock.get_amount(INGOT)
		result["stock_claims"] = stock.get_reserved_amount(INGOT)
		result["return_space"] = stock.get_reserved_return_space()
		result["capacity"] = stock.max_capacity
	if _live(buffer):
		result["staged"] = buffer.get_amount(INGOT)
	if _live(escrow) and _live(b2):
		result["held"] = int(escrow.held_materials(b2._c3_escrow_id).get(INGOT, 0))
	if _live(scheduler):
		result["active_workers"] = scheduler.get_active_count()
	if _live(logistics):
		result["logistics_cargo"] = logistics.cargo_amount()
		result["logistics_state"] = PrototypeConstructionWorkerDrone.FlightState.keys()[logistics.get_flight_state()]
		result["logistics_position"] = logistics.global_position
		result["logistics_at_berth"] = logistics.global_position.is_equal_approx(logistics_home)
	if _live(builder):
		result["builder_cargo"] = builder.cargo_amount()
		result["builder_state"] = PrototypeConstructionWorkerDrone.FlightState.keys()[builder.get_flight_state()]
		result["builder_position"] = builder.global_position
		result["builder_at_berth"] = builder.global_position.is_equal_approx(builder_home)
	if _live(b3):
		result["building_present"] = _live(b3.completed_building)
	result["outcome"] = "Completed" if is_terminal() and job.state == ConstructionJob.State.COMPLETE else ("Cancelled and recovered" if is_terminal() else "Not settled")
	result["diagnostics"] = _diagnostics()
	return result

func _world_label(parent: Node3D, title: String, offset: Vector3) -> void:
	var label := Label3D.new()
	label.text = title
	label.font_size = 32
	label.pixel_size = 0.015
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.no_depth_test = true
	parent.add_child(label)
	label.position = offset

func _marker(drone: Node3D, color: Color, title: String) -> MeshInstance3D:
	var marker := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(0.55, 0.25, 0.55)
	marker.mesh = mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.emission_enabled = true
	material.emission = color
	marker.material_override = material
	drone.add_child(marker)
	_world_label(drone, title, Vector3(0, 0.65, 0))
	return marker

func _create_presentation() -> void:
	var ground := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(26, 18)
	ground.mesh = plane
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.20, 0.24, 0.23)
	ground.material_override = material
	add_child(ground)
	ground.position = Vector3(5, -0.05, 0)
	var sun := DirectionalLight3D.new()
	add_child(sun)
	sun.rotation_degrees = Vector3(-55, -35, 0)
	sun.light_energy = 1.4
	sun.shadow_enabled = true
	var camera := Camera3D.new()
	add_child(camera)
	camera.position = Vector3(5, 15, 18)
	camera.look_at(Vector3(5, 0, 0))
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = 18.0
	camera.h_offset = 3.5
	camera.current = true
	var canvas := CanvasLayer.new()
	add_child(canvas)
	var panel := PanelContainer.new()
	canvas.add_child(panel)
	panel.set_anchors_and_offsets_preset(Control.PRESET_RIGHT_WIDE)
	panel.offset_left = -590
	panel.offset_right = -12
	panel.offset_top = 12
	panel.offset_bottom = -12
	var margin := MarginContainer.new()
	panel.add_child(margin)
	for side: String in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 12)
	var column := VBoxContainer.new()
	margin.add_child(column)
	var title := Label.new()
	title.text = "C5B-A | Press verification"
	title.add_theme_font_size_override("font_size", 26)
	column.add_child(title)
	var grid := GridContainer.new()
	grid.columns = 2
	column.add_child(grid)
	for pair: Array in [[&"start","Start"], [&"pause","Pause"], [&"resume","Resume"], [&"step","Step 0.1 s"], [&"generator","Toggle generator"], [&"service","Toggle hub service"], [&"cancel","Cancel construction"], [&"block","Block recovery"], [&"restore","Restore capacity"], [&"reset","New settled scenario"], [&"discard","Discard test world…"]]:
		var button := Button.new()
		button.text = pair[1]
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.pressed.connect(_ui_request.bind(pair[0]))
		grid.add_child(button)
		_buttons[pair[0]] = button
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	column.add_child(scroll)
	_status = Label.new()
	_status.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_status.add_theme_font_size_override("font_size", 19)
	scroll.add_child(_status)
	_discard_dialog = ConfirmationDialog.new()
	_discard_dialog.title = "Discard isolated test world?"
	_discard_dialog.dialog_text = "This destroys the disposable verification scope and seeds a new one. It is NOT an in-game refund or recovery."
	_discard_dialog.confirmed.connect(_confirm_discard)
	add_child(_discard_dialog)

func _ui_request(command: StringName) -> void:
	if command == &"discard":
		_discard_generation = generation
		_discard_dialog.popup_centered()
	else:
		request(command, generation)

func _confirm_discard() -> void:
	request(&"discard", _discard_generation)

func _refresh_hud() -> void:
	if not _live(_status):
		return
	for command: StringName in _buttons:
		var button: Button = _buttons[command]
		button.disabled = not can_request(command)
		button.tooltip_text = "Available for current phase" if not button.disabled else "Unavailable in this phase, while a command is pending, or while stopped."
	var t := telemetry()
	var p: Dictionary = t.get("power", {})
	var lines: Array[String] = [
		"Prepared = authorized, not dispatched. No battery management.",
		"Simulation: %s | Phase: %s" % ["Running" if running else "Paused", t.phase],
		"Owner: %s | Last: %s" % [t.owner, t.action],
		"Job: %s | Progress: %s" % [t.get("job_state", "unavailable"), "%.1f%%" % (float(t.progress) * 100.0) if t.has("progress") else "unavailable"],
		"Generator: %s | Service: %s | Generation: %s" % [t.get("generator", "unavailable"), t.get("service", "unavailable"), t.get("generation_units", "unavailable")],
		"Hub energized: %s | Site covered: %s" % [p.get("hub_powered", "unavailable"), p.get("site_covered", "unavailable")],
		"Forecast: %s | Actual ready: %s" % [p.get("forecast_available", "unavailable"), p.get("actual_allocation_ready", "unavailable")],
		"Allocated / required: %s / %s | Spare: %s" % [p.get("allocated_units", "unavailable"), p.get("required_units", "unavailable"), p.get("spare_units", "unavailable")],
		"Power reason: %s" % p.get("reason", "unavailable"),
		"Logistics: %s | Cargo: %s | At berth: %s" % [t.get("logistics_state", "unavailable"), t.get("logistics_cargo", "unavailable"), t.get("logistics_at_berth", "unavailable")],
		"Position: %s" % str(t.get("logistics_position", "unavailable")),
		"Builder: %s | Cargo: %s | At berth: %s" % [t.get("builder_state", "unavailable"), t.get("builder_cargo", "unavailable"), t.get("builder_at_berth", "unavailable")],
		"Position: %s" % str(t.get("builder_position", "unavailable")),
		"Stock: %s / %s | Reserved: %s | Return space: %s" % [t.get("stock", "unavailable"), t.get("capacity", "unavailable"), t.get("stock_claims", "unavailable"), t.get("return_space", "unavailable")],
		"Staged: %s | Held escrow: %s | Active workers: %s" % [t.get("staged", "unavailable"), t.get("held", "unavailable"), t.get("active_workers", "unavailable")],
		"Building present: %s | Outcome: %s" % [t.get("building_present", "unavailable"), t.outcome],
		"Recovery pauses at the pre-reservation boundary. Block/restore or resume.",
		"Diagnostics: %s" % t.diagnostics,
		"STOP: " + fault if not fault.is_empty() else "No wrapper fault."
	]
	_status.text = "\n\n".join(lines)
