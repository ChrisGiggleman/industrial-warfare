extends Node3D

# C5B-B opt-in presentation only. The exact original extension owner is the
# sole authority for site creation, work, completion, recovery and retirement.
const SCOPE := preload("res://scenes/core/isolated_power_extension_c5p_b3.tscn")
const POLE := preload("res://data/buildings/prototype_power_pole.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const QUANTUM: float = 0.1
const MAX_CATCH_UP: int = 5
const WORK = [&"reserved", &"outbound", &"at_site", &"returning", &"delivered_docked", &"builder_outbound", &"builder_at_site", &"building"]
const COMPLETION = [&"built_pending_link", &"completion_returning", &"built_wait_link"]
const RECOVERY = [&"cancel_wait_site", &"cancel_builder_return", &"cancel_logistics_return", &"recovery_outbound", &"recovery_collect", &"recovery_loaded_return", &"recovery_deposit"]
const TERMINAL = [&"completed_docked", &"cancelled_docked", &"cancelled"]
const WORK_RESULTS = [&"picked_up", &"flight", &"delivered", &"return", &"builder_handoff", &"builder_flight", &"worker_admitted", &"work", &"built"]
const COMPLETION_RESULTS = [&"site_exit_wait", &"builder_return", &"link_wait", &"completed_docked"]
const RECOVERY_RESULTS = [&"site_exit_wait", &"recovery_started", &"builder_return", &"empty_return", &"recovery_flight", &"collected", &"loaded_return", &"capacity_wait", &"recovered"]

@export var manual_driver: bool = false
var scope: Node3D
var extension_owner: PowerExtensionOwnerC5PB3B
var policy: BoundedPowerExtensionPolicyC5PB3A
var hub: PrototypePowerStructure
var network: ConstructionPowerCoverageNetwork
var stock: InventoryComponent
var buffer: InventoryComponent
var logistics: PowerExtensionLogisticsDroneC5PB3B
var builder: PowerExtensionLogisticsDroneC5PB3B
var escrow: PowerExtensionEscrowC5PB3B
var scheduler: PowerExtensionSlotSchedulerC5PB3B
var logistics_marker: MeshInstance3D
var builder_marker: MeshInstance3D
var generation: int = 1
var mission_generation: int = 0
var candidate_x: int = 6
var running: bool = false
var synchronized: bool = false
var disposed: bool = false
var fault: String = ""
var last_action: StringName = &"initializing"
var quanta: int = 0
var last_frame_quanta: int = 0
var _accumulator: float = 0.0
var _driving: bool = false
var _pending: Dictionary = {}
var _owner_ref: WeakRef
var _sync_serial: int = 0
var _capacity_window: bool = false
var _status: Label
var _buttons: Dictionary = {}
var _candidate_input: SpinBox
var _ghost: MeshInstance3D
var _ghost_material: StandardMaterial3D
var _lines: ImmediateMesh
var _discard_dialog: ConfirmationDialog
var _discard_generation: int = -1
var _discard_mission: int = -1

func _ready() -> void:
	set_process(not manual_driver)
	_create_presentation()
	if not _prepare():
		_refresh_hud()
		return
	_sync_geometry()

func _live(value: Variant) -> bool:
	return is_instance_valid(value) and value is Node and value.is_inside_tree() and not value.is_queued_for_deletion()

func _stop(reason: String) -> bool:
	fault = reason
	running = false
	_accumulator = 0.0
	_pending.clear()
	push_warning("C5B-B: " + reason)
	return false

func _prepare() -> bool:
	scope = SCOPE.instantiate() as Node3D
	add_child(scope)
	extension_owner = scope.get_node("ExtensionOwner") as PowerExtensionOwnerC5PB3B
	policy = scope.get_node("ExtensionPolicy") as BoundedPowerExtensionPolicyC5PB3A
	hub = scope.get_node("MainHub") as PrototypePowerStructure
	network = scope.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	stock = hub.get_node("InventoryComponent") as InventoryComponent
	if not network.register_node(hub.get_power_node()):
		return _stop("Root registration failed")
	policy.enable_bounded_power_extensions = true
	if not policy.configure(extension_owner, hub, network):
		return _stop("Exact bounded placement policy failed")
	stock.max_capacity = 10
	if stock.get_total_amount() != 0 or stock.add_item(INGOT, 10) != 10:
		return _stop("One-time fixture seed failed")
	extension_owner.enable_extension_logistics = true
	extension_owner.enable_extension_construction = true
	extension_owner.enable_extension_completion = true
	extension_owner.enable_extension_recovery = true
	extension_owner.enable_extension_sequential = true
	if not extension_owner.configure_logistics() or not extension_owner._latched or not extension_owner.construction_latched() or not extension_owner.completion_latched() or not extension_owner.recovery_latched() or not extension_owner.sequential_latched() or not policy.is_latched():
		return _stop("Extension prerequisite latches failed")
	buffer = extension_owner._buffer
	logistics = extension_owner._drone
	builder = extension_owner._builder
	escrow = extension_owner._escrow
	scheduler = extension_owner._scheduler
	_owner_ref = weakref(extension_owner)
	logistics_marker = _marker(logistics, Color(0.20, 0.62, 1.0), "LOGISTICS")
	builder_marker = _marker(builder, Color(1.0, 0.50, 0.12), "BUILDER")
	_world_label(hub, "HUB x0", Vector3(0, 3.4, 0))
	last_action = &"prepared"
	return _check_invariants()

# Wait real frames, not simulated time. Invalidate pending geometry proof
# on every site creation/exit; no catch-up across a synchronization barrier.
func _sync_geometry() -> void:
	synchronized = false
	_accumulator = 0.0
	_sync_serial += 1
	var serial: int = _sync_serial
	for i: int in range(2):
		await get_tree().physics_frame
		await get_tree().process_frame
		if serial != _sync_serial or disposed or not _live(scope):
			return
	synchronized = true
	_refresh_hud()

func tick_owner() -> PowerExtensionOwnerC5PB3B:
	if disposed or not _live(scope) or scope.scene_file_path != SCOPE.resource_path or scope.get_parent() != self or _owner_ref == null:
		return null
	var actual := _owner_ref.get_ref() as PowerExtensionOwnerC5PB3B
	if not _live(actual) or actual != extension_owner or scope.get_node_or_null("ExtensionOwner") != actual:
		return null
	return actual

func _services_live() -> bool:
	if tick_owner() == null or not _live(stock) or not _live(buffer) or not _live(escrow) or not _live(scheduler) or not _live(logistics) or not _live(builder) or not _live(network) or not _live(policy) or not _live(hub):
		return false
	return scope.get_node_or_null("MainHub") == hub and scope.get_node_or_null("PowerNetwork") == network and scope.get_node_or_null("ExtensionPolicy") == policy and scope.get_node_or_null("ExtensionLogisticsDrone") == logistics and scope.get_node_or_null("ExtensionBuilderDrone") == builder and scope.get_node_or_null("ExtensionStagedBuffer") == buffer and scope.get_node_or_null("ExtensionEscrow") == escrow and scope.get_node_or_null("ExtensionSlotScheduler") == scheduler and hub.get_node_or_null("InventoryComponent") == stock and extension_owner._stock == stock and extension_owner._buffer == buffer and extension_owner._drone == logistics and extension_owner._builder == builder and extension_owner._escrow == escrow and extension_owner._scheduler == scheduler and extension_owner._hub == hub and extension_owner._network == network and extension_owner._policy == policy

func current_phase() -> StringName:
	var actual := tick_owner()
	return actual.phase if actual != null else &"unavailable"

func placement() -> Transform3D:
	var snapped: Vector3 = FactoryGrid.snap_building_origin(Vector3(float(candidate_x), 0.0, 0.0), POLE.footprint_tiles)
	return Transform3D(Basis.IDENTITY, snapped)

func preview() -> Dictionary:
	if not synchronized or not _live(policy) or tick_owner() == null:
		return {"allowed": false, "reason": &"geometry_pending", "anchor": null}
	return policy.preview(extension_owner, POLE, placement())

func _active() -> bool:
	var phase := current_phase()
	return phase in WORK or phase in COMPLETION or phase in RECOVERY

func _capacity_allowed() -> bool:
	return _capacity_window and current_phase() == &"recovery_deposit" and not running and _live(stock) and _live(logistics) and extension_owner.historical_consumed_amount() == 0 and stock.get_amount(INGOT) == 8 and stock.get_reserved_amount(INGOT) == 0 and logistics.cargo_amount() == 2 and logistics.global_position == extension_owner._home

func can_request(command: StringName) -> bool:
	if _driving or not _pending.is_empty():
		return false
	if command == &"discard":
		return not disposed and _live(scope)
	if disposed or not fault.is_empty() or not _services_live():
		return false
	if command == &"select":
		return true
	if not synchronized:
		return command == &"pause" and running
	match command:
		&"build":
			return current_phase() == &"idle" and stock.get_unreserved_amount(INGOT) >= PowerExtensionOwnerC5PB3B.BILL and bool(preview().get("allowed", false))
		&"pause":
			return running
		&"resume", &"step":
			return not running and _active()
		&"generator", &"service":
			return _live(hub)
		&"cancel":
			return current_phase() in WORK and _live(extension_owner.site) and extension_owner.job != null and extension_owner.site.job == extension_owner.job
		&"next":
			return current_phase() in TERMINAL and extension_owner._reset_ready(extension_owner._ticket, extension_owner.job)
		&"block":
			return _capacity_allowed() and stock.max_capacity == 10
		&"restore":
			return _capacity_allowed() and stock.max_capacity == 8
	return false

# All mutations are queued, including selection. Both scope and exact
# mission identity are captured, not merely a command name.
func request(command: StringName, expected_generation: int, expected_mission: int, selected_x: int = -1) -> bool:
	if expected_generation != generation or expected_mission != mission_generation or not can_request(command):
		return false
	if command == &"select" and (selected_x < 0 or selected_x > 23):
		return false
	_pending = {"command": command, "generation": expected_generation, "mission": expected_mission, "x": selected_x}
	if tick_owner() != null:
		_pending["ticket"] = extension_owner._ticket
		_pending["job"] = extension_owner.job
	return true

func _process(delta: float) -> void:
	_drive_frame(delta)
	_refresh_hud()

func manual_frame(delta: float) -> bool:
	if not manual_driver:
		return false
	var result: bool = _drive_frame(delta)
	_refresh_hud()
	return result

func _drive_frame(delta: float) -> bool:
	if _driving or not is_finite(delta) or delta < 0.0:
		return false
	last_frame_quanta = 0
	_driving = true
	var result: bool = _drive_impl(delta)
	_driving = false
	return result

func _drive_impl(delta: float) -> bool:
	if not _pending.is_empty():
		var queued: Dictionary = _pending
		_pending = {}
		if queued.generation != generation or queued.mission != mission_generation:
			return true
		var command: StringName = queued.command
		if command != &"discard" and (tick_owner() == null or queued.get("ticket") != extension_owner._ticket or queued.get("job") != extension_owner.job):
			if tick_owner() == null:
				return _stop("Queued command lost its exact owner")
			return true
		if command != &"discard" and (not _services_live() or not extension_owner._identity()):
			return _stop("Command lost its exact scope or services")
		# Command frame never also runs the automatic lane.
		return _execute(command, int(queued.x))
	if disposed or not fault.is_empty():
		return fault.is_empty()
	if not _services_live():
		return _stop("Exact extension owner or service unavailable")
	if not synchronized or not running:
		_accumulator = 0.0
		return true
	_accumulator = minf(_accumulator + delta, QUANTUM * MAX_CATCH_UP)
	while _accumulator + 0.000001 >= QUANTUM and last_frame_quanta < MAX_CATCH_UP and synchronized and running:
		_accumulator = maxf(0.0, _accumulator - QUANTUM)
		if not _quantum():
			return false
	return true

func _execute(command: StringName, selected_x: int) -> bool:
	match command:
		&"discard":
			running = false
			disposed = true
			synchronized = false
			generation += 1
			mission_generation += 1
			_sync_serial += 1
			_pending.clear()
			_accumulator = 0.0
			if _live(scope):
				scope.queue_free()
			last_action = &"discarded_no_refund"
			return true
		&"select":
			candidate_x = selected_x
			last_action = &"selected"
		&"build":
			if not synchronized or current_phase() != &"idle":
				return true
			var result: Dictionary = preview()
			if not bool(result.get("allowed", false)) or stock.get_unreserved_amount(INGOT) < PowerExtensionOwnerC5PB3B.BILL:
				last_action = &"admission_denied"
				return true
			if not extension_owner.begin(placement()):
				if extension_owner.phase == &"idle" and extension_owner._ticket == null and extension_owner.job == null:
					last_action = &"admission_denied"
					return true
				return _stop("Partial or rejected mission admission: %s" % extension_owner.diagnostic)
			mission_generation += 1
			_capacity_window = false
			running = false # Deliberately allow pre-pickup cancellation.
			last_action = &"reserved"
			_sync_geometry()
		&"pause":
			running = false
			_accumulator = 0.0
			last_action = &"paused"
		&"resume":
			if synchronized and _active():
				running = true
				_accumulator = 0.0
				last_action = &"resumed"
		&"step":
			if synchronized and not running and _active():
				return _quantum()
		&"generator":
			if not hub.set_generator_enabled(not hub.generator_enabled):
				return _stop("Generator toggle rejected")
			last_action = &"generator_toggled"
		&"service":
			hub.set_service_enabled(not hub.service_enabled)
			last_action = &"service_toggled"
		&"cancel":
			if current_phase() not in WORK or not extension_owner.cancel_extension():
				return _stop("Cancellation rejected: %s" % extension_owner.diagnostic)
			last_action = &"cancel_requested"
			if current_phase() == &"cancelled":
				running = false
			_sync_geometry()
		&"next":
			if not synchronized or not extension_owner._reset_ready(extension_owner._ticket, extension_owner.job):
				return _stop("Guarded retirement no longer ready")
			if not extension_owner.reset_for_next_mission(extension_owner._ticket, extension_owner.job):
				return _stop("Guarded retirement failed: %s" % extension_owner.diagnostic)
			mission_generation += 1
			running = false
			_accumulator = 0.0
			_capacity_window = false
			last_action = &"next_mission"
		&"block", &"restore":
			if not _capacity_allowed() or stock.max_capacity != (10 if command == &"block" else 8):
				return _stop("Recovery capacity window changed")
			stock.max_capacity = 8 if command == &"block" else 10
			last_action = &"capacity_blocked" if command == &"block" else &"capacity_restored"
		_:
			return _stop("Unsupported command")
	return _check_invariants()

func _quantum() -> bool:
	var actual := tick_owner()
	if actual == null or not synchronized or not _services_live() or not actual._identity():
		return _stop("Tick extension_owner or scope identity invalid")
	var phase: StringName = actual.phase
	var l: Vector3 = logistics.global_position
	var b: Vector3 = builder.global_position
	var result: StringName = &"rejected"
	var accepted: bool = false
	if phase in WORK:
		result = actual.step(QUANTUM)
		accepted = result in WORK_RESULTS
	elif phase in COMPLETION:
		result = actual.step_completion(QUANTUM)
		accepted = result in COMPLETION_RESULTS
	elif phase in RECOVERY:
		result = actual.step_recovery(QUANTUM)
		accepted = result in RECOVERY_RESULTS
	else:
		return _stop("Unexpected active phase: %s" % phase)
	quanta += 1
	last_frame_quanta += 1
	last_action = result
	if not accepted or actual.phase == &"quarantine":
		return _stop("%s -> %s | %s" % [phase, result, actual.diagnostic])
	if not _live(logistics) or not _live(builder) or logistics.global_position.distance_to(l) > 0.2001 or builder.global_position.distance_to(b) > 0.2001:
		return _stop("Physical flight bound exceeded")
	if not _check_invariants():
		return false
	if result == &"built" or result == &"site_exit_wait":
		_sync_geometry()
	if actual.phase == &"recovery_deposit" and phase != &"recovery_deposit" and actual.historical_consumed_amount() == 0 and stock.get_amount(INGOT) == 8:
		_capacity_window = true
		running = false
		_accumulator = 0.0
	if result == &"capacity_wait" or result == &"link_wait" or actual.phase in TERMINAL:
		running = false
		_accumulator = 0.0
	if actual.phase in TERMINAL:
		_capacity_window = false
	return true

func _check_invariants() -> bool:
	if not _services_live():
		return _stop("Custody service unavailable")
	var total: int = stock.get_amount(INGOT) + buffer.get_amount(INGOT) + logistics.cargo_amount() + builder.cargo_amount() + escrow.held_amount() + escrow.committed_amount() + extension_owner.historical_consumed_amount()
	if total != 10 or builder.cargo_amount() != 0 or scheduler.active_count() > 1 or extension_owner.phase == &"quarantine":
		return _stop("Custody/worker invariant failed: total=%s diagnostic=%s" % [total, extension_owner.diagnostic])
	return true

func telemetry() -> Dictionary:
	var t: Dictionary = {"phase": current_phase(), "action": last_action, "fault": fault, "running": running, "synchronized": synchronized, "generation": generation, "mission_generation": mission_generation, "candidate": candidate_x}
	if tick_owner() == null:
		return t
	t["owner"] = String(extension_owner.name)
	t["diagnostic"] = extension_owner.diagnostic
	t["registered"] = extension_owner._completion_registered
	t["linked"] = extension_owner._completion_linked
	t["missions"] = extension_owner.completed_mission_count()
	t["archived_missions"] = extension_owner._mission_history.size()
	t["historical"] = extension_owner.historical_consumed_amount()
	if extension_owner.job != null:
		t["job_state"] = ConstructionJob.State.keys()[extension_owner.job.state]
		t["progress"] = extension_owner.job.get_progress()
	if _live(stock):
		t["stock"] = stock.get_amount(INGOT)
		t["capacity"] = stock.max_capacity
		t["reserved"] = stock.get_reserved_amount(INGOT)
	if _live(buffer):
		t["staged"] = buffer.get_amount(INGOT)
	if _live(escrow):
		t["held"] = escrow.held_amount()
		t["committed"] = escrow.committed_amount()
		t["recovered_receipt"] = escrow.recovered_amount()
	if _live(scheduler):
		t["active_workers"] = scheduler.active_count()
	if _live(logistics):
		t["logistics_cargo"] = logistics.cargo_amount()
		t["logistics_position"] = logistics.global_position
		t["logistics_at_berth"] = logistics.global_position == extension_owner._home
	if _live(builder):
		t["builder_cargo"] = builder.cargo_amount()
		t["builder_position"] = builder.global_position
		t["builder_at_berth"] = builder.global_position == extension_owner._builder_home
	if _live(hub):
		t["generator"] = hub.generator_enabled
		t["service"] = hub.service_enabled
		t["generation_units"] = hub.available_nameplate_generation()
	if _live(network):
		t["nodes"] = network._nodes.size()
		t["edges"] = network._edges.size()
		var energized_nodes: Array[ConstructionPowerNetworkNode] = network.get_energized_nodes()
		t["energized"] = energized_nodes.size()
		var node_positions: PackedStringArray = []
		for ref: WeakRef in network._nodes:
			var node := ref.get_ref() as ConstructionPowerNetworkNode
			if _live(node):
				node_positions.append("x%.1f:%s" % [node.global_position.x, "ON" if energized_nodes.has(node) else "OFF"])
			else:
				node_positions.append("unavailable")
		t["node_states"] = " ".join(node_positions)
	if _live(policy):
		t["provenance"] = policy.completed_relay_count()
	if t.has_all(["stock", "staged", "held", "committed", "historical", "logistics_cargo", "builder_cargo"]):
		t["total"] = t.stock + t.staged + t.held + t.committed + t.historical + t.logistics_cargo + t.builder_cargo
	return t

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
	plane.size = Vector2(31, 12)
	ground.mesh = plane
	var ground_mat := StandardMaterial3D.new()
	ground_mat.albedo_color = Color(0.18, 0.23, 0.24)
	ground.material_override = ground_mat
	add_child(ground)
	ground.position = Vector3(11.5, -0.05, 0)
	for x: int in range(24):
		var tick := MeshInstance3D.new()
		var tile := BoxMesh.new()
		tile.size = Vector3(0.035, 0.02, 3.0)
		tick.mesh = tile
		add_child(tick)
		tick.position = Vector3(float(x), 0.0, 0)
		if x in [0, 6, 8, 9, 14, 22, 23]:
			_world_label(tick, str(x), Vector3(0, 0.1, 2.0))
	var sun := DirectionalLight3D.new()
	add_child(sun)
	sun.rotation_degrees = Vector3(-55, -25, 0)
	sun.light_energy = 1.4
	var camera := Camera3D.new()
	add_child(camera)
	camera.position = Vector3(11.5, 18, 24)
	camera.look_at(Vector3(11.5, 0, 0))
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = 25
	camera.h_offset = -6.0
	camera.current = true
	_ghost = MeshInstance3D.new()
	var ghost_mesh := BoxMesh.new()
	ghost_mesh.size = Vector3(0.95, 0.05, 0.95)
	_ghost.mesh = ghost_mesh
	_ghost_material = StandardMaterial3D.new()
	_ghost_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_ghost.material_override = _ghost_material
	add_child(_ghost)
	_lines = ImmediateMesh.new()
	var link_view := MeshInstance3D.new()
	link_view.mesh = _lines
	var line_material := StandardMaterial3D.new()
	line_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	line_material.vertex_color_use_as_albedo = true
	link_view.material_override = line_material
	add_child(link_view)
	var canvas := CanvasLayer.new()
	add_child(canvas)
	var panel := PanelContainer.new()
	canvas.add_child(panel)
	panel.set_anchors_and_offsets_preset(Control.PRESET_LEFT_WIDE)
	panel.offset_left = 8
	panel.offset_top = 8
	panel.offset_right = 400
	panel.offset_bottom = -8
	var scroll := ScrollContainer.new()
	panel.add_child(scroll)
	var stack := VBoxContainer.new()
	stack.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(stack)
	var heading := Label.new()
	heading.text = "C5B-B | Bounded power extension"
	stack.add_child(heading)
	_status = Label.new()
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_status.custom_minimum_size.x = 350
	stack.add_child(_status)
	var position_row := HBoxContainer.new()
	stack.add_child(position_row)
	var position_label := Label.new()
	position_label.text = "Candidate x (z=0):"
	position_row.add_child(position_label)
	_candidate_input = SpinBox.new()
	_candidate_input.min_value = 0
	_candidate_input.max_value = 23
	_candidate_input.step = 1
	_candidate_input.value = candidate_x
	position_row.add_child(_candidate_input)
	_candidate_input.value_changed.connect(_select_from_input)
	var shortcuts := HBoxContainer.new()
	stack.add_child(shortcuts)
	for x: int in [6, 8, 9, 14, 22, 23]:
		var shortcut := Button.new()
		shortcut.text = str(x)
		shortcuts.add_child(shortcut)
		shortcut.pressed.connect(_select_candidate.bind(x))
	var controls := GridContainer.new()
	controls.columns = 2
	stack.add_child(controls)
	for pair: Array in [[&"build", "Build extension (paused)"], [&"pause", "Pause"], [&"resume", "Resume"], [&"step", "Step 0.1 s"], [&"generator", "Toggle generator"], [&"service", "Toggle hub service"], [&"cancel", "Cancel extension"], [&"block", "Block recovery at 8"], [&"restore", "Restore capacity to 10"], [&"next", "Next Extension"], [&"discard", "Discard test world..."]]:
		var button := Button.new()
		button.text = pair[1]
		controls.add_child(button)
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var command: StringName = pair[0]
		button.pressed.connect(_ui_request.bind(command))
		_buttons[command] = button
	_discard_dialog = ConfirmationDialog.new()
	_discard_dialog.title = "Discard isolated verification world?"
	_discard_dialog.dialog_text = "Abandon the entire test world, including outstanding custody. This is not a refund. Relaunch F6 for a new world."
	canvas.add_child(_discard_dialog)
	_discard_dialog.confirmed.connect(_confirm_discard)

func _select_from_input(value: float) -> void:
	_select_candidate(int(value))

func _select_candidate(x: int) -> void:
	request(&"select", generation, mission_generation, x)

func _ui_request(command: StringName) -> void:
	if command == &"discard":
		if can_request(command):
			_discard_generation = generation
			_discard_mission = mission_generation
			_discard_dialog.popup_centered()
		return
	request(command, generation, mission_generation)

func _confirm_discard() -> void:
	request(&"discard", _discard_generation, _discard_mission)

func _vertex_line(a: Vector3, b: Vector3, color: Color) -> void:
	_lines.surface_set_color(color)
	_lines.surface_add_vertex(a)
	_lines.surface_set_color(color)
	_lines.surface_add_vertex(b)

func _draw_preview(p: Dictionary) -> void:
	_ghost.visible = not disposed
	_ghost.position = placement().origin + Vector3.UP * 0.07
	_ghost_material.albedo_color = Color(0.2, 0.9, 0.35) if p.get("allowed", false) else Color(0.95, 0.2, 0.2)
	_lines.clear_surfaces()
	if not _live(network) or disposed:
		return
	# Build visual lines only from the actual registered edge records.
	var segments: Array = []
	for edge: Dictionary in network._edges:
		var a := edge["a"].get_ref() as ConstructionPowerNetworkNode
		var b := edge["b"].get_ref() as ConstructionPowerNetworkNode
		if _live(a) and _live(b):
			var color := Color(0.3, 0.95, 0.45) if network.is_energized(a) and network.is_energized(b) else Color(0.62, 0.65, 0.72)
			segments.append([a.global_position + Vector3.UP * 1.0, b.global_position + Vector3.UP * 1.0, color])
	var node := p.get("node") as ConstructionPowerNetworkNode
	if p.get("allowed", false) and _live(node):
		var a: Vector3 = node.global_position + Vector3.UP * 0.15
		var b: Vector3 = placement().origin + Vector3.UP * 0.15
		for i: int in range(12):
			segments.append([a.lerp(b, float(i) / 12.0), a.lerp(b, (float(i) + 0.5) / 12.0), Color(1, 0.78, 0.2)])
	if segments.is_empty():
		return
	_lines.surface_begin(Mesh.PRIMITIVE_LINES)
	for segment: Array in segments:
		_vertex_line(segment[0], segment[1], segment[2])
	_lines.surface_end()

func _refresh_hud() -> void:
	if not is_instance_valid(_status):
		return
	var t: Dictionary = telemetry()
	var p: Dictionary = preview()
	var anchor: String = "none"
	if _live(p.get("anchor")):
		anchor = "%s at %s" % [p.anchor.name, p.anchor.global_position]
	var lines: PackedStringArray = [
		"Phase: %s | %s" % [t.phase, "RUN" if running else "PAUSE"],
		"Action: %s | Sync: %s" % [last_action, synchronized],
		"Owner: %s | Diagnostic: %s" % [t.get("owner", "unavailable"), t.get("diagnostic", "unavailable")],
		"Fault: %s" % (fault if not fault.is_empty() else "none"),
		"Placement x%d: %s" % [candidate_x, p.get("reason")],
		"Anchor: %s | Distance: %s / %s" % [anchor, p.get("distance", "unavailable"), p.get("limit", "unavailable")],
		"Job: %s | Progress: %s" % [t.get("job_state", "none"), t.get("progress", "unavailable")],
		"Generator: %s | Service: %s | Output: %s" % [t.get("generator", "unavailable"), t.get("service", "unavailable"), t.get("generation_units", "unavailable")],
		"Nodes / edges / energized: %s / %s / %s" % [t.get("nodes", "?"), t.get("edges", "?"), t.get("energized", "?")],
		"Registered nodes: %s" % t.get("node_states", "unavailable"),
		"Current relay registered / linked: %s / %s | Provenance: %s" % [t.get("registered", "?"), t.get("linked", "?"), t.get("provenance", "?")],
		"Missions / archived: %s / %s" % [t.get("missions", "?"), t.get("archived_missions", "?")],
		"Stock / capacity: %s / %s | Reserved: %s" % [t.get("stock", "?"), t.get("capacity", "?"), t.get("reserved", "?")],
		"Staged / held / committed: %s / %s / %s" % [t.get("staged", "?"), t.get("held", "?"), t.get("committed", "?")],
		"Historical consumed: %s | Recovered receipt: %s" % [t.get("historical", "?"), t.get("recovered_receipt", "?")],
		"Logistics: %s | Cargo: %s | Berth: %s" % [t.get("logistics_position", "?"), t.get("logistics_cargo", "?"), t.get("logistics_at_berth", "?")],
		"Builder: %s | Cargo: %s | Berth: %s" % [t.get("builder_position", "?"), t.get("builder_cargo", "?"), t.get("builder_at_berth", "?")],
		"Workers: %s | Accounted: %s / 10" % [t.get("active_workers", "?"), t.get("total", "?")],
		"Green/red = placement; gold dashed = proposal; solid green/gray = actual link."
	]
	_status.text = "\n".join(lines)
	_candidate_input.set_value_no_signal(candidate_x)
	for command: Variant in _buttons:
		_buttons[command].disabled = not can_request(command)
	_draw_preview(p)
