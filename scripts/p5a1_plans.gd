extends Node3D

# Plans are spatial intentions only. Only the live authority owns a job,
# a reservation, a drone assignment or a power request.
@export var expanded_testing := false
@onready var authority := $"../OrdinaryConstructionAuthority"
@onready var adapter := $"../WorldInteraction"
@onready var driver := $"../InteractiveConstructionDriver"
@onready var ledger := $"../ReservationVerification"
@onready var hub := $"../MainHub"
@onready var status := $"../Commander/Display/QueueStatus" as Label

var pending: Array[Dictionary] = []
var dispatch: Dictionary = {}
var submitting: Dictionary = {}
var serial := 0
var preview_hint := ""
var links := preload("res://scripts/components/conveyor_plan_links.gd").new()

func belt_hint(pose: Transform3D) -> String:
	return links.hint(pose)

func _track_plan(plan: Dictionary, owner: Node) -> void:
	if get_parent().scene_file_path == authority.P5C_WORLD and plan.definition == authority.BELT and plan.route.kind == "auto":
		if owner == plan.marker and not plan.has("arrow"):
			var arrow := Label3D.new()
			arrow.billboard = BaseMaterial3D.BILLBOARD_ENABLED
			arrow.font_size = 64
			arrow.outline_size = 12
			arrow.pixel_size = 0.006
			arrow.no_depth_test = true
			arrow.position.y = 0.13
			owner.add_child(arrow)
			plan.arrow = arrow
			plan.label.position.y = 0.54
		links.track(plan.pose, owner, plan if owner == plan.marker else {})

func radius() -> float:
	if expanded_testing:
		for path in ["../PrototypeZombieTarget", "../PrototypeMovingZombie"]:
			var target := get_node_or_null(path)
			if target == null or target.get_script() != null or target.get_child_count() != 0 or target.process_mode != Node.PROCESS_MODE_DISABLED:
				return 4.5
		return 12.0
	# Historical inherited scenes retain their original authored Hub.
	return 9.0 if get_parent().scene_file_path == "res://scenes/core/main_gameplay_p5c.tscn" else 4.5

func _enter_tree() -> void:
	var reach := radius()
	if reach != 4.5:
		$"../MainHub".get_power_node().coverage_radius = reach

func _bounds(definition: BuildingDefinition, pose: Transform3D) -> Rect2:
	var turns := 1 if absf(pose.basis.x.z) > 0.5 else 0
	var size := Vector2(FactoryGrid.rotated_footprint(definition.footprint_tiles, turns))
	if definition == authority.LARGE:
		size = Vector2(1.8, 1.8)
	return Rect2(Vector2(pose.origin.x, pose.origin.z) - size * 0.5, size)

func _covered(rect: Rect2) -> bool:
	var grid := get_parent().get_node_or_null("Distribution")
	if grid != null:
		return grid.covered(rect)
	var source: Vector3 = hub.get_power_node().global_position
	var center := Vector2(source.x, source.z)
	return ((rect.get_center() - center).abs() + rect.size * 0.5).length() <= radius()

func preview(definition: BuildingDefinition, pose: Transform3D) -> bool:
	preview_hint = "Construction unavailable"
	if not is_node_ready() or authority._quarantined or authority.mission_spec(definition).is_empty():
		return false
	if not authority._plan_geometry(pose, null, definition):
		preview_hint = "Blocked footprint or invalid grid position"
		return false
	var rect := _bounds(definition, pose)
	for plan in pending:
		if rect.grow(-0.001).intersects(plan.rect):
			preview_hint = "Plan #%d occupies this space" % plan.id
			return false
	var active: ConstructionSite = authority._original_site()
	if is_instance_valid(active) and rect.grow(-0.001).intersects(_bounds(active.target_definition, active.global_transform)):
		preview_hint = "Construction site occupies this space"
		return false
	if not _covered(rect):
		var grid := get_parent().get_node_or_null("Distribution")
		preview_hint = "Outside power coverage" if grid == null else ("Needs Hub grid link" if grid.reachable(rect) else "Beyond station reach")
		return false
	preview_hint = "Covered  (%.1f, %.1f)" % [pose.origin.x, pose.origin.z]
	if authority.electric(definition):
		preview_hint += " · 1 ingot · relay" if definition == authority.POLE else " · 4 ingots · solar 8 in daylight"
	return true

func place(definition: BuildingDefinition, pose: Transform3D, route: Dictionary, direct: bool) -> StringName:
	if not preview(definition, pose) or ledger.read_bill(definition).is_empty():
		return &"blocked"
	serial += 1
	var rect := _bounds(definition, pose)
	var marker := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = Vector3(rect.size.x - 0.06, 0.09, rect.size.y - 0.06)
	var tint := StandardMaterial3D.new()
	tint.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	tint.albedo_color = Color(0.08, 0.68, 1, 0.58)
	box.material = tint
	marker.mesh = box
	add_child(marker)
	marker.global_position = pose.origin + Vector3.UP * 0.08
	var label := Label3D.new()
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.font_size = 28
	label.pixel_size = 0.004
	label.no_depth_test = true
	label.position.y = 0.25
	marker.add_child(label)
	# Adjacent straight pieces discover open neighbors only at paid insertion.
	if route.get("kind") in ["port", "snap", "bridge"]:
		route = {"kind": "auto"}
	route.make_read_only()
	pending.append({"id": serial, "definition": definition, "pose": pose, "route": route,
		"rect": rect, "marker": marker, "label": label, "authorized": direct, "order": 0, "key": RefCounted.new()})
	if direct:
		_authorize(pending.back())
	_track_plan(pending.back(), marker)
	return &"queued" if direct else &"planned"

func point_action(cancel: bool) -> bool:
	var camera := adapter.camera as Camera3D
	if not is_instance_valid(camera):
		return false
	var cursor := get_viewport().get_mouse_position()
	var hit = Plane(Vector3.UP, 0).intersects_ray(camera.project_ray_origin(cursor), camera.project_ray_normal(cursor))
	if hit == null:
		return false
	for plan in pending:
		if plan.rect.has_point(Vector2(hit.x, hit.z)):
			if cancel:
				if ledger.freight.records.has(plan.key) and not ledger.freight.records[plan.key].cancelled and not ledger.freight.cancel(ledger, plan.key):
					return false
				plan.marker.queue_free()
				pending.erase(plan)
			else:
				_authorize(plan)
			return true
	return false

func authorize_all() -> int:
	var count := 0
	for plan in pending:
		if not plan.authorized:
			_authorize(plan)
			count += 1
	return count

func promoting(definition: BuildingDefinition, pose: Transform3D) -> bool:
	return not dispatch.is_empty() and dispatch.authorized and dispatch.definition == definition and dispatch.pose == pose and pending.has(dispatch)

func _submit(plan: Dictionary) -> void:
	dispatch = plan
	var site: ConstructionSite = adapter._create_blueprint_site(plan.definition, plan.pose)
	dispatch = {}
	if not is_instance_valid(site):
		plan.label.text = "#%d  Site blocked" % plan.id
		return
	if plan.has("replaces"):
		site.job.set_meta(&"replaces",plan.replaces)
	if plan.definition == authority.SILO:
		site.job.set_meta(&"silo_order", plan.id)
	pending.erase(plan)
	plan.marker.visible = false
	submitting = plan
	submitting.site = weakref(site)
	_track_plan(plan, site)
	adapter._authorize_blueprint_site(site)

func _settle_request() -> void:
	# Stock can change between promotion and the driver's physics tick.
	# Retire a rejected pristine site through ordinary cancellation and
	# keep its original priority. Never resubmit after player cancellation.
	var site: ConstructionSite = submitting.site.get_ref()
	if not is_instance_valid(site) or driver._intent.get("action") == &"cancel" or authority._authorized_unclaimed or site.job.state != ConstructionJob.State.PLANNED:
		submitting.marker.queue_free()
		submitting = {}
	elif driver._intent.is_empty() and adapter._cancel_blueprint_site(site):
		if ledger.freight.assigned.get("key") == submitting.key:
			ledger.freight.assigned = {}
		submitting.marker.visible = true
		var index := 0
		while index < pending.size() and pending[index].id < submitting.id:
			index += 1
		pending.insert(index, submitting)
		_track_plan(submitting, submitting.marker)
		submitting = {}

func _physics_process(_delta: float) -> void:
	if not submitting.is_empty():
		_settle_request()
	if get_parent().scene_file_path == authority.P5C_WORLD:
		_independent(hub.available_nameplate_generation() > 0 and $"../PowerAllocator".spare_generation_for(hub.get_power_node()) >= 7)
	else:
		_sequential()
	status.text = "Power radius %.1f   •   %d plans   •   E authorize   Ctrl+E all   X cancel" % [radius(), pending.size()]
	if get_parent().has_node("ElectricalCoverage"):
		status.text = "O electric  %.1f   •   %d plans   •   E / Ctrl+E all   X cancel" % [radius(), pending.size()]
	if not ledger.freight.waiting.is_empty():
		status.text += "   •   " + ledger.freight.waiting
	elif ledger.freight.mission.get("phase") in ["recover", "refund"]:
		status.text += "   •   Recovering #%d" % ledger.freight.mission.record.identity.id
	if adapter.placement_mode_active and not adapter.demolition_mode_active and not adapter._blueprint_area_selection_mode:
		var selected: BuildingDefinition = adapter._get_selected_building_definition()
		if selected != null:
			status.text += "   •   " + selected.display_name + "   •   " + adapter.placement_feedback

# A plan receives its place in line once. Individual authorizations can
# arrive in a different order from placement. Bulk orders keep plan order.
var authorization_serial := 0

func _authorize(plan: Dictionary) -> void:
	if plan.order == 0:
		authorization_serial += 1
		plan.order = authorization_serial
	plan.authorized = true

# Only a fully deposited, unchanged authorization can receive a builder.
# Keep a valid flight locked even if an older order becomes available.
func supplied_destination(lock: Dictionary, locked_only := false) -> Dictionary:
	var book: RefCounted = ledger.freight
	if not dispatch.is_empty() or not submitting.is_empty() or not book.assigned.is_empty() or authority._quarantined or not hub.available_nameplate_generation() or $"../PowerAllocator".spare_generation_for(hub.get_power_node()) < 7:
		return {}
	var best := {}
	for p in pending:
		if not p.authorized or not book.ready(p.key):
			continue
		var i: Dictionary = book.records[p.key].identity
		var locked := is_same(i, lock)
		if not locked and (locked_only or (not best.is_empty() and i.order >= best.order)):
			continue
		if not is_instance_valid(p.marker) or p.marker.is_queued_for_deletion() or i.marker.get_ref() != p.marker or p.marker.get_parent() != self or not p.marker.global_position.is_equal_approx(i.pose.origin + Vector3.UP * 0.08):
			continue
		if i.order <= 0 or i.order != p.order or i.id != p.id or i.pose != p.pose or i.definition != p.definition or not is_same(i.route, p.route) or p.rect != _bounds(i.definition, i.pose) or not _covered(p.rect):
			continue
		var bill: Dictionary = ledger.read_bill(i.definition)
		if bill.is_empty() or i.bill != bill.get("materials", {preload("res://data/items/test_ingot.tres"): bill.amount}) or not ledger._dock_ref.get_ref().available:
			continue
		dispatch = p
		var clear: bool = authority._plan_geometry(i.pose, null, i.definition)
		dispatch = {}
		if clear:
			if locked:
				return i
			best = i
	return best

func _independent(powered: bool) -> void:
	var book: RefCounted = ledger.freight
	var queue: Array[Dictionary] = []
	for p in pending.duplicate():
		if not is_instance_valid(p.marker) or p.marker.is_queued_for_deletion() or p.marker.get_parent() != self:
			if book.records.has(p.key) and not book.records[p.key].cancelled:
				book.cancel(ledger, p.key)
			pending.erase(p)
		elif p.authorized:
			queue.append(p)
	queue.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a.order < b.order)
	var next := {}
	var idle: bool = submitting.is_empty() and authority._job == null and not authority._i2c_rearm_busy and Engine.get_physics_frames() != authority._i2c_rearm_frame and book.mission.is_empty()
	var active: bool = authority._authorized_unclaimed and authority._i2c_cancel_phase == &"idle"
	for p in queue:
		p.reason = "Materials"
		if authority._quarantined:
			p.reason = "Authority stopped"
			continue
		if book.records.has(p.key) and book.records[p.key].cancelled:
			p.reason = "Recovering"
			continue
		if not hub.available_nameplate_generation() or not _covered(p.rect):
			p.reason = "Power"
			continue
		if book.records.has(p.key):
			if not book.ready(p.key):
				p.reason = "Reserved"
				if book.mission.get("key") == p.key:
					p.reason = "Delivering"
				continue
			p.reason = "Supplied - waiting for builder"
			if not idle or not next.is_empty():
				continue
		elif not ledger.can_fund(ledger.read_bill(p.definition)):
			continue
		elif active or not book.records.is_empty():
			dispatch = p
			p.reason = "Reserved" if book.reserve(ledger, p) else "Blocked"
			dispatch = {}
			continue
		elif not idle or not next.is_empty():
			p.reason = "Awaiting reservation"
			continue
		if not powered:
			p.reason = "Power"
			continue
		dispatch = p
		var clear: bool = authority._plan_geometry(p.pose, null, p.definition)
		dispatch = {}
		if clear and authority.holds_destination(p.key) and authority.preflight_snapshot().can_plan:
			next = p
			p.reason = "Starting"
		else:
			p.reason = "Blocked"
	for p in pending:
		var caption := "#%d  %s" % [p.id, p.get("reason", "E to start")]
		if p.has("flow"):
			caption += p.turn_caption
		if p.label.text != caption:
			p.label.text = caption
		p.label.modulate = Color("#ffdb88") if p.authorized else Color("#bcefff")
	if not next.is_empty():
		_submit(next)
		if not submitting.is_empty() and book.ready(next.key):
			if not book.bind(next, authority._original_site(), authority._guard_token):
				authority._quarantined = true

func _sequential() -> void:
	var next := {}
	var busy: bool = not submitting.is_empty() or is_instance_valid(authority._original_site()) or authority._i2c_rearm_busy or Engine.get_physics_frames() == authority._i2c_rearm_frame
	var powered: bool = hub.available_nameplate_generation() and $"../PowerAllocator".spare_generation_for(hub.get_power_node()) >= 7
	for plan in pending:
		var reason := "E to start"
		if plan.authorized:
			if authority._quarantined:
				reason = "Authority stopped"
			elif not ledger.can_fund(ledger.read_bill(plan.definition)):
				reason = "Materials"
			elif not hub.available_nameplate_generation():
				reason = "Power off"
			elif busy or not next.is_empty():
				reason = "Drone busy"
			elif not powered or not _covered(plan.rect):
				reason = "Power"
			# A completed site can disappear before the builder is home.
			# Preflight cannot grant admission until the old job retires.
			elif authority._job != null or not authority.preflight_snapshot().can_plan:
				reason = "Hub busy"
			else:
				dispatch = plan
				var clear: bool = authority._plan_geometry(plan.pose, null, plan.definition)
				dispatch = {}
				if clear:
					next = plan
					reason = "Starting"
				else:
					reason = "Blocked"
		var caption := "#%d  %s" % [plan.id, reason]
		if plan.has("flow"):
			caption += plan.turn_caption
		if plan.label.text != caption:
			plan.label.text = caption
		plan.label.modulate = Color("#ffdb88") if plan.authorized else Color("#bcefff")
	if not next.is_empty():
		_submit(next)
