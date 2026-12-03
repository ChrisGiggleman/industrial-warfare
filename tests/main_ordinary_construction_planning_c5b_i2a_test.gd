extends Node3D

const WORLD := preload("res://scenes/core/playable_main_ordinary_construction_c5b_i2.tscn")
const MAIN := preload("res://scenes/core/main.tscn")
const I1 := preload("res://scenes/core/playable_main_construction_foundation_c5b_i1.tscn")
const AUTHORITY := preload("res://scripts/ui/main_ordinary_construction_authority_c5b_i2.gd")
const INTERACTION := preload("res://scripts/ui/main_ordinary_construction_interaction_c5b_i2.gd")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const STORAGE := preload("res://data/buildings/test_storage.tres")
const BELT := preload("res://data/buildings/conveyor_belt.tres")
const PLACE := Transform3D(Basis.IDENTITY, Vector3(-4.5, 0, 0.5))
const OTHER := Transform3D(Basis(Vector3.UP, PI / 2.0), Vector3(-7.5, 0, 0.5))
var world: Node3D
var authority: MainOrdinaryConstructionAuthorityC5BI2
var wi: MainOrdinaryConstructionInteractionC5BI2
var passed: int = 0

func _ready() -> void:
	call_deferred("_checks")

func _frames(count: int = 3) -> void:
	for i: int in range(count):
		await get_tree().physics_frame
		await get_tree().process_frame

func _clear() -> void:
	if is_instance_valid(wi):
		wi._destroy_placement_ghost()
	if is_instance_valid(world):
		world.free()
	world = null
	wi = null
	authority = null
	await _frames(3)

func _prepare() -> void:
	world = WORLD.instantiate() as Node3D
	authority = world.get_node("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2
	wi = world.get_node("WorldInteraction") as MainOrdinaryConstructionInteractionC5BI2

func _attach() -> void:
	add_child(world)
	await _frames(5)

func _fresh() -> void:
	await _clear()
	_prepare()
	await _attach()

func _mode(definition: BuildingDefinition, planning: bool) -> void:
	# Direct geometry seam for isolated test, not synthetic mouse proof.
	# Manual F6 checks actual inherited input/ghost/cursor in current_scene.
	wi.placement_mode_active = true
	wi.demolition_mode_active = false
	wi.selected_building_index = wi.buildable_definitions.find(definition)
	if wi.blueprint_mode_active != planning:
		assert(wi._toggle_blueprint_mode())

func _leave() -> void:
	wi.placement_mode_active = false
	wi.blueprint_mode_active = false
	wi._destroy_placement_ghost()

func _sites() -> Array[Node]:
	return world.find_children("*", "ConstructionSite", true, false)

func _press_count() -> int:
	var count := 0
	for node: Node in world.get_children():
		if node.scene_file_path == PRESS.building_scene.resource_path and not node.is_in_group("construction_preview"):
			count += 1
	return count

func _pass(label: String, description: String) -> void:
	passed += 1
	print("PASS ", label, ": ", description)

func _checks() -> void:
	var main := MAIN.instantiate() as Node3D
	var i1 := I1.instantiate() as Node3D
	var bare := AUTHORITY.new() as MainOrdinaryConstructionAuthorityC5BI2
	assert(not bare.enable_foundation and not bare.can_authorize_active_job())
	bare.free()
	assert(str(ProjectSettings.get_setting("application/run/main_scene")) == "uid://cu438d6ipbh1t")
	assert(main.get_node_or_null("OrdinaryConstructionAuthority") == null and i1.get_node_or_null("OrdinaryConstructionAuthority") == null)
	assert(not main.get_node("WorldInteraction").get("enable_blueprint_planning") and not i1.get_node("WorldInteraction").get("enable_blueprint_planning"))
	_prepare()
	assert(world.scene_file_path == WORLD.resource_path and wi.enable_blueprint_planning)
	assert(wi.get_script().get_base_script() == main.get_node("WorldInteraction").get_script())
	assert(wi.buildable_definitions == main.get_node("WorldInteraction").get("buildable_definitions") and wi.buildable_definitions.size() == 9)
	main.free()
	i1.free()
	await _attach()
	var s := authority.preflight_snapshot()
	assert(s.ready and s.reason == &"ready_planning" and s.can_plan and not s.active_authorization, str(s))
	assert(s.registered_nodes == 1 and s.edges == 0 and s.energized_nodes == 1 and s.available_nameplate == 12 and s.allocation_requests == 0 and s.stock == 0 and s.capacity == 40)
	assert(wi.camera == world.get_node("CameraRig/Camera3D") and wi.build_hud == world.get_node("BuildHUD"))
	assert(not wi.blueprint_sandbox_debug_requirements and not wi.enable_blueprint_route_tool and not wi.enable_blueprint_area_selection and not wi.enable_blueprint_construction_priorities and not wi.enable_connected_storage_blueprints)
	_pass("A", "Actual inherited Main and exact I2A adapter; Main/I1 remain default-off")

	_mode(PRESS, false)
	wi.placement_is_valid = true
	wi._try_place_object()
	assert(wi.i2_last_result == &"press_requires_blueprint_mode_P" and _press_count() == 0 and _sites().is_empty())
	assert(wi._create_blueprint_site(PRESS, PLACE) == null)
	_leave()
	_pass("B", "Instant Press denied even with a stale valid flag")

	_mode(PRESS, true)
	assert(wi.blueprint_mode_active)
	assert(authority.preview_planned_admission(PRESS, PLACE, wi))
	assert(_sites().is_empty() and authority.preflight_snapshot().stock == 0)
	wi.placement_is_valid = true # stale flag with no real ghost must not commit
	wi._commit_blueprint_from_preview()
	assert(wi.i2_last_result == &"invalid_preview" and _sites().is_empty())
	_leave()
	_pass("C", "Blueprint toggle and read-only preview; missing ghost cannot commit")

	_mode(PRESS, true)
	for t: Transform3D in [
		Transform3D(Basis.IDENTITY, Vector3(-4.25, 0, 0.5)),
		Transform3D(Basis(Vector3.UP, PI / 4.0), PLACE.origin),
		Transform3D(Basis.IDENTITY.scaled(Vector3(2, 1, 1)), PLACE.origin),
		Transform3D(Basis.IDENTITY, Vector3(-4.5, 1, 0.5)),
		Transform3D(Basis.IDENTITY, Vector3(-4.5, 0, 3.5)),
		Transform3D(Basis.IDENTITY, Vector3(0.5, 0, 0.5)),
		Transform3D(Basis.IDENTITY, Vector3(5.5, 0, 5.5)),
		Transform3D(Basis.IDENTITY, Vector3(9.5, 0, 9.5))
	]:
		assert(not authority.preview_planned_admission(PRESS, t, wi), str(t))
		assert(wi._create_blueprint_site(PRESS, t) == null)
	var snap := ConveyorSegment.new()
	wi.building_placement_snap_belt = snap
	assert(not authority.preview_planned_admission(PRESS, PLACE, wi))
	wi.building_placement_snap_belt = null
	snap.free()
	assert(_sites().is_empty())
	_leave()
	_pass("D", "Off-grid, rotated/scaled, unsupported floor, occupied and port-linked candidates denied")

	_mode(STORAGE, true)
	assert(wi._create_blueprint_site(STORAGE, PLACE) == null)
	wi._try_place_object()
	assert(wi.i2_last_result == &"unsupported_blueprint_definition")
	wi.selected_building_index = wi.buildable_definitions.find(BELT)
	assert(wi._create_straight_conveyor_blueprint(BELT, PLACE) == null)
	var tiles: Array[Transform3D] = [PLACE]
	assert(wi._commit_blueprint_route_tiles(tiles, BELT) == 0)
	assert(wi._place_timed_storage_site(STORAGE, PLACE) == null and _sites().is_empty())
	_leave()
	_pass("E", "Unsupported planning and alternate creation paths closed")

	_mode(PRESS, true)
	var site := wi._create_blueprint_site(PRESS, PLACE)
	assert(is_instance_valid(site) and site.get_parent() == world and _sites().size() == 1 and _press_count() == 0)
	var job := site.job
	assert(job.state == ConstructionJob.State.PLANNED and job.get_progress() == 0.0 and job.get_remaining_seconds() == PRESS.construction_seconds)
	assert(site.target_definition == PRESS and site.footprint == Vector2i(2, 2) and site.global_transform.is_equal_approx(PLACE))
	assert(not site.is_processing() and not site.is_physics_processing() and not site._collision.disabled)
	s = authority.preflight_snapshot()
	assert(s.ready and s.reason == &"planned_busy" and not s.can_plan and s.planned_id == site.get_instance_id())
	_leave()
	_pass("F", "Actual original definition-driven site/job and reserved footprint")

	_mode(PRESS, true)
	assert(wi._create_blueprint_site(PRESS, OTHER) == null and _sites().size() == 1)
	assert(not wi._authorize_blueprint_site(site) and wi.i2_last_result == &"I2A_execution_not_enabled")
	assert(wi._authorize_all_blueprint_sites() == 0 and wi._authorize_selected_blueprint_sites() == 0 and not authority.can_authorize_active_job(site))
	assert(job.state == ConstructionJob.State.PLANNED and job.get_progress() == 0.0)
	assert(not job._power_available and not job._materials_available and not job._workers_available)
	_leave()
	await _frames(8)
	assert(job.state == ConstructionJob.State.PLANNED and job.get_progress() == 0.0 and _press_count() == 0)
	_pass("G", "One-plan limit and E/bulk denial; no work after real frames")

	var foreign := ConstructionSite.new()
	assert(foreign.setup_with_definition_job(PRESS))
	assert(not wi._cancel_blueprint_site(foreign))
	foreign.free()
	assert(not wi._cancel_blueprint_site(null))
	_mode(PRESS, true)
	assert(wi._cancel_blueprint_site(site))
	assert(job.state == ConstructionJob.State.CANCELLED and site.is_queued_for_deletion())
	assert(authority.preflight_snapshot().settling and not authority.preflight_snapshot().can_plan)
	assert(not wi._cancel_blueprint_site(site) and wi._create_blueprint_site(PRESS, OTHER) == null)
	_leave()
	await _frames(5)
	assert(not is_instance_valid(site) and _sites().is_empty() and authority.preflight_snapshot().can_plan)
	_pass("H", "Only original unclaimed plan cancelled; slot held until real exit and frame sync")

	_mode(PRESS, true)
	var next := wi._create_blueprint_site(PRESS, OTHER)
	assert(is_instance_valid(next) and next.job != job and next.global_transform.is_equal_approx(OTHER))
	assert(wi._cancel_blueprint_site(next))
	_leave()
	await _frames(5)
	assert(_sites().is_empty() and authority.preflight_snapshot().can_plan)
	_pass("I", "Rotated second plan and retirement in same world without reset")

	var hub := world.get_node("MainHub") as PrototypePowerStructure
	var stock := hub.get_node("InventoryComponent") as InventoryComponent
	var logistics := world.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var builder := world.get_node("ConstructionDrone") as PrototypeConstructionWorkerDrone
	assert(stock.get_total_amount() == 0 and stock.get_mutation_revision() == 0 and stock._drone_stock_claims.is_empty() and stock._drone_return_claims.is_empty())
	assert(not hub.has_meta(&"iw_prototype_starter_stock_seeded"))
	for drone: PrototypeConstructionWorkerDrone in [logistics, builder]:
		assert(drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and drone.cargo_amount() == 0 and not drone.grants_worker_readiness())
		assert(not drone.is_processing() and not drone.is_physics_processing())
	assert(not authority.is_processing() and not authority.is_physics_processing())
	s = authority.preflight_snapshot()
	assert(s.allocation_requests == 0 and s.registered_nodes == 1 and s.edges == 0 and s.stock == 0 and s.logistics_position == Vector3(-5.15, 2, 3.5) and s.builder_position == Vector3(-3.85, 2, 3.5))
	_pass("J", "No seed, claims, cargo, movement, allocations or construction driver")

	# Exercise actual inherited normal placement commit, which uses
	# current_scene (the test root here). Actual mouse placement is manual.
	_mode(STORAGE, false)
	wi._create_placement_ghost()
	assert(is_instance_valid(wi.placement_ghost))
	wi.current_placement_position = Vector3(-1, 0, 4)
	wi.placement_ghost.global_position = wi.current_placement_position
	wi.placement_is_valid = wi._is_placement_clear()
	assert(wi.placement_is_valid)
	wi._try_place_object()
	var built: Node3D = null
	for child: Node in get_children():
		if child.scene_file_path == STORAGE.building_scene.resource_path and not child.is_in_group("construction_preview"):
			built = child as Node3D
	assert(is_instance_valid(built) and built.get_node_or_null("BuildingRuntime") != null and _sites().is_empty())
	built.free()
	_leave()
	await _frames(3)
	_pass("K", "Other normal-mode building delegates to actual legacy commit")

	await _clear()
	_prepare()
	authority.enable_foundation = false
	await _attach()
	assert(authority.preflight_snapshot().reason == &"disabled")
	_mode(PRESS, true)
	assert(wi._create_blueprint_site(PRESS, PLACE) == null)
	wi._try_place_object()
	_leave()
	assert(_sites().is_empty() and _press_count() == 0)
	authority.enable_foundation = true
	assert(not authority.configure_foundation())
	_pass("L", "Disabled startup and late configuration cannot authorize planning")

	await _fresh()
	authority.free()
	authority = null
	_mode(PRESS, false)
	wi.placement_is_valid = true
	wi._try_place_object()
	assert(wi.i2_last_result == &"press_requires_blueprint_mode_P")
	wi._toggle_blueprint_mode()
	wi._try_place_object()
	assert(wi.i2_last_result == &"authority_unavailable" and _sites().is_empty() and _press_count() == 0)
	_leave()
	_pass("M", "Missing authority cannot fall back to instant Press")

	await _fresh()
	var duplicate := AUTHORITY.new() as MainOrdinaryConstructionAuthorityC5BI2
	world.add_child(duplicate)
	assert(not authority.preflight_snapshot().ready)
	_mode(PRESS, true)
	assert(wi._create_blueprint_site(PRESS, PLACE) == null)
	duplicate.free()
	assert(authority.preflight_snapshot().can_plan)
	var outsider := INTERACTION.new() as MainOrdinaryConstructionInteractionC5BI2
	outsider.name = "ForeignInteraction"
	world.add_child(outsider)
	assert(not outsider._toggle_blueprint_mode() and outsider._create_blueprint_site(PRESS, PLACE) == null)
	outsider.free()
	_leave()
	_pass("N", "Duplicate authority and foreign adapter rejected")

	_mode(PRESS, true)
	site = wi._create_blueprint_site(PRESS, PLACE)
	assert(is_instance_valid(site))
	# Deliberate raw legacy authorization in the test ONLY. I2A observes
	# this fault; it does not claim to secure the shared legacy Job API.
	assert(site.job.authorize())
	assert(authority.preflight_snapshot().reason == &"quarantined")
	assert(not wi._cancel_blueprint_site(site) and wi._create_blueprint_site(PRESS, OTHER) == null and not site.is_processing())
	_leave()
	await _clear()
	_pass("O", "Unexpected raw job transition quarantines original world; no replacement")
	assert(passed == 15)
	print("I2A PLANNING SMOKE: 15/15 labeled sections passed")
