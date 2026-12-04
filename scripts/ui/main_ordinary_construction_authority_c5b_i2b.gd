extends Node
class_name MainOrdinaryConstructionAuthorityC5BI2B

# I2B1-A: separate exact-scope foundation, original guarded job and
# test-only unclaimed queue transition. No inventory or work permissions.
@export var enable_foundation: bool = false
const SCOPE := "res://scenes/core/playable_main_ordinary_construction_c5b_i2b.tscn"
const HUB_SCENE := "res://scenes/buildings/prototype_main_hub.tscn"
const INTERACTION_PATH := "res://scripts/ui/main_ordinary_construction_interaction_c5b_i2b.gd"
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const BUILD_HUD := preload("res://scripts/build_hud.gd")
const HUB_POSITION := Vector3(-4.5, 0.0, 3.5)
const LOGISTICS_OFFSET := Vector3(-0.65, 2.0, 0.0)
const BUILDER_OFFSET := Vector3(0.65, 2.0, 0.0)
const DRONE_FLAGS := [
	"enable_isolated_drone", "enable_isolated_battery", "enable_isolated_reuse",
	"enable_isolated_cargo_pickup", "enable_isolated_cargo_delivery",
	"enable_isolated_delivered_worker", "enable_isolated_cargo_recovery",
	"enable_isolated_finite_charging", "enable_isolated_cargo_reuse",
	"enable_isolated_pre_pickup_rearm", "enable_isolated_post_delivery_rearm",
	"enable_isolated_lost_site_rearm", "enable_specialized_c4_parking",
	"enable_isolated_cancelled_staging_flight", "enable_isolated_power_parking"
]
const LEGACY_FLAGS := [
	"enable_timed_storage_construction", "enable_planned_storage_conveyor_snap",
	"enable_blueprint_planning", "compact_blueprint_visuals",
	"enable_blueprint_route_tool", "enable_blueprint_area_selection",
	"enable_blueprint_construction_priorities", "enable_blueprint_click_inspection",
	"blueprint_sandbox_debug_requirements", "enable_connected_conveyor_blueprints",
	"enable_connected_storage_blueprints"
]
const COMPETING_SCRIPTS := [
	"res://scripts/ui/playable_automatic_construction_drone_sandbox.gd",
	"res://scripts/ui/playable_specialized_drones_e3d5c6f.gd",
	"res://scripts/ui/specialized_drone_logistics_e3d5c6f_b2.gd",
	"res://scripts/ui/specialized_drone_builder_e3d5c6f_b3.gd",
	"res://scripts/ui/power_extension_owner_c5p_b3b.gd",
	"res://scripts/ui/playable_specialized_drone_verification_e3d5c6f_c5b.gd",
	"res://scripts/ui/playable_power_extension_verification_e3d5c6f_c5b_b.gd",
	"res://scripts/components/prototype_construction_drone_fleet.gd",
	"res://scripts/components/prototype_construction_drone_tick_controller.gd",
	"res://scripts/components/prototype_drone_automatic_dispatch.gd",
	"res://scripts/components/prototype_drone_hub_charging.gd",
	"res://scripts/components/blueprint_construction_slot_scheduler.gd",
	"res://scripts/components/blueprint_construction_readiness_coordinator.gd",
	"res://scripts/components/power_extension_slot_scheduler_c5p_b3b.gd",
	"res://scripts/components/specialized_drone_role_contracts_e3d5c6f.gd",
	"res://scripts/components/bounded_power_extension_policy_c5p_b3a.gd",
	"res://scripts/components/specialized_drone_power_authorization_c5p_b2a.gd"
]
var _attempted: bool = false
var _latched: bool = false
var _geometry_ready: bool = false
var _initial_reason: StringName = &"not_initialized"
var _refs: Dictionary = {}
var _ticket: RefCounted
var _candidate_transform: Transform3D
var _plan_ref: WeakRef
var _job: ConstructionJob
var _plan_transform: Transform3D
var _settling: bool = false
var _exiting: bool = false
var _quarantined: bool = false
var _plan_id: int = 0
const VERIFICATION_SCOPE := "res://tests/main_ordinary_construction_guarded_ownership_c5b_i2b1a_test.tscn"
var _guard_token: RefCounted
var _guard_action: StringName = &""
var _permit_open: bool = false
var _authorized_unclaimed: bool = false

func _ready() -> void:
	set_process(false)
	set_physics_process(false)
	if enable_foundation:
		call_deferred("_initialize")

func _live(value: Variant) -> bool:
	return is_instance_valid(value) and value is Node and value.is_inside_tree() and not value.is_queued_for_deletion()

func _scope() -> Node3D:
	return get_parent() as Node3D

func _exact_scope() -> bool:
	var world := _scope()
	return _live(self) and _live(world) and world.scene_file_path == SCOPE and world.get_node_or_null("OrdinaryConstructionAuthority") == self and not is_processing() and not is_physics_processing()

func _initialize() -> void:
	# Real physics registration is not simulated or replaced by a flag from
	# the caller. No repeating process/physics callback is installed.
	if not enable_foundation or not _exact_scope() or _attempted:
		return
	for i: int in range(2):
		await get_tree().physics_frame
		await get_tree().process_frame
		if not enable_foundation or not _exact_scope() or _attempted:
			return
	_geometry_ready = true
	configure_foundation()
	print("I2B1-A startup observation (not active construction permission): ", preflight_snapshot())

func _named(world: Node3D) -> Dictionary:
	return {
		"world": world,
		"controller": world.get_node_or_null("OrdinaryConstructionAuthority"),
		"hub": world.get_node_or_null("MainHub"),
		"network": world.get_node_or_null("PowerNetwork"),
		"allocator": world.get_node_or_null("PowerAllocator"),
		"logistics": world.get_node_or_null("LogisticsDrone"),
		"builder": world.get_node_or_null("ConstructionDrone"),
		"interaction": world.get_node_or_null("WorldInteraction"),
		"hud": world.get_node_or_null("BuildHUD"),
		"camera": world.get_node_or_null("CameraRig/Camera3D"),
		"destruction": world.get_node_or_null("WorldDestructionService"),
		"ground": world.get_node_or_null("Ground/StaticBody3D")
	}

func _drone_inert(drone: PrototypeConstructionWorkerDrone, expected: Vector3) -> bool:
	if not _live(drone) or drone.is_processing() or drone.is_physics_processing() or not drone.global_position.is_equal_approx(expected):
		return false
	for flag: String in DRONE_FLAGS:
		if drone.get(flag) != false:
			return false
	return drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and drone.cargo_amount() == 0 and drone.cargo_item() == null and drone._assignment_job == null and drone._site_ref == null and drone._pickup_token == null and drone._return_token == null and drone._charging_owner == null and drone._charging_token == null and not drone._battery_configured and not drone._c5p_automated and not drone._c5p_builder_runtime_latched and not drone.grants_worker_readiness()

func _composition_reason(nodes: Dictionary, allowed_site: ConstructionSite = null) -> StringName:
	var world := nodes.world as Node3D
	for key: String in nodes:
		if not _live(nodes[key]):
			return &"missing_or_stale_service"
	var hub := nodes.hub as PrototypePowerStructure
	var network := nodes.network as ConstructionPowerCoverageNetwork
	var allocator := nodes.allocator as PrototypeConstructionPowerAllocator
	var logistics := nodes.logistics as PrototypeConstructionWorkerDrone
	var builder := nodes.builder as PrototypeConstructionWorkerDrone
	if hub == null or network == null or allocator == null or logistics == null or builder == null or logistics == builder or nodes.controller != self:
		return &"wrong_service_type"
	if hub.scene_file_path != HUB_SCENE or hub.rated_generation != 12 or hub.is_in_group("player_built") or hub.is_in_group("construction_preview"):
		return &"invalid_hub"
	for n: Node in [hub, network, allocator, logistics, builder, self, nodes.interaction, nodes.hud, nodes.destruction]:
		if n.get_parent() != world:
			return &"foreign_service"
	if nodes.interaction.get_script() == null or nodes.interaction.get_script().resource_path != INTERACTION_PATH or nodes.hud.get_script() != BUILD_HUD or not nodes.camera is Camera3D or not nodes.destruction is WorldDestructionService or not nodes.ground is StaticBody3D:
		return &"invalid_inherited_main"
	if nodes.interaction.get("camera") != nodes.camera or nodes.interaction.get("build_hud") != nodes.hud or nodes.interaction.get("production_debug_hud") != world.get_node_or_null("ProductionDebugHUD"):
		return &"invalid_inherited_bindings"
	var definitions: Array = nodes.interaction.get("buildable_definitions")
	if definitions.size() != 9 or not definitions.has(PRESS):
		return &"invalid_catalog"
	for flag: String in LEGACY_FLAGS:
		if nodes.interaction.get(flag) != (flag == "enable_blueprint_planning"):
			return &"legacy_flags_changed"
	if world.has_meta(&"e3d5c6f_single_tick_owner"):
		return &"competing_authority"
	var counts: Dictionary = {"hub": 0, "network": 0, "allocator": 0, "drone": 0, "controller": 0}
	for candidate: Node in world.find_children("*", "", true, false):
		if not _live(candidate):
			continue
		var script: Script = candidate.get_script() as Script
		if script != null and script.resource_path in COMPETING_SCRIPTS:
			return &"competing_authority"
		if candidate is ConstructionSite and candidate != allowed_site:
			return &"unexpected_construction_site"
		if candidate is PrototypePowerStructure:
			counts.hub += 1
		if candidate is ConstructionPowerCoverageNetwork:
			counts.network += 1
		if candidate is PrototypeConstructionPowerAllocator:
			counts.allocator += 1
		if candidate is PrototypeConstructionWorkerDrone or candidate is PowerExtensionLogisticsDroneC5PB3B:
			counts.drone += 1
		if candidate is MainConstructionFoundationC5BI1 or candidate is MainOrdinaryConstructionAuthorityC5BI2 or candidate is MainOrdinaryConstructionAuthorityC5BI2B:
			counts.controller += 1
	if counts != {"hub": 1, "network": 1, "allocator": 1, "drone": 2, "controller": 1}:
		return &"duplicate_or_missing_authority"
	if not world.global_transform.is_equal_approx(Transform3D.IDENTITY) or not hub.global_transform.is_equal_approx(Transform3D(Basis.IDENTITY, HUB_POSITION)):
		return &"invalid_hub_transform"
	if not _drone_inert(logistics, HUB_POSITION + LOGISTICS_OFFSET) or not _drone_inert(builder, HUB_POSITION + BUILDER_OFFSET):
		return &"drone_not_inert"
	if network.is_processing() or network.is_physics_processing() or allocator.is_processing() or allocator.is_physics_processing():
		return &"competing_tick"
	var node := hub.get_power_node()
	var health := hub.get_health()
	var stock := hub.get_node_or_null("InventoryComponent") as InventoryComponent
	var body := hub.get_node_or_null("BuildingBody") as StaticBody3D
	var collision := hub.get_node_or_null("BuildingBody/CollisionShape3D") as CollisionShape3D
	if not _live(node) or not _live(health) or not _live(stock) or not _live(body) or not _live(collision):
		return &"missing_hub_component"
	if node.get_parent() != hub or health.get_parent() != hub or stock.get_parent() != hub or body.get_parent() != hub or collision.get_parent() != body or not health.is_intact() or node.link_range != 8.0 or node.coverage_radius != 4.5:
		return &"invalid_hub_component"
	if collision.disabled or not collision.shape is BoxShape3D or not (collision.shape as BoxShape3D).size.is_equal_approx(Vector3(2, 1, 2)) or body.collision_layer != 6 or not body.transform.is_equal_approx(Transform3D.IDENTITY) or not collision.transform.is_equal_approx(Transform3D(Basis.IDENTITY, Vector3(0, 0.5, 0))):
		return &"invalid_hub_footprint"
	if not node.is_source or node.operational != hub.service_enabled or node.source_online != (hub.service_enabled and hub.generator_enabled):
		return &"inconsistent_power_state"
	if stock.max_capacity != 40 or stock.get_total_amount() != 0 or stock.get_mutation_revision() != 0 or stock.enable_isolated_drone_claims or stock.enable_isolated_drone_return_claims or not stock._drone_stock_claims.is_empty() or not stock._drone_return_claims.is_empty() or hub.has_meta(&"iw_prototype_starter_stock_seeded"):
		return &"inventory_not_pristine"
	nodes["power_node"] = node
	nodes["health"] = health
	nodes["stock"] = stock
	nodes["body"] = body
	nodes["collision"] = collision
	return &"valid_composition"

func _placement_clear(nodes: Dictionary) -> bool:
	var world := nodes.world as Node3D
	var hub := nodes.hub as PrototypePowerStructure
	if not FactoryGrid.snap_building_origin(hub.global_position, Vector2i(2, 2)).is_equal_approx(hub.global_position):
		return false
	var physics := world.get_world_3d().direct_space_state
	if physics == null:
		return false
	# Ground must be the real inherited Main floor under all four corners.
	for offset: Vector3 in [Vector3(-0.98, 0, -0.98), Vector3(-0.98, 0, 0.98), Vector3(0.98, 0, -0.98), Vector3(0.98, 0, 0.98)]:
		var point := hub.global_position + offset
		var ray := PhysicsRayQueryParameters3D.create(point + Vector3.UP, point - Vector3.UP, 1)
		var hit: Dictionary = physics.intersect_ray(ray)
		if hit.is_empty() or hit.get("collider") != nodes.ground or absf((hit["position"] as Vector3).y - hub.global_position.y) > 0.02:
			return false
	var box := BoxShape3D.new()
	box.size = Vector3(1.96, 0.96, 1.96)
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = box
	query.transform = Transform3D(Basis.IDENTITY, hub.global_position + Vector3(0, 0.5, 0))
	query.collision_mask = 6 # Main blockers and resource bodies
	query.collide_with_areas = true
	var excluded: Array[RID] = [(nodes.body as StaticBody3D).get_rid()]
	query.exclude = excluded
	return physics.intersect_shape(query, 1).is_empty()

func configure_foundation() -> bool:
	if _attempted or not enable_foundation or not _exact_scope() or not _geometry_ready:
		return false
	_attempted = true
	var nodes := _named(_scope())
	_initial_reason = _composition_reason(nodes)
	if _initial_reason != &"valid_composition":
		return false
	var network := nodes.network as ConstructionPowerCoverageNetwork
	var allocator := nodes.allocator as PrototypeConstructionPowerAllocator
	if not network._nodes.is_empty() or not network._edges.is_empty() or allocator._network != null or not allocator._requests.is_empty():
		_initial_reason = &"preconfigured_authority"
		return false
	if not _placement_clear(nodes):
		_initial_reason = &"blocked_or_unsupported_hub"
		return false
	# Synchronous one-time setup only. Both calls have been preflighted;
	# any unexpected partial failure stays inert and cannot retry.
	if not network.register_node(nodes.power_node):
		_initial_reason = &"root_registration_failed"
		return false
	if not allocator.configure(network):
		_initial_reason = &"allocator_configuration_failed"
		return false
	for key: String in nodes:
		_refs[key] = weakref(nodes[key])
	_latched = true
	_initial_reason = &"ready_planning"
	return true

func _snapshot_base(reason: StringName) -> Dictionary:
	return {"ready": false, "reason": reason, "attempted": _attempted, "configured": _latched, "specialized_admission": false}

func _foundation_snapshot(allowed_site: ConstructionSite = null) -> Dictionary:
	# This is a fresh observation, not a cached grant or a simulation tick.
	if not enable_foundation:
		return _snapshot_base(&"disabled")
	if not _exact_scope():
		return _snapshot_base(&"foreign_scope")
	if not _latched:
		return _snapshot_base(_initial_reason)
	var nodes := _named(_scope())
	var reason := _composition_reason(nodes, allowed_site)
	if reason != &"valid_composition":
		return _snapshot_base(reason)
	for key: String in _refs:
		if not nodes.has(key) or (_refs[key] as WeakRef).get_ref() != nodes[key]:
			return _snapshot_base(&"identity_changed")
	var network := nodes.network as ConstructionPowerCoverageNetwork
	var allocator := nodes.allocator as PrototypeConstructionPowerAllocator
	var hub := nodes.hub as PrototypePowerStructure
	var stock := nodes.stock as InventoryComponent
	var power_node := nodes.power_node as ConstructionPowerNetworkNode
	if network._nodes.size() != 1 or network._nodes[0].get_ref() != power_node or not network._edges.is_empty() or allocator._network != network or not allocator._requests.is_empty() or not allocator.get_allocations().is_empty():
		return _snapshot_base(&"unexpected_network_or_allocation")
	var result := _snapshot_base(&"ready_planning")
	result.ready = true
	result["registered_nodes"] = network._nodes.size()
	result["edges"] = network._edges.size()
	result["energized_nodes"] = network.get_energized_nodes().size()
	result["operational"] = power_node.operational
	result["generator_enabled"] = hub.generator_enabled
	result["service_enabled"] = hub.service_enabled
	result["available_nameplate"] = hub.available_nameplate_generation()
	result["spare_nameplate"] = allocator.spare_generation_for(power_node)
	result["allocation_requests"] = allocator._requests.size()
	result["stock"] = stock.get_total_amount()
	result["capacity"] = stock.max_capacity
	result["stock_claims"] = stock._drone_stock_claims.size()
	result["return_claims"] = stock._drone_return_claims.size()
	result["logistics_position"] = (nodes.logistics as Node3D).global_position
	result["builder_position"] = (nodes.builder as Node3D).global_position
	return result



func _original_site() -> ConstructionSite:
	return _plan_ref.get_ref() as ConstructionSite if _plan_ref != null else null

func _caller_valid(caller: Node) -> bool:
	return _latched and _live(caller) and _refs.has("interaction") and (_refs["interaction"] as WeakRef).get_ref() == caller and caller.get_parent() == _scope()

func _site_pristine(site: ConstructionSite, job: ConstructionJob, placement: Transform3D, expected_state: int = ConstructionJob.State.PLANNED) -> bool:
	if not _live(site) or site.get_parent() != _scope() or site.job != job or job == null or site.target_definition != PRESS or site.footprint != PRESS.footprint_tiles or not site.global_transform.is_equal_approx(placement):
		return false
	return job.state == expected_state and job.priority == ConstructionJob.Priority.NORMAL and job._configured and job._requires_power and job._requires_materials and job._requires_workers and not job._power_available and not job._materials_available and not job._workers_available and not job._c5p_builder_guard_latched and job.get_progress() == 0.0 and is_equal_approx(job.get_remaining_seconds(), PRESS.construction_seconds) and is_equal_approx(job._lifecycle.work_multiplier, 1.0) and job._lifecycle.state == ConstructionLifecycle.State.PLANNED and site._reserved_belts.is_empty() and not site.is_completed() and not site.is_in_group("player_built") and _live(site._collision) and not site._collision.disabled

func _plan_geometry(placement: Transform3D) -> bool:
	if not placement.is_finite():
		return false
	var turns := roundi(rad_to_deg(atan2(-placement.basis.x.z, placement.basis.x.x)) / 90.0)
	if not placement.basis.is_equal_approx(Basis(Vector3.UP, deg_to_rad(float(turns) * 90.0))):
		return false
	if not FactoryGrid.snap_building_origin(placement.origin, PRESS.footprint_tiles).is_equal_approx(placement.origin):
		return false
	if absf(placement.origin.y) > 0.025:
		return false
	var world := _scope()
	var ground := world.get_node_or_null("Ground/StaticBody3D")
	var physics := world.get_world_3d().direct_space_state
	if physics == null:
		return false
	for offset: Vector3 in [Vector3(-0.98, 0, -0.98), Vector3(-0.98, 0, 0.98), Vector3(0.98, 0, -0.98), Vector3(0.98, 0, 0.98)]:
		var point := placement.origin + offset
		var hit := physics.intersect_ray(PhysicsRayQueryParameters3D.create(point + Vector3.UP, point - Vector3.UP, 1))
		if hit.is_empty() or hit.get("collider") != ground or absf((hit["position"] as Vector3).y - point.y) > 0.025:
			return false
	var shape := BoxShape3D.new()
	shape.size = Vector3(1.96, 0.96, 1.96)
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform = Transform3D(Basis.IDENTITY, placement.origin + Vector3.UP * 0.5)
	query.collision_mask = 6
	query.collide_with_areas = true
	return physics.intersect_shape(query, 1).is_empty()

func preflight_snapshot() -> Dictionary:
	var site := _original_site()
	var result := _foundation_snapshot(site)
	result["planned_id"] = _plan_id
	result["active_authorization"] = false
	result["queued_for_verification"] = _authorized_unclaimed
	result["job_guarded"] = _job != null and _job.i2b_guard_matches(self, _guard_token)
	result["settling"] = _settling
	result["planned_count"] = 1 if _job != null else 0
	result["progress"] = _job.get_progress() if _job != null else 0.0
	result["can_plan"] = false
	if _quarantined:
		result.ready = false
		result.reason = &"quarantined"
	elif not result.ready:
		pass
	elif _settling or _ticket != null:
		result.reason = &"settling" if _settling else &"creating"
	elif _job != null:
		var expected: int = ConstructionJob.State.QUEUED if _authorized_unclaimed else ConstructionJob.State.PLANNED
		if not _site_pristine(site, _job, _plan_transform, expected) or not result.job_guarded or site.is_processing() or site.is_physics_processing():
			result.ready = false
			result.reason = &"invalid_owned_plan"
		else:
			result.reason = &"queued_unclaimed" if _authorized_unclaimed else &"planned_busy"
	else:
		result.can_plan = true
	return result

func preview_planned_admission(definition: BuildingDefinition, placement: Transform3D, caller: Node) -> bool:
	if not _caller_valid(caller) or not preflight_snapshot().can_plan or definition != PRESS:
		return false
	if not caller.get("placement_mode_active") or not caller.get("blueprint_mode_active") or caller.get("demolition_mode_active") or caller.call("_get_selected_building_definition") != PRESS:
		return false
	if is_instance_valid(caller.get("building_placement_snap_belt")):
		return false
	return _plan_geometry(placement) and bool(caller.call("_blueprint_placement_clear", definition, placement))

func begin_plan(definition: BuildingDefinition, placement: Transform3D, caller: Node) -> RefCounted:
	if not preview_planned_admission(definition, placement, caller):
		return null
	_ticket = RefCounted.new()
	_candidate_transform = placement
	return _ticket

func admit_planned_site(site: ConstructionSite, ticket: RefCounted, caller: Node) -> bool:
	if ticket == null or ticket != _ticket or not _caller_valid(caller) or _quarantined or _job != null:
		return false
	if not _live(site) or not _foundation_snapshot(site).ready or not _site_pristine(site, site.job, _candidate_transform) or site.job._i2b_guard_latched:
		return false
	_plan_ref = weakref(site)
	_job = site.job
	_plan_transform = _candidate_transform
	_plan_id = site.get_instance_id()
	_ticket = null
	site.set_process(false)
	site.set_physics_process(false)
	_job.state_changed.connect(_on_job_state_changed)
	site.tree_exited.connect(_on_site_exited.bind(_plan_id), CONNECT_ONE_SHOT)
	_guard_token = RefCounted.new()
	if not _run_guard_action(&"latch"):
		_quarantined = true
		return false
	print("I2B1-A GUARDED PLANNED: Press | site ", _plan_id, " | 0% | E execution disabled | X cancel")
	return true

func abort_plan(ticket: RefCounted, caller: Node) -> void:
	if ticket != null and ticket == _ticket and _caller_valid(caller):
		_ticket = null

func can_authorize_active_job(_site: ConstructionSite = null) -> bool:
	# QUEUED in this fixture is not power, stock, dispatch or work permission.
	return false

func _verification_context() -> bool:
	var current := get_tree().current_scene
	if not _live(current) or current.scene_file_path != VERIFICATION_SCOPE or not _live(_scope()) or _scope().get_parent() != current:
		return false
	var fixture_script := current.get_script() as Script
	return fixture_script != null and fixture_script.resource_path == "res://tests/main_ordinary_construction_guarded_ownership_c5b_i2b1a_test.gd"

func authorize_unclaimed_for_verification(site: ConstructionSite, caller: Node) -> bool:
	if not _caller_valid(caller) or not _verification_context() or site != _original_site() or _guard_action != &"" or _settling or _quarantined:
		return false
	var snapshot := preflight_snapshot()
	if not snapshot.ready or snapshot.reason != &"planned_busy":
		return false
	if not _run_guard_action(&"queue"):
		_quarantined = true
		return false
	_authorized_unclaimed = true
	return not _quarantined

func cancel_planned_site(site: ConstructionSite, caller: Node) -> bool:
	if not _caller_valid(caller) or _guard_action != &"" or _settling or _quarantined or site != _original_site() or _job == null:
		return false
	var snapshot := preflight_snapshot()
	if not snapshot.ready or (snapshot.reason != &"planned_busy" and (snapshot.reason != &"queued_unclaimed" or not _verification_context())):
		return false
	_settling = true
	if not _run_guard_action(&"cancel"):
		_quarantined = true
		return false
	print("I2B1-A CANCELLED: original site ", _plan_id, " | waiting for actual site exit")
	return not _quarantined

func _run_guard_action(action: StringName) -> bool:
	if _guard_action != &"" or _permit_open or _job == null or _guard_token == null or _quarantined:
		return false
	_guard_action = action
	_permit_open = true
	var ok: bool = false
	match action:
		&"latch": ok = _job.latch_i2b_guard(self, _guard_token)
		&"queue": ok = _job.i2b_authorize_unclaimed(self, _guard_token)
		&"cancel": ok = _job.i2b_cancel_unclaimed(self, _guard_token)
	var consumed := not _permit_open
	_permit_open = false
	_guard_action = &""
	return ok and consumed and not _quarantined

# Called synchronously by the original job before mutation. The permit
# is consumed before signals, never restored after a rejected attempt.
func i2b_take_job_permit(job: ConstructionJob, token: RefCounted, action: StringName) -> bool:
	if not _permit_open or _guard_action != action or token == null or token != _guard_token or job == null or job != _job or _quarantined or _exiting or not enable_foundation or not _exact_scope():
		return false
	var site := _original_site()
	var expected: int = ConstructionJob.State.QUEUED if _authorized_unclaimed else ConstructionJob.State.PLANNED
	if not _foundation_snapshot(site).ready or not _site_pristine(site, job, _plan_transform, expected) or site.is_processing() or site.is_physics_processing() or site.get_instance_id() != _plan_id:
		return false
	if action == &"latch":
		if _settling or _authorized_unclaimed or job._i2b_guard_latched:
			return false
	elif action == &"queue":
		if _settling or _authorized_unclaimed or not _verification_context() or not job.i2b_guard_matches(self, token):
			return false
	elif action == &"cancel":
		if not _settling or not job.i2b_guard_matches(self, token) or (_authorized_unclaimed and not _verification_context()):
			return false
	else:
		return false
	_permit_open = false
	return true

func _on_job_state_changed(state: int) -> void:
	if _permit_open:
		_quarantined = true
	elif _guard_action == &"queue" and not _settling and state == ConstructionJob.State.QUEUED:
		pass
	elif _guard_action == &"cancel" and _settling and state == ConstructionJob.State.CANCELLED:
		pass
	else:
		_quarantined = true

func _on_site_exited(id: int) -> void:
	if _exiting:
		return
	if id != _plan_id or not _settling or _job == null or _job.state != ConstructionJob.State.CANCELLED or _quarantined:
		_quarantined = true
		return
	# Tree exit is a real event; wait a physics/process pair for old body removal.
	call_deferred("_finish_retirement", id)

func _finish_retirement(id: int) -> void:
	if not _live(self) or _exiting:
		return
	await get_tree().physics_frame
	await get_tree().process_frame
	if not _live(self) or _exiting:
		return
	var site := _original_site()
	if id != _plan_id or not _settling or _quarantined or _job == null or _job.state != ConstructionJob.State.CANCELLED or (is_instance_valid(site) and site.is_inside_tree()):
		_quarantined = true
		return
	_plan_ref = null
	_job = null
	_plan_id = 0
	_guard_token = null
	_authorized_unclaimed = false
	_settling = false
	print("I2B1-A: original site retired; slot available")

func _exit_tree() -> void:
	_exiting = true
	_permit_open = false
	_guard_action = &""
