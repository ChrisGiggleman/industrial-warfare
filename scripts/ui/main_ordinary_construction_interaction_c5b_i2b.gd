extends "res://scripts/world_interaction.gd"
class_name MainOrdinaryConstructionInteractionC5BI2B

const I2_SCOPE := "res://scenes/core/playable_main_ordinary_construction_c5b_i2b.tscn"
const I2_PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const U1A_STORAGE := preload("res://data/buildings/test_storage.tres")
const U1A_WORLD := "res://scenes/core/main_gameplay_u1a.tscn"
const P2B_WORLD := "res://scenes/core/main_gameplay_p2b.tscn"
const P4_WORLD := "res://scenes/core/main_gameplay_p4.tscn"
const P5A_WORLD := "res://scenes/core/main_gameplay_p5a.tscn"
const P5A1_WORLD := "res://scenes/core/main_gameplay_p5a1.tscn"
const P5B_WORLD := "res://scenes/core/main_gameplay_p5b.tscn"
const P5C_WORLD := "res://scenes/core/main_gameplay_p5c.tscn"
const P2A_WORLD := "res://scenes/core/main_gameplay_p2a.tscn"
const U1B_WORLD := "res://scenes/core/main_gameplay_u1b.tscn"
const U1B_BELT := preload("res://data/buildings/conveyor_belt.tres")

func _enter_tree() -> void:
	# Replace only the unsupported turret slot in the successor's local catalog.
	if get_parent().scene_file_path in [P5B_WORLD, P5C_WORLD] and buildable_definitions.size() == 9:
		buildable_definitions = buildable_definitions.duplicate()
		buildable_definitions[8] = MainOrdinaryConstructionAuthorityC5BI2B.SILO
		if get_parent().scene_file_path == P5C_WORLD:
			buildable_definitions.append(MainOrdinaryConstructionAuthorityC5BI2B.GUN)
			if get_parent().has_node("Perimeter"):
				buildable_definitions.append(MainOrdinaryConstructionAuthorityC5BI2B.WALL)
				buildable_definitions.append(MainOrdinaryConstructionAuthorityC5BI2B.GATE)
				if get_parent().has_node("Distribution"):
					buildable_definitions.append(MainOrdinaryConstructionAuthorityC5BI2B.POLE)
					buildable_definitions.append(MainOrdinaryConstructionAuthorityC5BI2B.SOLAR)

func _toggle_placement_mode() -> void:
	var life := get_node_or_null("../Survival")
	if life != null and life.down and not placement_mode_active:
		return
	super._toggle_placement_mode()
	if get_parent().scene_file_path == P5C_WORLD:
		$"../CameraRig".set_build_mode(placement_mode_active)

func _unhandled_input(event: InputEvent) -> void:
	var life := get_node_or_null("../Survival")
	if life != null and life.down:
		return
	if get_parent().scene_file_path == P5C_WORLD and placement_mode_active and not demolition_mode_active and event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_0:
		if _i2_scope() and (build_hud == null or not build_hud.is_catalog_open()):
			_select_building(9)
		return
	super._unhandled_input(event)

func _plans() -> Node:
	return get_parent().get_node_or_null("ConstructionPlans") if get_parent().scene_file_path in [P5A1_WORLD, P5B_WORLD, P5C_WORLD] else null

func promoting_plan(definition: BuildingDefinition, pose: Transform3D) -> bool:
	var plans := _plans()
	return plans != null and plans.promoting(definition, pose)

func _migrated(definition: BuildingDefinition) -> bool:
	var authority := _i2_owner()
	return is_instance_valid(authority) and authority.u1b_context() and (authority.U1B_RECIPES.has(definition) or authority.barrier(definition) or authority.electric(definition) or authority.is_silo(definition) or authority.p4_machine(definition))

func _direct_allowed(definition: BuildingDefinition) -> bool:
	return (_u1a_scope() and definition == U1A_STORAGE) or (_migrated(definition) and definition != MainOrdinaryConstructionAuthorityC5BI2B.SILO and not _i2_owner().barrier(definition) and not _i2_owner().electric(definition))

func _snap_denied(definition: BuildingDefinition) -> bool:
	return is_instance_valid(building_placement_snap_belt) and not _migrated(definition)

func _preview_matches(definition: BuildingDefinition) -> bool:
	if definition == U1B_BELT and _migrated(definition) and not missing_corner_preview.is_empty():
		return conveyor_preview_scene == ConveyorPieceSelector.get_scene_for_turn(missing_corner_preview.turn) and placement_ghost.scene_file_path == conveyor_preview_scene.resource_path
	return placement_ghost.scene_file_path == definition.building_scene.resource_path

func _conversion_only() -> bool:
	return not terminal_corner_preview.is_empty() or not receiver_corner_preview.is_empty() or not source_corner_preview.is_empty()

func _connect_existing() -> void:
	var ok := false
	if placement_is_valid and _i2_owner().preflight_snapshot().can_plan:
		if not terminal_corner_preview.is_empty():
			ok = ConveyorTerminalBuildingCorner.try_connect(terminal_corner_preview)
		else:
			ok = ConveyorExistingConnection.try_connect_candidate(source_corner_preview if not source_corner_preview.is_empty() else receiver_corner_preview)
	_i2_result(&"reconnected" if ok else &"connection_denied")

# Adjacent full-tile boxes touch at their edges. Use the same inset
# reservation as the guarded plan and promotion paths.
func _is_placement_clear() -> bool:
	var owner := _i2_owner()
	var d := _get_selected_building_definition()
	if is_instance_valid(owner) and owner.defensive_catalog() and (owner.is_gun(d) or owner.barrier(d) or owner.electric(d)):
		return is_instance_valid(placement_ghost) and _preview_matches(d) and owner._plan_geometry(placement_ghost.global_transform,null,d)
	return super._is_placement_clear()

func _blueprint_placement_clear(definition: BuildingDefinition, placement: Transform3D) -> bool:
	if promoting_plan(definition, placement):
		return _i2_owner()._plan_geometry(placement, null, definition)
	if not _migrated(definition) or _i2_owner().p4_machine(definition):
		return super._blueprint_placement_clear(definition, placement)
	if not is_instance_valid(placement_ghost) or not _preview_matches(definition) or not placement.is_equal_approx(placement_ghost.global_transform):
		return false
	if definition == U1B_BELT:
		if _conversion_only():
			return false
		if not gap_connector_preview.is_empty():
			return placement.is_equal_approx(gap_connector_preview.transform) and _is_gap_connector_clear(gap_connector_preview)
	return _is_placement_clear()

# Snapshot the chosen physical endpoints once. Mouse motion and later
# hotbar changes must never redirect a paid construction job.
func u1b_route() -> Dictionary:
	var plans := _plans()
	if plans != null and not plans.dispatch.is_empty():
		return plans.dispatch.route
	var route := {}
	if Input.is_physical_key_pressed(KEY_SHIFT):
		route = {"kind": "manual"}
	elif not gap_connector_preview.is_empty():
		route = gap_connector_preview.duplicate()
	elif not missing_corner_preview.is_empty():
		route = missing_corner_preview.duplicate()
		route.kind = "missing"
	elif get_parent().scene_file_path == P5C_WORLD and _get_selected_building_definition() == U1B_BELT:
		# Standard P5C unit belts retain the selected pose. Resolve neighbors
		# at insertion, never bind an unpaid plan to a transient live node.
		route = {"kind": "auto"}
	elif is_instance_valid(conveyor_bridge_source):
		route = {"kind": "bridge", "source": conveyor_bridge_source, "destination": conveyor_bridge_destination}
	elif is_instance_valid(conveyor_corner_snap_source):
		route = {"kind": "corner", "source": conveyor_corner_snap_source, "turn": conveyor_corner_snap_turn}
	elif is_instance_valid(conveyor_building_snap_port):
		route = {"kind": "port", "port": conveyor_building_snap_port}
	elif is_instance_valid(conveyor_snap_source):
		route = {"kind": "snap", "source": conveyor_snap_source, "before": conveyor_snap_before}
	else:
		var corner := _find_perpendicular_corner_candidate(placement_ghost as ConveyorSegment)
		route = {"kind": "auto"} if corner.is_empty() else {"kind": "corner", "source": corner.source, "turn": corner.turn}
	route.make_read_only()
	return route

var i2_last_result: StringName = &"not_attempted"

func _i2_scope() -> bool:
	var root := get_parent()
	return is_instance_valid(root) and root.scene_file_path == I2_SCOPE and root.get_node_or_null("WorldInteraction") == self

func _i2_owner() -> MainOrdinaryConstructionAuthorityC5BI2B:
	if not _i2_scope():
		return null
	var authority := get_parent().get_node_or_null("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	return authority if is_instance_valid(authority) and not authority.is_queued_for_deletion() else null

func _i2_result(reason: StringName) -> void:
	i2_last_result = reason
	print("I2B1-A: ", reason)

func _i2_is_press(definition: BuildingDefinition) -> bool:
	# Also block an alternate resource with the same ID or scene from
	# becoming an instant Press through the normal placement path.
	return is_instance_valid(definition) and (definition == I2_PRESS or definition.building_id == I2_PRESS.building_id or definition.building_scene == I2_PRESS.building_scene)

func _u1a_scope() -> bool:
	var owner := _i2_owner()
	return is_instance_valid(owner) and owner.u1a_context()

func _u1a_storage_alias(definition: BuildingDefinition) -> bool:
	return is_instance_valid(definition) and (definition == U1A_STORAGE or definition.building_id == U1A_STORAGE.building_id or definition.building_scene == U1A_STORAGE.building_scene)

func _u1a_legacy_instant_definition(definition: BuildingDefinition) -> bool:
	if get_parent().scene_file_path in [P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and definition in [MainOrdinaryConstructionAuthorityC5BI2B.P3.EXTRACTOR, MainOrdinaryConstructionAuthorityC5BI2B.P3.SMELTER]:
		return false
	if get_parent().scene_file_path in [U1B_WORLD, P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and MainOrdinaryConstructionAuthorityC5BI2B.U1B_RECIPES.has(definition):
		return false
	return definition in [
		preload("res://data/buildings/test_extractor.tres"),
		preload("res://data/buildings/test_building_large.tres"),
		preload("res://data/buildings/test_smelter.tres"),
		preload("res://data/buildings/conveyor_belt.tres"),
		preload("res://data/buildings/conveyor_merger.tres"),
		preload("res://data/buildings/conveyor_splitter.tres"),
		preload("res://data/buildings/prototype_defensive_turret.tres")
	] and buildable_definitions.has(definition)

func _u1a_plan_mode(definition: BuildingDefinition) -> bool:
	return blueprint_mode_active or _direct_allowed(definition)

func _ready() -> void:
	if not _i2_scope():
		enable_blueprint_planning = false
	# No auxiliary route/queue/priority services are installed by this adapter.
	enable_timed_storage_construction = false
	enable_planned_storage_conveyor_snap = false
	enable_blueprint_route_tool = false
	enable_blueprint_area_selection = false
	enable_blueprint_construction_priorities = false
	enable_blueprint_click_inspection = false
	blueprint_sandbox_debug_requirements = false
	enable_connected_conveyor_blueprints = false
	enable_connected_storage_blueprints = false
	super._ready()

func _toggle_blueprint_mode() -> bool:
	if not _i2_scope():
		return false
	return super._toggle_blueprint_mode()

func _connect_existing_conveyor_junction() -> void:
	if get_parent().scene_file_path in [U1B_WORLD, P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and (not is_instance_valid(_i2_owner()) or not _i2_owner().preflight_snapshot().can_plan):
		_i2_result(&"connection_denied")
		return
	super._connect_existing_conveyor_junction()

func _try_place_object() -> void:
	if not _i2_scope():
		# This opt-in adapter never provides a specialized route elsewhere.
		_i2_result(&"foreign_scope")
		return
	if not placement_mode_active or demolition_mode_active:
		return
	var definition := _get_selected_building_definition()
	if get_parent().scene_file_path in [U1B_WORLD, P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and (not is_instance_valid(_i2_owner()) or not _i2_owner().u1b_context()):
		_i2_result(&"authority_unavailable")
		return
	if definition == U1B_BELT and _migrated(definition):
		_update_placement_preview()
		if _conversion_only():
			_connect_existing()
			return
	var plans := _plans()
	if plans != null and (blueprint_mode_active or _direct_allowed(definition)):
		_update_placement_preview()
		if not placement_is_valid or not is_instance_valid(placement_ghost) or not _preview_matches(definition) or not _blueprint_placement_clear(definition, placement_ghost.global_transform):
			_i2_result(&"invalid_or_blocked_preview")
			return
		var route := u1b_route() if definition == U1B_BELT else {}
		if definition == U1B_BELT and route.kind not in ["auto", "manual", "port", "snap", "bridge"]:
			# Conversions depend on mutable live neighbors. Use the original
			# immediate path only while the physical authority is idle.
			if not _i2_owner().preflight_snapshot().can_plan:
				_i2_result(&"conversion_requires_idle")
				return
		else:
			_i2_result(plans.place(definition, placement_ghost.global_transform, route, not blueprint_mode_active))
			return
	if blueprint_mode_active:
		_commit_blueprint_from_preview()
		return
	if _direct_allowed(definition) or (_u1a_scope() and _u1a_storage_alias(definition)):
		_commit_direct_build_from_preview()
		return
	# Preserve the specific Press denial (including Press aliases) before
	# the general U1A instant-build allowlist rejects unknown definitions.
	if _i2_is_press(definition):
		_i2_result(&"press_requires_blueprint_mode_P")
		return
	if _u1a_scope() and not _u1a_legacy_instant_definition(definition):
		_i2_result(&"unsupported_definition")
		return
	# Existing normal-mode non-Press path is unchanged. No plan fallback.
	super._try_place_object()

var placement_feedback := ""

func _update_placement_preview() -> void:
	super._update_placement_preview()
	placement_feedback = "Placement unavailable" if placement_is_valid else placement_obstacle
	if not _i2_scope():
		return
	var definition := _get_selected_building_definition()
	if definition == U1B_BELT and _migrated(definition):
		if _conversion_only():
			placement_feedback = "Conversion requires idle Hub" if placement_is_valid else "Conversion obstructed"
			return
		if not gap_connector_preview.is_empty() and is_instance_valid(placement_ghost):
			placement_ghost.global_transform = gap_connector_preview.transform
	var deny := false
	if _u1a_plan_mode(definition):
		var authority := _i2_owner()
		deny = (definition != I2_PRESS and definition not in [MainOrdinaryConstructionAuthorityC5BI2B.SILO, MainOrdinaryConstructionAuthorityC5BI2B.GUN, MainOrdinaryConstructionAuthorityC5BI2B.WALL, MainOrdinaryConstructionAuthorityC5BI2B.GATE, MainOrdinaryConstructionAuthorityC5BI2B.POLE, MainOrdinaryConstructionAuthorityC5BI2B.SOLAR] and not _direct_allowed(definition)) or authority == null or not is_instance_valid(placement_ghost) or _snap_denied(definition)
		if not deny and placement_is_valid:
			var plans := _plans()
			if plans == null:
				deny = not authority.preview_planned_admission(definition, placement_ghost.global_transform, self)
			else:
				deny = not plans.preview(definition, placement_ghost.global_transform)
				placement_feedback = plans.preview_hint
				if not deny and definition == U1B_BELT and get_parent().scene_file_path == P5C_WORLD and gap_connector_preview.is_empty() and missing_corner_preview.is_empty():
					placement_feedback += "  Manual" if Input.is_physical_key_pressed(KEY_SHIFT) else "  " + plans.belt_hint(placement_ghost.global_transform)
				if not deny and not plans.hub.available_nameplate_generation():
					placement_feedback = "Plan allowed • Power off"
	elif definition == MainOrdinaryConstructionAuthorityC5BI2B.SILO or _i2_is_press(definition) or (_u1a_scope() and (_u1a_storage_alias(definition) or not _u1a_legacy_instant_definition(definition))):
		deny = true
		placement_feedback = "Select Blueprint mode (P)"
	if get_parent().scene_file_path in [P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and is_instance_valid(placement_ghost) and definition != null:
		var turns := roundi(placement_ghost.rotation.y / (PI / 2))
		var tiles := FactoryGrid.rotated_footprint(definition.footprint_tiles, turns)
		if not get_parent().get_node("Commander").route_clear(placement_ghost.global_position, tiles):
			if preview_on_ground:
				placement_feedback = "Reserved commander lane"
			deny = true
	if deny:
		placement_is_valid = false
		if ghost_material != null:
			ghost_material.albedo_color = Color(invalid_placement_color.r, invalid_placement_color.g, invalid_placement_color.b, PLACEMENT_GHOST_ALPHA)

func _commit_blueprint_from_preview() -> void:
	if not _i2_scope() or not enable_blueprint_planning or not placement_mode_active or not blueprint_mode_active or demolition_mode_active:
		_i2_result(&"planning_not_enabled")
		return
	var definition := _get_selected_building_definition()
	if definition != I2_PRESS and not _direct_allowed(definition):
		_i2_result(&"unsupported_blueprint_definition")
		return
	var authority := _i2_owner()
	if authority == null:
		_i2_result(&"authority_unavailable")
		return
	var snapshot := authority.preflight_snapshot()
	if not snapshot.can_plan:
		_i2_result(snapshot.reason)
		return
	if not is_instance_valid(placement_ghost) or placement_ghost.is_queued_for_deletion() or not _preview_matches(definition) or not is_instance_valid(camera) or not camera.is_inside_tree():
		_i2_result(&"invalid_preview")
		return
	# Fresh mouse ray and collision pass. Never trust the last green ghost.
	placement_is_valid = false
	_update_placement_preview()
	if not placement_is_valid or not is_instance_valid(placement_ghost) or _snap_denied(definition) or not _blueprint_placement_clear(definition, placement_ghost.global_transform):
		_i2_result(&"invalid_or_blocked_preview")
		return
	_create_blueprint_site(definition, placement_ghost.global_transform)

func _create_blueprint_site(definition: BuildingDefinition, placement: Transform3D) -> ConstructionSite:
	var authority := _i2_owner()
	if authority == null or not enable_blueprint_planning or (not promoting_plan(definition, placement) and (not placement_mode_active or not _u1a_plan_mode(definition) or demolition_mode_active)):
		_i2_result(&"authority_or_planning_unavailable")
		return null
	var ticket := authority.begin_plan(definition, placement, self)
	if ticket == null:
		_i2_result(&"plan_admission_denied")
		return null
	# The inherited creation helper constructs the actual definition-driven
	# site and independently revalidates its footprint. No synthetic job.
	var site := super._create_blueprint_site(definition, placement)
	if not is_instance_valid(site):
		authority.abort_plan(ticket, self)
		_i2_result(&"site_creation_rejected")
		return null
	if not authority.admit_planned_site(site, ticket, self):
		authority.abort_plan(ticket, self)
		# An unexpected enrollment failure is a terminal planning fault for
		# this disposable verification world, even if rollback is clean.
		authority._quarantined = true
		# Only the freshly created, unclaimed PLANNED site can be rolled back.
		# Unexpected external mutation is not erased or treated as settlement.
		if site.job != null and not site.job._i2b_guard_latched and site.job.state == ConstructionJob.State.PLANNED and site.get_parent() == get_parent() and site._reserved_belts.is_empty() and not site.job._power_available and not site.job._materials_available and not site.job._workers_available and site.job.get_progress() == 0.0:
			site.set_process(false)
			site.set_physics_process(false)
			site.job.cancel()
		else:
			authority._quarantined = true
			site.set_process(false)
			site.set_physics_process(false)
		_i2_result(&"site_enrollment_rejected")
		return null
	_i2_result(&"planned")
	return site

func _authorize_blueprint_site(_site: ConstructionSite) -> bool:
	_i2_result(&"I2B1A_execution_not_enabled")
	return false

func _authorize_all_blueprint_sites() -> int:
	_i2_result(&"I2B1A_execution_not_enabled")
	return 0

func _authorize_selected_blueprint_sites() -> int:
	_i2_result(&"I2B1A_execution_not_enabled")
	return 0

func _cancel_blueprint_site(site: ConstructionSite) -> bool:
	var authority := _i2_owner()
	if authority == null or not authority.cancel_planned_site(site, self):
		_i2_result(&"cancel_denied")
		return false
	_i2_result(&"cancel_waiting_for_site_exit")
	return true

# Explicitly close alternate inherited creation routes even if called
# directly on the adapter; their normal legacy callers are flag-disabled.
func _create_straight_conveyor_blueprint(_definition: BuildingDefinition, _placement: Transform3D) -> ConstructionSite:
	return null

func _commit_blueprint_route_tiles(_tiles: Array[Transform3D], _definition: BuildingDefinition, _start_target: Dictionary = {}, _end_target: Dictionary = {}) -> int:
	return 0

func _place_timed_storage_site(_definition: BuildingDefinition, _placement_transform: Transform3D) -> ConstructionSite:
	return null

func _commit_planned_storage_belt(_site: ConstructionSite, _input_side: bool, _placement_transform: Transform3D) -> ConveyorSegment:
	return null

func _direct_build_site_at(definition: BuildingDefinition, placement: Transform3D) -> ConstructionSite:
	if not _direct_allowed(definition) or blueprint_mode_active or not placement_mode_active or demolition_mode_active or not is_instance_valid(placement_ghost) or not _preview_matches(definition) or not placement_ghost.global_transform.is_equal_approx(placement):
		return null
	var site := _create_blueprint_site(definition, placement)
	if is_instance_valid(site):
		_authorize_blueprint_site(site)
	return site

func _commit_direct_build_from_preview() -> ConstructionSite:
	if not _direct_allowed(_get_selected_building_definition()) or blueprint_mode_active or not placement_mode_active or demolition_mode_active:
		_i2_result(&"direct_build_denied")
		return null
	placement_is_valid = false
	_update_placement_preview()
	if not placement_is_valid or not is_instance_valid(placement_ghost) or _snap_denied(_get_selected_building_definition()) or not _blueprint_placement_clear(_get_selected_building_definition(), placement_ghost.global_transform):
		_i2_result(&"invalid_or_blocked_preview")
		return null
	return _direct_build_site_at(_get_selected_building_definition(), placement_ghost.global_transform)
