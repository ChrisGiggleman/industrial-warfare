extends Node
class_name MainOrdinaryConstructionAuthorityC5BI2B

var opening_observer: Node

# I2B1-A: separate exact-scope foundation, original guarded job and
# test-only unclaimed queue transition. No inventory or work permissions.
@export var enable_foundation: bool = false
# Set before tree entry only by the exact B F6 fixture.
@export var enable_reservation_verification: bool = false
@export var enable_physical_logistics_verification: bool = false
const C_VERIFICATION_SCOPE := "res://tests/main_ordinary_construction_physical_logistics_c5b_i2b1c_test.tscn"
const C_VERIFICATION_SCRIPT := "res://tests/main_ordinary_construction_physical_logistics_c5b_i2b1c_test.gd"
@export var enable_physical_return_verification: bool = false
var _d_mode: bool = false
@export var enable_escrow_verification: bool = false
const A_SCOPE := "res://tests/main_ordinary_construction_escrow_c5b_i2b2a_test.tscn"
const A_SCRIPT := "res://tests/main_ordinary_construction_escrow_c5b_i2b2a_test.gd"
const A_POWER_DEMAND: int = 7
var _a_mode: bool = false
@export var enable_builder_execution_verification: bool = false
const B2B_SCOPE := "res://tests/main_ordinary_construction_builder_c5b_i2b2b_test.tscn"
const B2B_SCRIPT := "res://tests/main_ordinary_construction_builder_c5b_i2b2b_test.gd"
var _i2b2_b_mode: bool = false
@export var enable_construction_completion_verification: bool = false
@export var enable_recovery_verification: bool = false
const I2C_SCOPE := "res://tests/main_ordinary_construction_recovery_c5b_i2c_test.tscn"
const I2C_SCRIPT := "res://tests/main_ordinary_construction_recovery_c5b_i2c_test.gd"
var _i2c_mode: bool = false
var _i2c_controller_ref: WeakRef
const C2_SCOPE := "res://tests/main_ordinary_construction_completion_c5b_i2b2c_test.tscn"
const C2_SCRIPT := "res://tests/main_ordinary_construction_completion_c5b_i2b2c_test.gd"
const C2_PRESS_SCENE := "res://scenes/buildings/prototype_ammunition_press.tscn"
var _i2b2_c_mode: bool = false
var _c2_phase: StringName = &"idle"
var _c2_busy: bool = false
var _c2_permit: StringName = &""
var _c2_delta: float = 0.0
var _c2_state_seen: bool = false
var _c2_job_seen: bool = false
var _c2_building_seen: bool = false
var _c2_escrow_exit_seen: bool = false
var _c2_builder_exit_seen: bool = false
var _c2_building_ref: WeakRef
var _c2_old_body_ref: WeakRef
var _c2_material: Dictionary = {}
var _c2_receipt: Dictionary = {}
var _c2_exit_receipt: Dictionary = {}
var _c2_retirement: Dictionary = {}
var _c2_exit_physics: int = -1
var _c2_exit_process: int = -1
var _c2_fault_reason: StringName = &""
var _c2_fault_phase: StringName = &""
var _i2b2_b_controller_ref: WeakRef
var _i2b2_b_token: RefCounted
var _i2b2_b_action: StringName = &""
var _i2b2_b_permit: bool = false
var _i2b2_b_job_permit: bool = false
var _i2b2_b_delta: float = 0.0
var _i2b2_b_last_frame: int = -1
var _i2b2_b_faulting: bool = false
var _i2b2_b_revoke_permit: bool = false
var _i2b2_b_fault_reason: StringName = &""
var _a_escrow_ref: WeakRef
var _a_token: RefCounted
var _a_busy: bool = false
var _a_action: StringName = &""
var _a_permits: Array[StringName] = []
var _a_allocation_order: int = -1
var _a_fault_reason: StringName = &""
const D_SCOPE := "res://tests/main_ordinary_construction_physical_return_c5b_i2b1d_test.tscn"
const D_SCRIPT := "res://tests/main_ordinary_construction_physical_return_c5b_i2b1d_test.gd"
var _c_mode: bool = false
var _c_launched: bool = false
var _c_busy: bool = false
var _c_action: StringName = &""
var _c_permit_open: bool = false
var _c_controller_ref: WeakRef
var _c_stage_ref: WeakRef
var c_last_result: StringName = &"not_attempted"
const B_VERIFICATION_SCOPE := "res://tests/main_ordinary_construction_material_reservation_c5b_i2b1b_test.tscn"
const B_VERIFICATION_SCRIPT := "res://tests/main_ordinary_construction_material_reservation_c5b_i2b1b_test.gd"
var _b_mode: bool = false
var _b_seeded: bool = false
var _b_busy: bool = false
var _b_helper_action: StringName = &""
var _b_helper_ref: WeakRef
var _b_dock_ref: WeakRef
var _b_body_ref: WeakRef
var _b_collision_ref: WeakRef
var _b_shape: BoxShape3D
var _b_bill: Dictionary = {}
var _b_geometry_ready: bool = false
var _b_deny_queue_once: bool = false
var b_last_result: StringName = &"not_attempted"
var c1r_admission_detail: StringName = &"not_attempted"
const SCOPE := "res://scenes/core/playable_main_ordinary_construction_c5b_i2b.tscn"
const HUB_SCENE := "res://scenes/buildings/prototype_main_hub.tscn"
const INTERACTION_PATH := "res://scripts/ui/main_ordinary_construction_interaction_c5b_i2b.gd"
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
# U1A canonical contract foundation. This does not admit a new scene or
# authorize Storage yet; admission must bind this record to its own mission.
const U1A_STORAGE := preload("res://data/buildings/test_storage.tres")
const U1A_INGOT := preload("res://data/items/test_ingot.tres")
const U1A_WORLD := "res://scenes/core/main_gameplay_u1a.tscn"
const P2B_WORLD := "res://scenes/core/main_gameplay_p2b.tscn"
const P4_WORLD := "res://scenes/core/main_gameplay_p4.tscn"
const P5A_WORLD := "res://scenes/core/main_gameplay_p5a.tscn"
const P5A1_WORLD := "res://scenes/core/main_gameplay_p5a1.tscn"
const P5B_WORLD := "res://scenes/core/main_gameplay_p5b.tscn"
const P5C_WORLD := "res://scenes/core/main_gameplay_p5c.tscn"
const P2A_WORLD := "res://scenes/core/main_gameplay_p2a.tscn"
const U1B_WORLD := "res://scenes/core/main_gameplay_u1b.tscn"
const BELT := preload("res://data/buildings/conveyor_belt.tres")
const LARGE := preload("res://data/buildings/test_building_large.tres")
const GUN := preload("res://data/buildings/regional_turret.tres")

func is_gun(definition: BuildingDefinition) -> bool:
	return definition == GUN and _scope().scene_file_path == P5C_WORLD and u1b_context()

const POLE := preload("res://data/buildings/line_pole.tres")
const SOLAR := preload("res://data/buildings/solar_array.tres")
const ELECTRIC := {
	POLE: [&"line_pole", preload("res://scenes/buildings/line_pole.tscn"), 1, 2.0],
	SOLAR: [&"solar_array", preload("res://scenes/buildings/solar_array.tscn"), 4, 5.0],
}

func electric_catalog() -> bool:
	var grid := _scope().get_node_or_null(^"Distribution")
	return grid != null and grid.get_script() == preload("res://scripts/distribution.gd") and defensive_catalog()

func electric(d: BuildingDefinition) -> bool:
	return ELECTRIC.has(d) and electric_catalog()

const WALL := preload("res://data/buildings/perimeter_wall.tres")
const GATE := preload("res://data/buildings/personnel_gate.tres")
const BARRIERS := {
	WALL: [&"perimeter_wall", preload("res://scenes/buildings/perimeter_wall.tscn"), 1, 2.0],
	GATE: [&"personnel_gate", preload("res://scenes/buildings/personnel_gate.tscn"), 2, 5.0],
}

func defensive_catalog() -> bool:
	var world := _scope()
	return world.scene_file_path == P5C_WORLD and world.has_node("Perimeter") and world.get_node("Perimeter").get_script() == preload("res://scripts/perimeter.gd")

func barrier(definition: BuildingDefinition) -> bool:
	return BARRIERS.has(definition) and defensive_catalog()

const SILO := preload("res://data/buildings/ammo_silo.tres")
const SILO_RECIPE := [&"ammo_silo", preload("res://scenes/buildings/ammo_silo.tscn"), 3, 10.0]

func is_silo(definition: BuildingDefinition) -> bool:
	return definition == SILO and _scope().scene_file_path in [P5B_WORLD, P5C_WORLD]

const U1B_RECIPES := {
	BELT: [&"conveyor_belt", preload("res://scenes/logistics/conveyor_straight.tscn"), 1, 2.0],
	preload("res://data/buildings/conveyor_merger.tres"): [&"conveyor_merger", preload("res://scenes/buildings/conveyor_merger.tscn"), 2, 5.0],
	preload("res://data/buildings/conveyor_splitter.tres"): [&"conveyor_splitter", preload("res://scenes/buildings/conveyor_splitter.tscn"), 2, 5.0],
	LARGE: [&"test_building_large", preload("res://scenes/buildings/test_building_large.tscn"), 8, 20.0],
}
@export var enable_u1b := false
var _u1b_mode := false

func _expected_radius() -> float:
	if _scope().scene_file_path in [P5A1_WORLD, P5B_WORLD, P5C_WORLD]:
		var plans := _scope().get_node_or_null("ConstructionPlans")
		if _live(plans) and plans.get_script() != null and plans.get_script().resource_path == "res://scripts/p5a1_plans.gd":
			return plans.radius()
		return 0.0
	return 4.5

func _successor_path(world: Node) -> String:
	return world.scene_file_path if world.scene_file_path in [P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] else U1B_WORLD

func u1b_context() -> bool:
	return _u1b_mode and enable_u1b and u1a_context()

const P3 := preload("res://scripts/components/mixed_construction_load.gd")

# Only these debug roots can request accounting missions. A game launched
# directly, including the P2B F5 project, never admits a mixed plan.
func p3_fixture() -> bool:
	if not OS.is_debug_build() or _scope().scene_file_path != P2B_WORLD or not u1b_context():
		return false
	for root in get_tree().root.get_children():
		if root.scene_file_path in P3.FIXTURES and root.get_script() != null and root.get_script().resource_path == "res://tests/p3_accounting.gd" and root.get("world") == _scope():
			return true
	return false

func p4_machine(definition: BuildingDefinition) -> bool:
	return definition in [P3.EXTRACTOR, P3.SMELTER] and u1b_context() and _scope().scene_file_path in [P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD]

func mission_spec(definition: BuildingDefinition) -> Dictionary:
	if p4_machine(definition) or is_gun(definition):
		return P3.spec(definition, true)
	if P3.RECIPES.has(definition) and p3_fixture():
		return P3.spec(definition)
	if not u1b_context() or not (U1B_RECIPES.has(definition) or barrier(definition) or electric(definition) or is_silo(definition)):
		return u1a_definition_contract(definition)
	var recipe: Array = ELECTRIC[definition] if electric(definition) else SILO_RECIPE if is_silo(definition) else (BARRIERS[definition] if barrier(definition) else U1B_RECIPES[definition])
	if definition.building_id != recipe[0] or definition.building_scene != recipe[1] or definition.footprint_tiles != Vector2i.ONE or definition.construction_seconds != recipe[3] or definition.construction_materials.size() != 1:
		return {}
	var line := definition.construction_materials[0]
	if not is_instance_valid(line) or line.item != U1A_INGOT or line.amount != recipe[2]:
		return {}
	var result := {"definition": definition, "building_id": recipe[0], "scene": recipe[1], "scene_path": definition.building_scene.resource_path, "footprint": Vector2i.ONE, "duration": recipe[3], "line": line, "item": U1A_INGOT, "amount": recipe[2], "demand": A_POWER_DEMAND}
	result.make_read_only()
	return result

func _mission_matches(spec: Dictionary, definition: BuildingDefinition) -> bool:
	return not spec.is_empty() and spec.is_read_only() and spec == mission_spec(definition)

static func migrated_path(path: String) -> bool:
	for recipe: Array in U1B_RECIPES.values() + BARRIERS.values() + ELECTRIC.values():
		if path == recipe[1].resource_path:
			return true
	return false

var _u1a_mission_contract: Dictionary = {}
var _u1a_candidate_spec: Dictionary = {}
@export var enable_u1a: bool = false
var _u1a_mode: bool = false

func u1a_context() -> bool:
	return _u1a_mode and enable_u1a and _i2c_c_context()

func u1a_active_spec() -> Dictionary:
	if not u1a_context():
		return u1a_definition_contract(PRESS)
	var spec: Dictionary = _u1a_mission_contract.get("definition_spec", {})
	if spec.is_empty():
		spec = _u1a_candidate_spec
	return spec if not spec.is_empty() else u1a_definition_contract(PRESS)

func u1a_active_amount() -> int:
	return int(u1a_active_spec().get("amount", 0)) if u1a_context() else 5

func u1a_active_duration() -> float:
	return float(u1a_active_spec().get("duration", 0.0)) if u1a_context() else 18.0

func u1a_read_bill(definition: BuildingDefinition) -> Dictionary:
	if not u1a_context():
		return {}
	var spec := mission_spec(definition)
	if spec.is_empty():
		return {}
	var bill := {"line": spec.line, "item": spec.item, "amount": spec.amount}
	if spec.has("materials"):
		bill["materials"] = spec.materials
	bill.make_read_only()
	return bill

func _u1a_site_definition_valid(site: ConstructionSite) -> bool:
	if not _live(site):
		return false
	if not u1a_context():
		return site.target_definition == PRESS and site.footprint == PRESS.footprint_tiles
	var spec := u1a_active_spec()
	return _mission_matches(spec, site.target_definition) and site.footprint == spec.footprint

func _u1a_mission_valid(site: ConstructionSite) -> bool:
	if not u1a_context():
		return true
	return not _u1a_mission_contract.is_empty() and _u1a_mission_contract.is_read_only() and _u1a_mission_contract.job == _job and _u1a_mission_contract.generation == _guard_token and _u1a_mission_contract.site_id == _plan_id and _u1a_mission_contract.placement.is_equal_approx(_plan_transform) and _live(site) and site.get_instance_id() == _plan_id and _u1a_site_definition_valid(site)

static func u1a_definition_contract(definition: BuildingDefinition) -> Dictionary:
	if definition != PRESS and definition != U1A_STORAGE:
		return {}
	var storage := definition == U1A_STORAGE
	var id := &"test_storage" if storage else &"prototype_ammunition_press"
	var scene_path := "res://scenes/buildings/test_storage.tscn" if storage else C2_PRESS_SCENE
	var footprint := Vector2i(1, 3) if storage else Vector2i(2, 2)
	var duration := 10.0 if storage else 18.0
	var amount := 3 if storage else 5
	if definition.building_id != id or not is_instance_valid(definition.building_scene) or definition.building_scene.resource_path != scene_path or definition.footprint_tiles != footprint or definition.construction_seconds != duration or definition.construction_materials.size() != 1:
		return {}
	var line := definition.construction_materials[0]
	if not is_instance_valid(line) or line.item != U1A_INGOT or line.amount != amount:
		return {}
	var result := {"definition": definition, "building_id": id, "scene": definition.building_scene, "scene_path": scene_path, "footprint": footprint, "duration": duration, "line": line, "item": U1A_INGOT, "amount": amount, "demand": A_POWER_DEMAND}
	result.make_read_only()
	return result

static func u1a_definition_matches(contract: Dictionary, definition: BuildingDefinition) -> bool:
	return not contract.is_empty() and contract.is_read_only() and contract == u1a_definition_contract(definition)

# Only a real admitted successor-world mission may select a non-Press clock.
# The current checkpoint does not yet create or bind such a mission.
func u1a_guarded_clock_duration(job: ConstructionJob, generation: RefCounted) -> float:
	var world := _scope()
	var site := _original_site()
	if not _live(world) or world.scene_file_path != (_successor_path(world) if _u1b_mode else U1A_WORLD) or not _exact_scope() or not _latched or _quarantined or _exiting or not _live(site) or job == null or job != _job or job != site.job or generation == null or generation != _guard_token:
		return 0.0
	var record := _u1a_mission_contract
	if record.is_empty() or not record.is_read_only() or record.get("job") != job or record.get("generation") != generation or record.get("site_id") != site.get_instance_id() or site.get_instance_id() != _plan_id:
		return 0.0
	var spec: Dictionary = record.get("definition_spec", {})
	if not _mission_matches(spec, site.target_definition):
		return 0.0
	return float(spec.duration)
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

# I2C-B: separately authored, startup-only player admission.
@export var enable_interactive_construction: bool = false
const I2C_B_WORLD := "res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn"
const I2C_B_HOST := "res://tests/main_ordinary_construction_interactive_c5b_i2c_test.tscn"
const I2C_B_HOST_SCRIPT := "res://tests/main_ordinary_construction_interactive_c5b_i2c_test.gd"
const I2C_B_DRIVER_SCRIPT := "res://scripts/ui/main_ordinary_construction_driver_c5b_i2c.gd"
const I2C_B_INTERACTION_SCRIPT := "res://scripts/ui/main_ordinary_construction_interaction_c5b_i2c.gd"
@export var enable_main_gameplay_construction: bool = false
const I2C_C_WORLD := "res://scenes/core/main_gameplay_c5b_i2c_c.tscn"
const I2C_C_INTERACTION_SCRIPT := "res://scripts/ui/main_ordinary_construction_interaction_c5b_i2c_c.gd"
var _i2c_c_mode: bool = false
var _i2c_b_mode: bool = false
var _i2c_b_driver_ref: WeakRef
var _i2c_b_dispatch_active: bool = false
var _i2c_b_pending: Dictionary = {}
var _i2c_b_last_frame: int = -1

# Used only by the authored workers during their ready callbacks, before
# the authority's own startup latch. Runtime actions require the latch.
func _i2c_b_authored(startup: bool = false) -> bool:
	var world := _scope()
	var production := enable_main_gameplay_construction
	if not startup and (production != _i2c_c_mode or enable_u1a != _u1a_mode or enable_u1b != _u1b_mode):
		return false
	if not enable_interactive_construction or not _live(world) or world.scene_file_path != ((_successor_path(world) if enable_u1b else U1A_WORLD) if production and enable_u1a else (I2C_C_WORLD if production else I2C_B_WORLD)) or world.get_node_or_null(^"OrdinaryConstructionAuthority") != self:
		return false
	if (enable_u1a and not production) or (enable_u1b and not enable_u1a):
		return false
	if world.scene_file_path in [P5A1_WORLD, P5B_WORLD, P5C_WORLD] and _expected_radius() == 0.0:
		return false
	if world.scene_file_path in [P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD]:
		var industry := world.get_node_or_null(^"Industry")
		var craft := world.get_node_or_null(^"HubCraft")
		var clock := world.get_node_or_null(^"InteractiveConstructionDriver")
		if not _live(industry) or not _live(craft) or not _live(clock) or industry.get_script() == null or industry.get_script().resource_path != "res://scripts/p5a_industry.gd":
			return false
		if craft.get_script() == null or craft.get_script().resource_path != "res://scripts/p2b_hub_craft.gd" or clock.process_physics_priority >= craft.process_physics_priority or craft.process_physics_priority >= industry.process_physics_priority:
			return false
	var current := get_tree().current_scene
	var parent := world.get_parent()
	var direct := parent == get_tree().root and (current == world or (startup and current == null))
	if not direct:
		if production or not is_instance_valid(parent) or parent.scene_file_path != I2C_B_HOST:
			return false
		var host_script := parent.get_script() as Script
		if host_script == null or host_script.resource_path != I2C_B_HOST_SCRIPT or parent.get_node_or_null(^"PlayableMainOrdinaryConstructionC5BI2C") != world or not (current == parent or (startup and current == null)):
			return false
	var driver := world.get_node_or_null(^"InteractiveConstructionDriver")
	var interaction := world.get_node_or_null(^"WorldInteraction")
	if not is_instance_valid(driver) or not is_instance_valid(interaction):
		return false
	var ds := driver.get_script() as Script
	var ins := interaction.get_script() as Script
	if ds == null or ds.resource_path != I2C_B_DRIVER_SCRIPT or ins == null or ins.resource_path != (I2C_C_INTERACTION_SCRIPT if production else I2C_B_INTERACTION_SCRIPT) or not bool(driver.get("enable_interactive_driver")):
		return false
	if not enable_foundation or not enable_reservation_verification or not enable_physical_logistics_verification or not enable_physical_return_verification or not enable_escrow_verification or not enable_builder_execution_verification or not enable_construction_completion_verification or not enable_recovery_verification:
		return false
	return _unique_construction_nodes(world, production)

# Only the descendant census is shared. Never memoize the surrounding live
# checks, mission, history or custody. A script swap need not move its node.
var _census_tick := -1
var _census_world := 0
var _census_production := false

func _invalidate_census() -> void:
	_census_tick = -1

func _unique_construction_nodes(world: Node3D, production: bool) -> bool:
	var tree := get_tree()
	var tick := Engine.get_physics_frames()
	if _census_tick == tick and _census_world == world.get_instance_id() and _census_production == production:
		return true
	_invalidate_census()
	var watch := not _exiting and is_node_ready() and Engine.is_in_physics_frame()
	if watch and not tree.tree_changed.is_connected(_invalidate_census):
		watch = tree.tree_changed.connect(_invalidate_census) == OK
	var count := 0
	var owner_count := 0
	for node: Node in world.find_children("*", "", true, false):
		if watch and not node.script_changed.is_connected(_invalidate_census):
			watch = node.script_changed.connect(_invalidate_census) == OK
		var script := node.get_script() as Script
		if script != null and script.resource_path == I2C_B_DRIVER_SCRIPT:
			count += 1
		if node is MainOrdinaryConstructionAuthorityC5BI2B:
			owner_count += 1
	if count != 1 or (production and owner_count != 1):
		return false
	if watch:
		_census_world = world.get_instance_id()
		_census_production = production
		_census_tick = tick
	return true

func _i2c_b_driver() -> Node:
	return _i2c_b_driver_ref.get_ref() as Node if _i2c_b_driver_ref != null else null

func _i2c_b_context() -> bool:
	if not _i2c_b_mode or not _i2c_b_authored() or not _live(_i2c_b_driver()):
		return false
	var driver := _i2c_b_driver()
	return driver == _scope().get_node_or_null("InteractiveConstructionDriver") and bool(driver.get("_enabled_at_start")) and not driver.is_processing()

func _i2c_b_action_caller(caller: Node) -> bool:
	if _i2c_b_mode:
		return _i2c_b_context() and _i2c_b_dispatch_active and caller == _i2c_b_driver()
	return caller == get_tree().current_scene

func _i2c_b_enter(family: StringName, site: ConstructionSite, caller: Node, action: StringName, delta: float) -> bool:
	if not _i2c_b_mode:
		return true
	if not _i2c_b_action_caller(caller) or _i2c_b_pending.is_empty() or _i2c_b_pending.family != family or _i2c_b_pending.site != site or _i2c_b_pending.action != action or _i2c_b_pending.delta != delta or _i2c_b_pending.generation != _guard_token or _i2c_b_pending.frame != Engine.get_physics_frames():
		return false
	_i2c_b_pending.clear()
	return true

# Bounded external stock for the exact disposable capacity F6 scene only.
# No production input, alternate authority, inventory seed or replenishment.
const U1A_CAPACITY_FIXTURE := "res://tests/main_universal_timed_construction_u1a_capacity_test.tscn"
const U1A_CAPACITY_SCRIPT := "res://tests/main_universal_timed_construction_u1a_capacity_test.gd"

func u1a_capacity_fixture_context(fixture: Node) -> bool:
	if not u1a_context() or not _latched or _quarantined or _exiting or not _live(fixture) or fixture.get_parent() != get_tree().root or fixture.scene_file_path != ("res://tests/u1b_recovery_test.tscn" if u1b_context() else U1A_CAPACITY_FIXTURE) or get_tree().current_scene != _scope():
		return false
	var script := fixture.get_script() as Script
	return script != null and script.resource_path == ("res://tests/u1b_test.gd" if u1b_context() else U1A_CAPACITY_SCRIPT) and fixture.get("world") == _scope() and fixture.get("authority") == self and fixture.get("driver") == _i2c_b_driver() and u1a_active_amount() == (8 if u1b_context() else 3)

func u1a_capacity_fixture_active() -> bool:
	return _i2c_b_dispatch_active and _live(_i2c_b_driver()) and u1a_capacity_fixture_context(_i2c_b_driver().call("u1a_capacity_fixture_caller") as Node)

# Only the registered driver can consume its single frame-bound request.
# Existing verification entrypoints cannot act in B without this envelope.
func i2c_b_dispatch(driver: Node, token: RefCounted, family: StringName, site: ConstructionSite, generation: RefCounted, action: StringName, delta: float) -> bool:
	var frame := Engine.get_physics_frames()
	if not Engine.is_in_physics_frame() or not _i2c_b_context() or not _latched or _quarantined or _exiting or driver != _i2c_b_driver() or _i2c_b_dispatch_active or frame == _i2c_b_last_frame or generation != _guard_token or (site != null and site != _original_site()):
		return false
	var allowed: Dictionary = {
		&"queue": [&"queue"], &"early_cancel": [&"cancel"],
		&"logistics": [&"launch", &"step", &"collect", &"begin_delivery", &"unload", &"home"],
		&"escrow": [&"seal", &"allocate"],
		&"builder": [&"dispatch", &"step", &"grant", &"work"],
		&"completion": [&"terminal", &"confirm_exit", &"return_begin", &"return_step", &"retire"],
		&"recovery": [&"pause", &"park_step", &"resume_begin", &"resume_step", &"repark", &"resume_grant", &"cancel_begin", &"cancel_retry", &"cancel_builder_step", &"cancel_to_stage", &"cancel_pickup", &"cancel_to_dock", &"cancel_deposit", &"cancel_to_home", &"cancel_finish", &"cancel_confirm", &"rearm"]}
	if family == &"recovery" and action in [&"cancel_capacity_fill", &"cancel_capacity_drain"] and u1a_capacity_fixture_context(driver.call("u1a_capacity_fixture_caller") as Node):
		allowed[&"recovery"].append(action)
	if not allowed.has(family) or action not in allowed[family] or not bool(driver.call("_take_dispatch", self, token, family, site, generation, action, delta, frame)):
		return false
	_i2c_b_last_frame = frame
	_i2c_b_dispatch_active = true
	_i2c_b_pending = {"family": family, "site": site, "action": action, "delta": delta, "generation": generation, "frame": frame}
	var ok := false
	match family:
		&"queue": ok = reserve_and_queue_c_for_verification(site, driver)
		&"early_cancel":
			if _i2c_b_enter(family, site, driver, action, delta):
				ok = delta == 0.0 and _b_cancel(site, (_refs["interaction"] as WeakRef).get_ref() as Node)
		&"logistics": ok = physical_action_for_verification(site, driver, action, delta)
		&"escrow": ok = delta == 0.0 and escrow_action_for_verification(site, driver, action)
		&"builder": ok = builder_action_for_verification(site, driver, action, delta)
		&"completion": ok = completion_action_for_verification(site, driver, action, delta)
		&"recovery":
			var recovery := _i2c_recovery_controller()
			ok = _live(recovery) and bool(recovery.call("request", self, driver, site, action, delta))
	var consumed := _i2c_b_pending.is_empty()
	_i2c_b_pending.clear()
	_i2c_b_dispatch_active = false
	return ok and consumed

func _ready() -> void:
	_u1a_mode = enable_u1a
	_u1b_mode = enable_u1b
	_i2c_c_mode = enable_main_gameplay_construction
	_i2c_b_mode = enable_interactive_construction
	if _i2c_b_mode and _i2c_b_authored(true):
		_i2c_b_driver_ref = weakref(_scope().get_node("InteractiveConstructionDriver"))
	_b_mode = enable_reservation_verification
	_c_mode = enable_physical_logistics_verification
	_d_mode = enable_physical_return_verification
	_a_mode = enable_escrow_verification
	_i2b2_b_mode = enable_builder_execution_verification
	_i2b2_c_mode = enable_construction_completion_verification
	_i2c_mode = enable_recovery_verification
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
	return _live(self) and _live(world) and ((_i2c_b_context() if _i2c_b_mode else (not enable_interactive_construction and world.scene_file_path == SCOPE))) and world.get_node_or_null("OrdinaryConstructionAuthority") == self and not is_processing() and not is_physics_processing()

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
	if not _modes_match() or (_b_mode and not _reservation_context()):
		_attempted = true
		_initial_reason = &"invalid_reservation_context"
		return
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

# P5C repositioning belongs to the settled generation until physical arrival.
# No new slot, grant, material debit or worker readiness while in transit.
var _direct := {}
var _park := {}
var _park_origin := Vector3.ZERO
var _fallback_frame := -1

func _destination() -> Dictionary:
	if _scope().scene_file_path != P5C_WORLD or _b_helper().freight.records.is_empty():
		return {}
	return _scope().get_node("ConstructionPlans").supplied_destination(_direct)

func direct_arrived() -> bool:
	return _c2_phase == &"returning" and not _direct.is_empty() and _c2_worker().global_position.distance_to(_direct.target) <= 0.00001 and is_same(_direct, _destination())

func _can_retire() -> bool:
	return _c2_phase == &"home" or (direct_arrived() and _b_helper().freight.mission.is_empty())

func _retirement_proved(builder: PrototypeConstructionWorkerDrone) -> bool:
	if _c2_retirement.has("handoff"):
		return _scope().scene_file_path == P5C_WORLD and is_same(_c2_retirement.handoff, _direct) and is_same(_c2_retirement.completion, _c2_receipt) and builder.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING and builder.global_position.distance_to(_direct.target) <= 0.00001
	return builder.global_position.distance_to(HUB_POSITION + BUILDER_OFFSET) <= 0.00001 and builder.get_flight_state() in [PrototypeConstructionWorkerDrone.FlightState.DOCKED, PrototypeConstructionWorkerDrone.FlightState.IDLE]

func _builder_anchor() -> Vector3:
	if _park.is_empty():
		return HUB_POSITION + BUILDER_OFFSET
	if _i2c_retired_history.is_empty() or not is_same(_park, _i2c_retired_history.back().retirement) or _park.completion.builder_id != _c2_worker().get_instance_id():
		return Vector3.INF
	return _park_origin

func holds_destination(key: RefCounted) -> bool:
	if _park.is_empty():
		return true
	var i: Dictionary = _park.handoff
	return key == i.key and _park_origin == i.target and is_same(i, _scope().get_node("ConstructionPlans").supplied_destination(i, true))

# A plan can disappear between receipt retirement and the next launch.
# Recover the unassigned, empty worker physically before admitting another.
func recover_transfer(driver: Node, cancelling: bool) -> bool:
	if _park.is_empty() or (_job != null and not cancelling) or (_job == null and holds_destination(_park.handoff.key)):
		return false
	var worker := _c2_worker()
	var frame := Engine.get_physics_frames()
	if driver != _i2c_b_driver() or not driver._busy or not Engine.is_in_physics_frame() or frame == _fallback_frame or _i2b2_b_token != null or not _drone_inert(worker, _builder_anchor()) or not worker.global_basis.is_equal_approx(Basis.IDENTITY):
		_quarantined = true
		return true
	_fallback_frame = frame
	_park_origin = _park_origin.move_toward(HUB_POSITION + BUILDER_OFFSET, 2.0 * driver.QUANTUM)
	worker.global_position = _park_origin
	if _park_origin == HUB_POSITION + BUILDER_OFFSET:
		_park = {}
	return true

func _drone_inert(drone: PrototypeConstructionWorkerDrone, expected: Vector3, independent := false) -> bool:
	if not _live(drone) or drone.is_processing() or drone.is_physics_processing() or (not independent and not drone.global_position.is_equal_approx(expected)):
		return false
	for flag: String in DRONE_FLAGS:
		if drone.get(flag) != false:
			return false
	return (independent or (drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and drone.cargo_amount() == 0 and drone.cargo_item() == null)) and drone._assignment_job == null and drone._site_ref == null and drone._pickup_token == null and drone._return_token == null and drone._charging_owner == null and drone._charging_token == null and not drone._battery_configured and not drone._c5p_automated and not drone._c5p_builder_runtime_latched and not drone.grants_worker_readiness()

func _composition_reason(nodes: Dictionary, allowed_site: ConstructionSite = null) -> StringName:
	if _i2c_mode and (not _i2c_history_valid() or _u1a_guarded_count() != _u1a_prior_guarded_count()):
		return &"retired_building_identity_lost"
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
	if nodes.interaction.get_script() == null or nodes.interaction.get_script().resource_path != (I2C_C_INTERACTION_SCRIPT if _i2c_c_mode else (I2C_B_INTERACTION_SCRIPT if _i2c_b_mode else INTERACTION_PATH)) or nodes.hud.get_script() != BUILD_HUD or not nodes.camera is Camera3D or not nodes.destruction is WorldDestructionService or not nodes.ground is StaticBody3D:
		return &"invalid_inherited_main"
	if nodes.interaction.get("camera") != nodes.camera or nodes.interaction.get("build_hud") != nodes.hud or nodes.interaction.get("production_debug_hud") != world.get_node_or_null("ProductionDebugHUD"):
		return &"invalid_inherited_bindings"
	var definitions: Array = nodes.interaction.get("buildable_definitions")
	var catalog_size := 10 if world.scene_file_path == P5C_WORLD else 9
	if defensive_catalog():
		catalog_size = 14 if electric_catalog() else 12
		if catalog_size == 14 and (definitions.size() != 14 or definitions[12] != POLE or definitions[13] != SOLAR):
			return &"invalid_catalog"
		if definitions.size() != catalog_size or definitions[10] != WALL or definitions[11] != GATE:
			return &"invalid_catalog"
	if world.scene_file_path == P5C_WORLD and (definitions.size() != catalog_size or definitions[9] != GUN):
		return &"invalid_catalog"
	if world.scene_file_path in [P5B_WORLD, P5C_WORLD] and (definitions.size() != catalog_size or definitions[8] != SILO):
		return &"invalid_catalog"
	if definitions.size() != catalog_size or not definitions.has(PRESS) or (_u1a_mode and not definitions.has(U1A_STORAGE)):
		return &"invalid_catalog"
	if _u1b_mode:
		for definition: BuildingDefinition in U1B_RECIPES:
			if not definitions.has(definition):
				return &"invalid_catalog"
	for flag: String in LEGACY_FLAGS:
		if nodes.interaction.get(flag) != (flag == "enable_blueprint_planning"):
			return &"legacy_flags_changed"
	if world.has_meta(&"e3d5c6f_single_tick_owner"):
		return &"competing_authority"
	var counts: Dictionary = {"hub": 0, "network": 0, "allocator": 0, "drone": 0, "controller": 0}
	var helper_count: int = 0
	var dock_count: int = 0
	var c_controller_count: int = 0
	var c_stage_count: int = 0
	var a_escrow_count: int = 0
	var builder_count: int = 0
	var recovery_count: int = 0
	for candidate: Node in world.find_children("*", "", true, false):
		if not _live(candidate):
			continue
		var script: Script = candidate.get_script() as Script
		if script != null and script.resource_path == "res://scripts/ui/main_construction_recovery_c5b_i2c.gd":
			recovery_count += 1
		if script != null and script.resource_path in COMPETING_SCRIPTS:
			return &"competing_authority"
		if candidate is MainConstructionLogisticsC5BI2B:
			c_controller_count += 1
		if candidate is MainConstructionStagingC5BI2B:
			c_stage_count += 1
		if candidate is MainConstructionEscrowC5BI2B2A:
			a_escrow_count += 1
		if candidate is MainConstructionBuilderC5BI2B2B:
			builder_count += 1
		if _c_mode and (candidate is BlueprintConstructionMaterialStaging or candidate is BlueprintConstructionStagingInputPort):
			return &"competing_staging"
		if _b_mode:
			if candidate is MainConstructionReservationsC5BI2B:
				helper_count += 1
			if candidate is PrototypeDroneStorageDock:
				dock_count += 1
			if candidate is PrototypeDroneSupplierReservations or candidate is PrototypeDroneReturnReservations or candidate is BlueprintConstructionSiteStagingRegistry or candidate is BlueprintConstructionMaterialEscrow:
				return &"competing_reservation_service"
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
	if _i2c_mode:
		var recovery := _i2c_recovery_controller()
		if recovery_count != 1 or not _live(recovery):
			return &"invalid_recovery_service"
	elif recovery_count != 0:
		return &"competing_recovery_service"
	if _a_mode:
		var escrow := world.get_node_or_null("EscrowVerification") as MainConstructionEscrowC5BI2B2A
		if a_escrow_count != 1 or not _live(escrow) or not escrow.exact_context():
			return &"invalid_escrow_service"
		if _a_escrow_ref != null and _a_escrow_ref.get_ref() != escrow:
			return &"escrow_identity_changed"
		if _a_token == null and not escrow.pristine():
			return &"escrow_not_pristine"
	elif a_escrow_count != 0:
		return &"competing_escrow_service"
	if counts != {"hub": 1, "network": 1, "allocator": 1, "drone": 2, "controller": 1}:
		return &"duplicate_or_missing_authority"
	if not world.global_transform.is_equal_approx(Transform3D.IDENTITY) or not hub.global_transform.is_equal_approx(Transform3D(Basis.IDENTITY, HUB_POSITION)):
		return &"invalid_hub_transform"
	if _i2b2_b_mode:
		var execution := world.get_node_or_null("BuilderExecutionVerification") as MainConstructionBuilderC5BI2B2B
		if builder_count != 1 or not _live(execution) or not execution.exact_context() or (_i2b2_b_controller_ref != null and _i2b2_b_controller_ref.get_ref() != execution):
			return &"invalid_builder_service"
		if _i2b2_b_token == null:
			if not execution.pristine() or not builder._i2b2_b_role_latched:
				return &"builder_not_pristine"
		elif not execution.matches_original(self, _i2b2_b_token, builder, allowed_site, _job, _guard_token):
			return &"builder_binding_invalid"
	elif builder_count != 0:
		return &"competing_builder_service"
	if _i2b2_b_token == null and not _drone_inert(builder, _builder_anchor()):
		return &"drone_not_inert"
	if _i2b2_b_token != null:
		for flag: String in DRONE_FLAGS:
			if builder.get(flag) != false:
				return &"legacy_builder_flag_changed"
	if _c_mode:
		var c := world.get_node_or_null("PhysicalLogisticsVerification") as MainConstructionLogisticsC5BI2B
		var stage := world.get_node_or_null("PhysicalStagingVerification") as MainConstructionStagingC5BI2B
		if c_controller_count != 1 or c_stage_count != 1 or not _live(c) or not _live(stage) or not c.exact_context():
			return &"invalid_physical_services"
		if _c_controller_ref != null and (_c_controller_ref.get_ref() != c or _c_stage_ref.get_ref() != stage):
			return &"physical_service_identity_changed"
		if not logistics._i2b_c_scope_latched or not builder._i2b_c_scope_latched or builder._i2b_c_logistics_latched or (_i2b2_b_token == null and not builder.global_transform.is_equal_approx(Transform3D(Basis.IDENTITY, _builder_anchor()))):
			return &"invalid_physical_role_guard"
		if not _c_launched:
			var independent := _b_helper() != null and _b_helper().freight.flying(logistics)
			if logistics._i2b_c_logistics_latched or (not independent and not logistics.global_transform.is_equal_approx(Transform3D(Basis.IDENTITY, HUB_POSITION + LOGISTICS_OFFSET))) or not _drone_inert(logistics, HUB_POSITION + LOGISTICS_OFFSET, independent) or not c.pristine(self, stage):
				return &"physical_services_not_pristine"
		else:
			if not _c_custody_valid(allowed_site):
				return &"physical_custody_invalid"
			for flag: String in DRONE_FLAGS:
				if logistics.get(flag) != false:
					return &"legacy_drone_flag_changed"
			if logistics._battery_configured or logistics._c5p_automated or logistics._c5p_builder_runtime_latched or logistics._pickup_token != null or logistics._return_token != null or logistics._charging_owner != null or logistics._charging_token != null or logistics._assignment_job != null or logistics._site_ref != null:
				return &"legacy_drone_binding"
	else:
		if c_controller_count != 0 or c_stage_count != 0 or not _drone_inert(logistics, HUB_POSITION + LOGISTICS_OFFSET):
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
	if node.get_parent() != hub or health.get_parent() != hub or stock.get_parent() != hub or body.get_parent() != hub or collision.get_parent() != body or not health.is_intact() or node.link_range != 8.0 or node.coverage_radius != _expected_radius():
		return &"invalid_hub_component"
	if collision.disabled or not collision.shape is BoxShape3D or not (collision.shape as BoxShape3D).size.is_equal_approx(Vector3(2, 1, 2)) or body.collision_layer != 6 or not body.transform.is_equal_approx(Transform3D.IDENTITY) or not collision.transform.is_equal_approx(Transform3D(Basis.IDENTITY, Vector3(0, 0.5, 0))):
		return &"invalid_hub_footprint"
	if not node.is_source or node.operational != hub.service_enabled or node.source_online != (hub.service_enabled and hub.generator_enabled):
		return &"inconsistent_power_state"
	if _b_mode:
		var helper := world.get_node_or_null("ReservationVerification") as MainConstructionReservationsC5BI2B
		var dock := hub.get_node_or_null("ReservationPickupDock") as PrototypeDroneStorageDock
		if helper_count != 1 or dock_count != 1 or not _live(helper) or not _live(dock) or not helper.pristine_services(self, hub, stock, dock):
			return &"invalid_reservation_services"
		if _b_seeded:
			if _b_helper_ref == null or _b_dock_ref == null or _b_helper_ref.get_ref() != helper or _b_dock_ref.get_ref() != dock or not helper.valid_ledger():
				return &"reservation_ledger_invalid"
		else:
			if not dock.available:
				return &"pickup_dock_unavailable"
			if not _b_stock_pristine(hub, stock):
				return &"inventory_not_pristine"
	else:
		if not _b_stock_pristine(hub, stock):
			return &"inventory_not_pristine"
	nodes["power_node"] = node
	nodes["health"] = health
	nodes["stock"] = stock
	nodes["body"] = body
	nodes["collision"] = collision
	return &"valid_composition"

func _b_stock_pristine(hub: PrototypePowerStructure, stock: InventoryComponent) -> bool:
	return stock.max_capacity == 40 and stock.get_total_amount() == 0 and stock.get_mutation_revision() == 0 and not stock.enable_isolated_drone_claims and not stock.enable_isolated_drone_return_claims and stock._drone_stock_claims.is_empty() and stock._drone_return_claims.is_empty() and not hub.has_meta(&"iw_prototype_starter_stock_seeded")

# Ignore only the selection Area of a live production conveyor; its
# physical body and all unrelated obstacles remain in the query.
func _c1r_selection_exclusions(world: Node) -> Array[RID]:
	var result: Array[RID] = []
	if not enable_main_gameplay_construction or not _live(world) or world.scene_file_path != ((_successor_path(world) if _u1b_mode else U1A_WORLD) if _u1a_mode else I2C_C_WORLD):
		return result
	for child: Node in world.get_children():
		if not child is ConveyorSegment or not _live(child) or not child.is_in_group("player_built") or child.is_in_group("construction_preview"):
			continue
		var area := child.get_node_or_null("InteractionHitbox") as Area3D
		var body := child.get_node_or_null("ConveyorBody") as StaticBody3D
		if _live(area) and _live(body) and area.collision_layer == 2 and area.collision_mask == 0 and (body.collision_layer & 4) != 0:
			result.append(area.get_rid())
	return result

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
	query.collision_mask = 14 if defensive_catalog() else 6 # Main blockers and resource bodies
	query.collide_with_areas = true
	var excluded := _c1r_selection_exclusions(world)
	excluded.append((nodes.body as StaticBody3D).get_rid())
	query.exclude = excluded
	return physics.intersect_shape(query, 1).is_empty()

func configure_foundation() -> bool:
	if _attempted or not enable_foundation or not _exact_scope() or not _geometry_ready or not _modes_match() or (_b_mode and not _reservation_context()):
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
	if _i2c_mode:
		_i2c_controller_ref = weakref(_i2c_recovery_controller())
	_latched = true
	if _a_mode:
		_a_escrow_ref = weakref(_scope().get_node("EscrowVerification"))
	if _i2b2_b_mode:
		_i2b2_b_controller_ref = weakref(_scope().get_node("BuilderExecutionVerification"))
	if _c_mode:
		_c_controller_ref = weakref(_scope().get_node("PhysicalLogisticsVerification"))
		_c_stage_ref = weakref(_scope().get_node("PhysicalStagingVerification"))
	if _b_mode:
		var hub := nodes.hub as PrototypePowerStructure
		var helper := _scope().get_node("ReservationVerification") as MainConstructionReservationsC5BI2B
		var dock := hub.get_node("ReservationPickupDock") as PrototypeDroneStorageDock
		_b_helper_ref = weakref(helper)
		_b_dock_ref = weakref(dock)
		_b_busy = true
		_b_helper_action = &"seed"
		var seeded := helper.bind_and_seed(self, hub, nodes.stock as InventoryComponent, dock)
		var consumed := _b_helper_action == &""
		_b_helper_action = &""
		_b_busy = false
		if not seeded or not consumed:
			_quarantined = true
			_initial_reason = &"reservation_seed_failed"
			return false
		_b_seeded = true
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
	if not _modes_match() or (_b_mode and (not _reservation_context() or not _b_seeded)):
		return _snapshot_base(&"invalid_reservation_context")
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
	if network._nodes.size() != 1 or network._nodes[0].get_ref() != power_node or not network._edges.is_empty() or allocator._network != network:
		return _snapshot_base(&"unexpected_network_or_allocation")
	if _a_mode and _a_allocation_order >= 0:
		if not _a_allocation_matches(allowed_site):
			return _snapshot_base(&"invalid_escrow_allocation")
	elif not allocator._requests.is_empty() or not allocator.get_allocations().is_empty():
		return _snapshot_base(&"unexpected_network_or_allocation")
	if _a_mode and _a_token != null and not _a_sealed_valid(allowed_site):
		return _snapshot_base(&"invalid_sealed_custody")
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
	if not _live(site) or site.get_parent() != _scope() or site.job != job or job == null or not _u1a_site_definition_valid(site) or not site.global_transform.is_equal_approx(placement):
		return false
	return job.state == expected_state and job.priority == ConstructionJob.Priority.NORMAL and job._configured and job._requires_power and job._requires_materials and job._requires_workers and not job._power_available and not job._materials_available and not job._workers_available and not job._c5p_builder_guard_latched and job.get_progress() == 0.0 and is_equal_approx(job.get_remaining_seconds(), u1a_active_duration() if u1a_context() else PRESS.construction_seconds) and is_equal_approx(job._lifecycle.work_multiplier, 1.0) and job._lifecycle.state == ConstructionLifecycle.State.PLANNED and site._reserved_belts.is_empty() and not site.is_completed() and not site.is_in_group("player_built") and _live(site._collision) and not site._collision.disabled

func _plan_geometry(placement: Transform3D, owned_body: StaticBody3D = null, definition: BuildingDefinition = null) -> bool:
	if not placement.is_finite():
		return false
	var turns := roundi(rad_to_deg(atan2(-placement.basis.x.z, placement.basis.x.x)) / 90.0)
	if not placement.basis.is_equal_approx(Basis(Vector3.UP, deg_to_rad(float(turns) * 90.0))):
		return false
	var footprint := PRESS.footprint_tiles
	if u1a_context():
		var spec := mission_spec(definition) if definition != null else u1a_active_spec()
		if spec.is_empty():
			return false
		footprint = FactoryGrid.rotated_footprint(spec.footprint, turns)
		definition = spec.definition
	if _scope().scene_file_path in [P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and not _scope().get_node("Commander").route_clear(placement.origin, footprint, owned_body != null and barrier(definition)):
		return false
	var migrated := u1b_context() and (U1B_RECIPES.has(definition) or barrier(definition) or electric(definition) or is_silo(definition) or p4_machine(definition))
	if (not migrated or definition != BELT) and not FactoryGrid.snap_building_origin(placement.origin, footprint).is_equal_approx(placement.origin):
		return false
	if absf(placement.origin.y) > 0.025:
		return false
	var world := _scope()
	var ground := world.get_node_or_null("Ground/StaticBody3D")
	var physics := world.get_world_3d().direct_space_state
	if physics == null:
		return false
	var half_x := float(footprint.x) * 0.5 - 0.02
	var half_z := float(footprint.y) * 0.5 - 0.02
	if migrated and definition == LARGE:
		half_x = 0.89
		half_z = 0.89
	for offset: Vector3 in [Vector3(-half_x, 0, -half_z), Vector3(-half_x, 0, half_z), Vector3(half_x, 0, -half_z), Vector3(half_x, 0, half_z)]:
		var point := placement.origin + offset
		var hit := physics.intersect_ray(PhysicsRayQueryParameters3D.create(point + Vector3.UP, point - Vector3.UP, 1))
		if hit.is_empty() or hit.get("collider") != ground or absf((hit["position"] as Vector3).y - point.y) > 0.025:
			return false
	if migrated and definition == BELT:
		var route: Dictionary = _u1a_mission_contract.get("route", {}) if owned_body != null else world.get_node("WorldInteraction").call("u1b_route")
		if route.get("kind") in ["fractional_straight", "offset_corner"]:
			if not placement.is_equal_approx(route.transform):
				return false
			if route.kind == "fractional_straight":
				return ConveyorFractionalBridge.is_clear(world.get_world_3d(), route, 4, owned_body)
			return ConveyorOffsetCornerBridge.is_clear(world.get_world_3d(), route, 4, owned_body)
	var shape := BoxShape3D.new()
	shape.size = Vector3(half_x * 2.0, 0.96, half_z * 2.0)
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform = Transform3D(Basis.IDENTITY, placement.origin + Vector3.UP * 0.5)
	query.collision_mask = 14 if defensive_catalog() else 6
	query.collide_with_areas = true
	var excluded := _c1r_selection_exclusions(world)
	if owned_body != null:
		excluded.append(owned_body.get_rid())
	query.exclude = excluded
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
	result["reservation_mode"] = _b_mode
	result["physical_mode"] = _c_mode
	if _d_mode:
		result["physical_return_mode"] = _d_context()
	if _c_mode:
		var c := _c_controller()
		result["physical"] = c.snapshot() if _live(c) else {}
		result["physical_reason"] = c_last_result
	if _b_mode:
		result["reservation_reason"] = b_last_result
		result["reservation_geometry_ready"] = _b_geometry_ready
		var helper := _b_helper()
		result["reservation"] = helper.snapshot() if _live(helper) else {}
	if _quarantined:
		result.ready = false
		result.reason = &"quarantined"
	elif not result.ready:
		pass
	elif _settling or _ticket != null:
		result.reason = &"settling" if _settling else &"creating"
	elif _job != null:
		var expected: int = ConstructionJob.State.QUEUED if _authorized_unclaimed else ConstructionJob.State.PLANNED
		if not (_i2b2_b_site_valid(site) if _i2b2_b_token != null else _site_pristine(site, _job, _plan_transform, expected)) or not result.job_guarded or site.is_processing() or site.is_physics_processing():
			result.ready = false
			result.reason = &"invalid_owned_plan"
		else:
			result.reason = (&"queued_reserved" if _b_mode else &"queued_unclaimed") if _authorized_unclaimed else &"planned_busy"
			if _c_mode and _c_launched:
				result.reason = &"queued_physical"
			elif _b_mode and not _b_busy and (_b_helper().has_claim() != _authorized_unclaimed or (_authorized_unclaimed and not _b_claim_matches())):
				result.ready = false
				result.reason = &"invalid_owned_reservation"
	else:
		if _b_mode and _b_helper().has_claim():
			result.ready = false
			result.reason = &"unexpected_reservation"
		else:
			result.can_plan = true
	return result

func preview_planned_admission(definition: BuildingDefinition, placement: Transform3D, caller: Node) -> bool:
	if _i2c_mode and (_i2c_rearm_busy or Engine.get_physics_frames() == _i2c_rearm_frame):
		return false
	if not _caller_valid(caller) or not preflight_snapshot().can_plan or (mission_spec(definition).is_empty() if u1a_context() else definition != PRESS):
		return false
	if _scope().scene_file_path in [P5A1_WORLD, P5B_WORLD, P5C_WORLD] and caller.promoting_plan(definition, placement):
		return not _b_helper().read_bill(definition).is_empty() and _plan_geometry(placement, null, definition)
	if not caller.get("placement_mode_active") or (not caller.get("blueprint_mode_active") and not (u1a_context() and (definition == U1A_STORAGE or (u1b_context() and (U1B_RECIPES.has(definition) or barrier(definition) or electric(definition) or is_silo(definition) or p4_machine(definition)))))) or caller.get("demolition_mode_active") or caller.call("_get_selected_building_definition") != definition:
		return false
	if (not u1b_context() or not (U1B_RECIPES.has(definition) or barrier(definition) or electric(definition) or is_silo(definition) or p4_machine(definition))) and is_instance_valid(caller.get("building_placement_snap_belt")):
		return false
	if _b_mode and _b_helper().read_bill(definition).is_empty():
		return false
	return _plan_geometry(placement, null, definition) and bool(caller.call("_blueprint_placement_clear", definition, placement))

func begin_plan(definition: BuildingDefinition, placement: Transform3D, caller: Node) -> RefCounted:
	if not preview_planned_admission(definition, placement, caller):
		return null
	_ticket = RefCounted.new()
	_u1a_candidate_spec = mission_spec(definition) if u1a_context() else {}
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
	_guard_token = RefCounted.new()
	if u1a_context():
		_u1a_mission_contract = {"definition_spec": _u1a_candidate_spec, "job": _job, "generation": _guard_token, "site_id": _plan_id, "placement": _plan_transform}
		if u1b_context() and site.target_definition == BELT:
			_u1a_mission_contract["route"] = caller.call("u1b_route")
		_u1a_mission_contract.make_read_only()
		_u1a_candidate_spec = {}
	if _i2c_mode:
		_job.state_changed.connect(_i2c_job_state_changed.bind(_job, _guard_token))
	else:
		_job.state_changed.connect(_on_job_state_changed)
	site.tree_exited.connect(_on_site_exited.bind(_plan_id), CONNECT_ONE_SHOT)
	if not _run_guard_action(&"latch"):
		_quarantined = true
		return false
	if _b_mode:
		_b_bill = _b_helper().read_bill(site.target_definition)
		var body := site.get_node_or_null("ReservedFootprint") as StaticBody3D
		if _b_bill.is_empty() or not _live(body) or not _live(site._collision) or not site._collision.shape is BoxShape3D:
			_quarantined = true
			return false
		_b_body_ref = weakref(body)
		_b_collision_ref = weakref(site._collision)
		_b_shape = site._collision.shape as BoxShape3D
		if u1b_context() and site.target_definition == LARGE:
			_b_shape.size = Vector3(1.8, 0.6, 1.8)
		_b_geometry_ready = false
		call_deferred("_b_sync_geometry", _plan_id, _guard_token)
	c1r_admission_detail = &"not_attempted"
	var plan_label := site.target_definition.display_name if u1a_context() else "Press"
	print(("I2B1-B GUARDED PLANNED: " if _b_mode else "I2B1-A GUARDED PLANNED: ") + plan_label + " | site ", _plan_id, " | 0% | E/Ctrl+E authorize | X cancel" if _i2c_b_mode else " | 0% | E execution disabled | X cancel")
	return true

func abort_plan(ticket: RefCounted, caller: Node) -> void:
	if ticket != null and ticket == _ticket and _caller_valid(caller):
		_ticket = null
		_u1a_candidate_spec = {}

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
	if _b_mode or enable_reservation_verification or enable_physical_logistics_verification or not _caller_valid(caller) or not _verification_context() or site != _original_site() or _guard_action != &"" or _settling or _quarantined:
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
	if _i2c_b_mode:
		return false
	if _i2c_mode and (_i2c_busy or _i2c_open or _i2c_rearm_busy or _i2c_cancel_busy or _i2c_cancel_phase != &"idle"):
		return false
	if _c_mode and (_c_launched or _c_busy):
		return false
	if _b_mode:
		return _b_cancel(site, caller)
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
		if _settling or _authorized_unclaimed or not job.i2b_guard_matches(self, token):
			return false
		if _b_mode:
			if not _b_busy or not _reservation_context() or not _b_claim_matches() or not _b_live_admission(site):
				return false
			if _b_deny_queue_once:
				_b_deny_queue_once = false
				return false
		elif not _verification_context():
			return false
	elif action == &"cancel":
		if (_c_mode and _c_launched) or not _settling or not job.i2b_guard_matches(self, token):
			return false
		if _b_mode:
			if not _b_busy or not _reservation_context() or _b_helper().has_claim():
				return false
		elif _authorized_unclaimed and not _verification_context():
			return false
	else:
		return false
	_permit_open = false
	return true

func _on_job_state_changed(state: int) -> void:
	if _i2c_mode and _i2c_cancel_busy and _i2c_cancel_phase == &"finalizing" and not _i2c_cancel_state_seen and _job != null and _job._i2c_cancel_emitting and _job.state == ConstructionJob.State.CANCELLED and state == ConstructionJob.State.CANCELLED:
		_i2c_cancel_state_seen = true
		return
	if _i2c_mode and _i2c_busy and not _i2c_state_seen and _job != null and _job._i2c_state_emitting and _job.state == state and ((_i2c_action == &"pause" and state == ConstructionJob.State.PAUSED) or (_i2c_action == &"resume_grant" and state == ConstructionJob.State.CONSTRUCTING)) and not _quarantined:
		_i2c_state_seen = true
		return
	if _i2b2_c_mode and _c2_busy and _c2_phase == &"terminal" and state == ConstructionJob.State.COMPLETE and not _c2_state_seen and not _quarantined and _job != null and _job.state == ConstructionJob.State.COMPLETE and _job._i2b2_c_setting_complete and _job._lifecycle._i2b2_c_emitting and _job._lifecycle.state == ConstructionLifecycle.State.COMPLETE:
		_c2_state_seen = true
		return
	if _i2b2_b_mode and _job != null and _job.i2b2_b_guarded():
		if state == ConstructionJob.State.CONSTRUCTING and _i2b2_b_action == &"grant" and not _i2b2_b_job_permit and not _quarantined:
			return
		if state == ConstructionJob.State.PAUSED and _job._i2b2_b_revoking:
			return
		if _i2b2_b_token != null or state in [ConstructionJob.State.CONSTRUCTING, ConstructionJob.State.PAUSED, ConstructionJob.State.COMPLETE]:
			_a_fault(&"unexpected_builder_state")
			return
	if _permit_open:
		_quarantined = true
	elif _guard_action == &"queue" and not _settling and state == ConstructionJob.State.QUEUED:
		pass
	elif _guard_action == &"cancel" and _settling and state == ConstructionJob.State.CANCELLED:
		pass
	else:
		_quarantined = true

func _on_site_exited(id: int) -> void:
	if _i2c_mode:
		if id in _i2c_early_exit_ids:
			return
		for record: Dictionary in _i2c_retired_history:
			if record.site_id == id:
				return
	if _exiting:
		return
	if _i2c_mode and _i2c_cancel_phase != &"idle":
		if not _quarantined and _i2c_cancel_phase == &"site_pending" and id == _plan_id and _job != null and _job.state == ConstructionJob.State.CANCELLED and _i2c_cancel_state_seen and (_a_token == null or _i2c_cancel_escrow_seen) and (_i2b2_b_token == null or _i2c_cancel_builder_exit_seen):
			_i2c_cancel_phase = &"site_exited"
			_i2c_cancel_exit_frame = Engine.get_physics_frames()
			_i2c_cancel_exit_process = Engine.get_process_frames()
		else:
			_i2c_cancel_fault(&"unexpected_cancel_site_exit")
		return
	if _i2b2_c_mode and _c2_phase != &"idle":
		if not _quarantined and _c2_phase == &"site_pending" and id == _plan_id and _c2_escrow_exit_seen and _c2_builder_exit_seen and not _c2_receipt.is_empty():
			_c2_exit_physics = Engine.get_physics_frames()
			_c2_exit_process = Engine.get_process_frames()
			_c2_phase = &"site_exited"
		else:
			_a_fault(&"unexpected_completion_site_exit")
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
	if _b_mode:
		if not _foundation_snapshot().ready or _b_helper().has_claim():
			_quarantined = true
			return
		_b_body_ref = null
		_b_collision_ref = null
		_b_shape = null
		_b_bill = {}
		_b_geometry_ready = false
		_b_deny_queue_once = false
	if _i2c_mode:
		_i2c_early_exit_ids.append(id)
		_i2c_disconnect_job(_job, _guard_token)
	_u1a_mission_contract = {}
	_u1a_candidate_spec = {}
	_plan_ref = null
	_job = null
	_plan_id = 0
	_guard_token = null
	_authorized_unclaimed = false
	_settling = false
	print("I2B1-A: original site retired; slot available")

func _exit_tree() -> void:
	_invalidate_census()
	_exiting = true
	_i2c_cancel_permit = &""
	_i2c_cancel_busy = false
	_c2_permit = &""
	_c2_busy = false
	if _i2b2_c_mode:
		var candidate_site := _original_site()
		if is_instance_valid(candidate_site):
			candidate_site.i2b2_c_discard_candidate()
	if _i2b2_b_mode and _job != null:
		_i2b2_b_revoke_permit = true
		_job.i2b2_b_revoke_original(self, _guard_token)
		_i2b2_b_revoke_permit = false
	_a_permits.clear()
	_a_busy = false
	_a_action = &""
	_permit_open = false
	_guard_action = &""
	_b_helper_action = &""
	_b_busy = false
	_c_action = &""
	_c_permit_open = false
	_c_busy = false

# I2B1-B — separate, exact reservation fixture. A branch above is retained.
func _b_context() -> bool:
	if _c_mode or enable_physical_logistics_verification or not _b_mode or not enable_reservation_verification or not _exact_scope():
		return false
	var current := get_tree().current_scene
	if not _live(current) or current.scene_file_path != B_VERIFICATION_SCOPE or _scope().get_parent() != current:
		return false
	var script := current.get_script() as Script
	return script != null and script.resource_path == B_VERIFICATION_SCRIPT

func _b_helper() -> MainConstructionReservationsC5BI2B:
	return _b_helper_ref.get_ref() as MainConstructionReservationsC5BI2B if _b_helper_ref != null else null

func i2b_take_reservation_permit(helper: Node, action: StringName) -> bool:
	if not _reservation_context() or not _latched or not _b_busy or _quarantined or _exiting or (action not in [&"seed", &"reserve", &"release", &"withdraw", &"pickup"] and not (_d_context() and action in [&"d_reserve", &"d_release", &"d_deposit", &"d_aux_add", &"d_aux_remove"])) or _b_helper_action != action or helper != _b_helper() or not _live(helper):
		return false
	if action == &"pickup" and (not _c_context() or not _c_launched or not _c_busy or _c_action != &"collect" or not _live(_c_controller()) or not _c_controller().pickup_authorized()):
		return false
	_b_helper_action = &""
	return true

func _b_sync_geometry(id: int, generation: RefCounted) -> void:
	for i: int in range(2):
		if not _reservation_context() or _exiting:
			return
		await get_tree().physics_frame
		await get_tree().process_frame
	if _reservation_context() and not _quarantined and not _settling and id == _plan_id and generation == _guard_token and _live(_original_site()):
		_b_geometry_ready = true

func _b_bill_matches(site: ConstructionSite) -> bool:
	if not _live(site) or _b_bill.is_empty() or not _live(_b_helper()) or not _u1a_mission_valid(site):
		return false
	var current := _b_helper().read_bill(site.target_definition)
	return not current.is_empty() and current == _b_bill

func _b_claim_matches() -> bool:
	return _b_bill_matches(_original_site()) and _b_helper().matches_claim(_original_site(), _job, _guard_token, _b_bill.item, _b_bill.amount)

func _b_geometry(site: ConstructionSite) -> bool:
	if not _b_geometry_ready or not _live(site) or _b_body_ref == null or _b_collision_ref == null or not is_instance_valid(_b_shape):
		return false
	var body := _b_body_ref.get_ref() as StaticBody3D
	var collision := _b_collision_ref.get_ref() as CollisionShape3D
	if not _live(body) or not _live(collision) or body != site.get_node_or_null("ReservedFootprint") or body.get_parent() != site or collision != site._collision or collision != body.get_node_or_null("CollisionShape3D") or collision.get_parent() != body:
		return false
	if body.get_child_count() != 1 or body.get_shape_owners().size() != 1 or body.collision_layer != 6 or body.collision_mask != 0 or not body.transform.is_equal_approx(Transform3D.IDENTITY) or collision.disabled or collision.shape != _b_shape or not _b_shape.size.is_equal_approx((Vector3(1.8, 0.6, 1.8) if u1b_context() and site.target_definition == LARGE else Vector3(float(site.footprint.x), 0.6, float(site.footprint.y))) if u1a_context() else Vector3(2, 0.6, 2)) or not collision.transform.is_equal_approx(Transform3D(Basis.IDENTITY, Vector3(0, 0.3, 0))):
		return false
	var nodes := _named(_scope())
	nodes["body"] = (_refs["body"] as WeakRef).get_ref()
	return _placement_clear(nodes) and _plan_geometry(_plan_transform, body)

func _b_live_admission(site: ConstructionSite) -> bool:
	return _c1r_admission_reason(site) == &"eligible"

func _c1r_admission_reason(site: ConstructionSite) -> StringName:
	if not _reservation_context():
		return &"construction_context_unavailable"
	if not _b_bill_matches(site):
		return &"site_or_bill_invalid"
	if not _b_geometry_ready:
		return &"waiting_for_geometry_sync"
	if not _b_geometry(site):
		return &"hub_or_site_geometry_blocked"
	var hub := (_refs["hub"] as WeakRef).get_ref() as PrototypePowerStructure
	var network := (_refs["network"] as WeakRef).get_ref() as ConstructionPowerCoverageNetwork
	var dock := _b_dock_ref.get_ref() as PrototypeDroneStorageDock
	if not _live(hub) or not _live(network) or not _live(dock):
		return &"construction_service_unavailable"
	if not dock.available:
		return &"pickup_dock_unavailable"
	var node := hub.get_power_node()
	if not _live(node) or not hub.get_health().is_intact() or not hub.service_enabled or not hub.generator_enabled or not node.operational or not node.source_online or not network.is_energized(node):
		return &"construction_power_offline"
	# The prototype's catalog pivot is one tile, but its actual body spans
	# 1.8 units. Require that entire box to be inside the same Hub radius.
	if u1b_context() and site.target_definition == LARGE:
		var extent := site.global_transform
		extent.basis = extent.basis.scaled(Vector3(1.8, 1.0, 1.8))
		if network.footprint_covered_corners(extent, Vector2i.ONE) != 4:
			return &"footprint_outside_power_coverage"
	if not network.covers_site(site):
		return &"footprint_outside_power_coverage"
	return &"eligible"

func _b_integrity(site: ConstructionSite) -> bool:
	# Identity and ledger loss are terminal; recoverable admission denials
	# (coverage, dock availability, insufficient stock) are checked separately.
	if not _foundation_snapshot(site).ready:
		_quarantined = true
		b_last_result = &"reservation_integrity_fault"
		return false
	if _job != null and (not _live(site) or site != _original_site() or site.get_instance_id() != _plan_id or site.job != _job or not _job.i2b_guard_matches(self, _guard_token)):
		_quarantined = true
		b_last_result = &"original_assignment_lost"
		return false
	if not _b_busy and (_b_helper().has_claim() != _authorized_unclaimed or (_authorized_unclaimed and not _b_claim_matches())):
		_quarantined = true
		b_last_result = &"original_claim_lost"
		return false
	return true

func _b_release(site: ConstructionSite) -> bool:
	if not _b_claim_matches():
		return false
	_b_helper_action = &"release"
	var ok := _b_helper().release_original(self, site, _job, _guard_token, _b_bill.item, _b_bill.amount)
	var consumed := _b_helper_action == &""
	_b_helper_action = &""
	return ok and consumed and not _b_helper().has_claim()

func deny_next_b_queue_for_verification(caller: Node) -> bool:
	if _c_mode:
		return false
	# A denial-only fault seam in the exact fixture; cannot grant anything.
	if not _reservation_context() or not _caller_valid(caller) or _b_busy or _quarantined or _settling or _job == null or _authorized_unclaimed:
		return false
	_b_deny_queue_once = true
	return true

func reserve_and_queue_for_verification(site: ConstructionSite, caller: Node) -> bool:
	if _c_mode:
		return false
	return _reserve_and_queue(site, caller)

func _reserve_and_queue(site: ConstructionSite, caller: Node) -> bool:
	c1r_admission_detail = &"authority_busy_or_invalid_request"
	if _c_launched or _c_busy:
		return false
	if not _reservation_context() or not _caller_valid(caller) or _b_busy or _settling or _quarantined or _guard_action != &"" or site != _original_site() or _job == null or _authorized_unclaimed:
		return false
	if not _b_integrity(site):
		c1r_admission_detail = &"reservation_integrity_fault"
		return false
	var s := preflight_snapshot()
	c1r_admission_detail = _c1r_admission_reason(site) if s.ready and s.reason == &"planned_busy" else StringName(s.reason)
	if c1r_admission_detail != &"eligible":
		b_last_result = &"admission_denied"
		return false
	if not _b_helper().freight.matches(site, _guard_token) and not _b_helper().can_fund(_b_bill):
		c1r_admission_detail = &"insufficient_stock"
		b_last_result = &"insufficient_stock"
		return false
	_b_busy = true
	_b_helper_action = &"reserve"
	var reserved := _b_helper().reserve_original(self, site, _job, _guard_token, _b_bill.item, _b_bill.amount)
	var consumed := _b_helper_action == &""
	_b_helper_action = &""
	if not reserved or not consumed:
		_b_busy = false
		if _b_helper().has_claim() or not _b_helper().valid_ledger():
			_quarantined = true
		b_last_result = &"reservation_failed"
		return false
	if not _run_guard_action(&"queue"):
		# Safe rollback only while the original job is still pristine PLANNED.
		# Uncertain/transitioned custody stays quarantined, never reset.
		var clean := not _quarantined and _job.state == ConstructionJob.State.PLANNED and _b_integrity(site) and _site_pristine(site, _job, _plan_transform) and _b_release(site)
		_b_busy = false
		if not clean:
			_quarantined = true
		b_last_result = &"queue_rolled_back" if clean else &"queue_quarantined"
		return false
	_authorized_unclaimed = true
	_b_busy = false
	if not _b_integrity(site) or not _b_claim_matches() or not preflight_snapshot().ready:
		_quarantined = true
		b_last_result = &"post_queue_integrity_fault"
		return false
	b_last_result = &"queued_reserved"
	c1r_admission_detail = &"approved"
	return true

func _b_cancel(site: ConstructionSite, caller: Node) -> bool:
	if _c_launched or _c_busy:
		return false
	if not _reservation_context() or not _caller_valid(caller) or _b_busy or _guard_action != &"" or _settling or _quarantined or site != _original_site() or _job == null:
		return false
	if not _b_integrity(site):
		return false
	var s := preflight_snapshot()
	if not s.ready or s.reason not in [&"planned_busy", &"queued_reserved"]:
		return false
	_b_busy = true
	if _authorized_unclaimed and not _b_release(site):
		_b_busy = false
		_quarantined = true
		b_last_result = &"release_failed"
		return false
	_settling = true
	var ok := _run_guard_action(&"cancel")
	_b_busy = false
	if not ok or not _live(_b_helper()) or not _b_helper().valid_ledger() or _b_helper().has_claim():
		_quarantined = true
		b_last_result = &"cancel_quarantined"
		return false
	b_last_result = &"released_waiting_exit"
	return true

func withdraw_b_fixture_stock(amount: int, caller: Node) -> bool:
	if _c_mode:
		return false
	if not _reservation_context() or not _caller_valid(caller) or _b_busy or _settling or _quarantined or _guard_action != &"" or not _b_integrity(_original_site()):
		return false
	var s := preflight_snapshot()
	if not s.ready or s.reason not in [&"ready_planning", &"planned_busy", &"queued_reserved"]:
		return false
	_b_busy = true
	_b_helper_action = &"withdraw"
	var ok := _b_helper().withdraw_fixture_stock(self, amount)
	var consumed := _b_helper_action == &""
	_b_helper_action = &""
	_b_busy = false
	if not _b_helper().valid_ledger():
		_quarantined = true
		return false
	return ok and consumed

# I2B1-C: exact new fixture only; never a general player or B entry point.
func _modes_match() -> bool:
	return enable_main_gameplay_construction == _i2c_c_mode and enable_interactive_construction == _i2c_b_mode and (not _i2c_b_mode or _i2c_b_context()) and enable_recovery_verification == _i2c_mode and (not _i2c_mode or _i2b2_c_mode) and enable_construction_completion_verification == _i2b2_c_mode and (not _i2b2_c_mode or _i2b2_b_mode) and enable_builder_execution_verification == _i2b2_b_mode and (not _i2b2_b_mode or _a_mode) and enable_escrow_verification == _a_mode and (not _a_mode or (_b_mode and _c_mode and _d_mode)) and enable_physical_return_verification == _d_mode and (not _d_mode or _c_mode) and enable_reservation_verification == _b_mode and enable_physical_logistics_verification == _c_mode and (not _c_mode or _b_mode)

func _c_context() -> bool:
	if not _c_mode or not _modes_match() or not _exact_scope():
		return false
	if _i2c_b_mode:
		return _i2c_b_context()
	var current := get_tree().current_scene
	if not _live(current) or current.scene_file_path != (I2C_SCOPE if _i2c_mode else (C2_SCOPE if _i2b2_c_mode else (B2B_SCOPE if _i2b2_b_mode else (A_SCOPE if _a_mode else (D_SCOPE if _d_mode else C_VERIFICATION_SCOPE))))) or _scope().get_parent() != current:
		return false
	var script := current.get_script() as Script
	return script != null and script.resource_path == (I2C_SCRIPT if _i2c_mode else (C2_SCRIPT if _i2b2_c_mode else (B2B_SCRIPT if _i2b2_b_mode else (A_SCRIPT if _a_mode else (D_SCRIPT if _d_mode else C_VERIFICATION_SCRIPT)))))

func _reservation_context() -> bool:
	return _c_context() if _c_mode else _b_context()

func _c_controller() -> MainConstructionLogisticsC5BI2B:
	return _c_controller_ref.get_ref() as MainConstructionLogisticsC5BI2B if _c_controller_ref != null else null

func _c_stage() -> MainConstructionStagingC5BI2B:
	return _c_stage_ref.get_ref() as MainConstructionStagingC5BI2B if _c_stage_ref != null else null

func _c_worker() -> PrototypeConstructionWorkerDrone:
	return (_refs["logistics"] as WeakRef).get_ref() as PrototypeConstructionWorkerDrone if _refs.has("logistics") else null

func _c_fixture_caller(caller: Node) -> bool:
	return _c_context() and _live(caller) and _i2c_b_action_caller(caller)

func _c_custody_valid(site: ConstructionSite) -> bool:
	if not _c_context() or not _c_launched or not _live(site) or site != _original_site() or _job == null or site.job != _job or not _job.i2b_guard_matches(self, _guard_token) or not (_i2b2_b_site_valid(site) if _i2b2_b_token != null else _site_pristine(site, _job, _plan_transform, ConstructionJob.State.QUEUED)) or not _b_bill_matches(site) or not _live(_c_controller()) or not _live(_c_stage()) or _b_dock_ref == null:
		return false
	return _c_controller().valid_custody(self, _c_worker(), site, _job, _guard_token, _b_dock_ref.get_ref() as PrototypeDroneStorageDock, _c_stage(), _b_bill.item, _b_bill.amount, _b_helper())

func reserve_and_queue_c_for_verification(site: ConstructionSite, caller: Node) -> bool:
	if not _i2c_b_enter(&"queue", site, caller, &"queue", 0.0):
		return false
	if not _c_fixture_caller(caller) or _c_launched or _c_busy or not _refs.has("interaction"):
		return false
	return _reserve_and_queue(site, (_refs["interaction"] as WeakRef).get_ref() as Node)

func i2b_take_logistics_permit(controller: Node, action: StringName) -> bool:
	if not _c_context() or not _c_busy or not _c_permit_open or _c_action != action or not _live(controller) or controller != _c_controller() or _quarantined or _exiting:
		return false
	_c_permit_open = false
	return true

func i2b_c_debit(controller: Node) -> bool:
	# Invoked only synchronously from the original worker's consumed
	# collect permit. No second debit, caller-supplied source or item.
	if not _c_context() or not _c_launched or not _c_busy or _c_action != &"collect" or _c_permit_open or _quarantined or _b_busy or not _live(controller) or controller != _c_controller() or not _c_controller().pickup_authorized() or not _b_claim_matches():
		return false
	_b_busy = true
	_b_helper_action = &"pickup"
	var debited := _b_helper().consume_original_c(self, _original_site(), _job, _guard_token, _b_bill.item, _b_bill.amount)
	var consumed := _b_helper_action == &""
	_b_helper_action = &""
	_b_busy = false
	# A successful physical debit must be reported to the worker for cargo
	# custody even if a later invariant fails; the outer action quarantines.
	if debited and not consumed:
		_quarantined = true
	return debited

func physical_action_for_verification(site: ConstructionSite, caller: Node, action: StringName, delta: float = 0.0) -> bool:
	if not _i2c_b_enter(&"logistics", site, caller, action, delta):
		return false
	if _i2c_mode and (_i2c_busy or _i2c_open or _i2c_rearm_busy or _i2c_cancel_busy or _i2c_cancel_phase != &"idle"):
		return false
	if _a_mode and (_a_busy or _a_token != null or action not in [&"launch", &"step", &"collect", &"begin_delivery", &"unload", &"home"]):
		return false
	if not _c_fixture_caller(caller) or _exiting or _c_busy or _b_busy or _quarantined or _settling or site != _original_site() or not _authorized_unclaimed or _guard_action != &"":
		return false
	var s := preflight_snapshot()
	if not s.ready or not _live(_c_controller()) or not _live(_c_stage()):
		_quarantined = true
		c_last_result = &"physical_integrity_fault"
		return false
	# In the launched scope, a power/geometry failure observed by any
	# explicit request locks the mission, even if the requested action is
	# inappropriate for its phase. No autonomous monitoring or resume.
	if _c_launched and not _b_live_admission(site):
		_quarantined = true
		c_last_result = &"physical_admission_denied"
		return false
	if action == &"launch" and _b_bill.has("materials") and not _b_helper().mixed_ready() and not _b_helper().freight.matches(site, _guard_token):
		return false
	if not _c_controller().can_action(action, delta) or (action == &"launch" and _c_launched) or (action != &"launch" and not _c_launched):
		return false
	if not _c_launched and not _b_live_admission(site):
		c_last_result = &"physical_admission_denied"
		if _c_launched:
			_quarantined = true
		return false
	_c_busy = true
	_c_action = action
	_c_permit_open = true
	if action == &"launch":
		_c_launched = true
	var ok := _c_controller().run_action(self, action, delta, _c_worker(), site, _job, _guard_token, _b_dock_ref.get_ref() as PrototypeDroneStorageDock, _c_stage(), _b_bill.item, _b_bill.amount)
	var consumed := not _c_permit_open
	_c_permit_open = false
	_c_action = &""
	_c_busy = false
	if not ok or not consumed or _quarantined or not _c_custody_valid(site) or not preflight_snapshot().ready:
		_quarantined = true
		c_last_result = &"physical_action_quarantined"
		return false
	c_last_result = _c_controller().phase
	return true

# D shares the proven C outbound path, but only the separately latched fixture
# may request recovery actions. No player cancellation or job state changes.
func _d_context() -> bool:
	return _d_mode and _c_context()

func i2b_d_inventory(controller: Node, action: StringName) -> bool:
	if not _d_context() or not _c_busy or _c_permit_open or _quarantined or _b_busy or not _live(controller) or controller != _c_controller() or not controller.call("d_inventory_authorized", action):
		return false
	_b_busy = true
	_b_helper_action = action
	var ok := false
	match action:
		&"release":
			ok = _b_helper().release_original(self, _original_site(), _job, _guard_token, _b_bill.item, _b_bill.amount)
		&"d_reserve":
			ok = _b_helper().d_reserve(self, _original_site(), _job, _guard_token, _b_bill.item, _b_bill.amount)
		&"d_release":
			ok = _b_helper().d_release_return(self, _b_bill.item, _b_bill.amount)
		&"d_deposit":
			ok = _b_helper().d_deposit(self, _b_bill.item, _b_bill.amount)
		&"d_aux_add", &"d_aux_remove":
			ok = _b_helper().d_aux(self, action)
	var consumed := _b_helper_action == &""
	_b_helper_action = &""
	_b_busy = false
	if ok and not consumed:
		_quarantined = true
	return ok

# I2B2-A is opt-in and exact-fixture only. No work/availability permits.
func _a_context() -> bool:
	return _a_mode and enable_escrow_verification and _d_context()

func _a_escrow() -> MainConstructionEscrowC5BI2B2A:
	return _a_escrow_ref.get_ref() as MainConstructionEscrowC5BI2B2A if _a_escrow_ref != null else null

func _a_allocator() -> PrototypeConstructionPowerAllocator:
	return (_refs["allocator"] as WeakRef).get_ref() as PrototypeConstructionPowerAllocator if _refs.has("allocator") else null

func _a_allocation_identity(site: ConstructionSite) -> bool:
	var allocator := _a_allocator()
	if not _live(site) or site != _original_site() or not _live(allocator) or allocator != _scope().get_node_or_null("PowerAllocator") or _a_allocation_order < 0 or allocator._requests.size() != 1:
		return false
	var request: Dictionary = allocator._requests[0]
	var ref: Variant = request.get("site")
	return ref is WeakRef and ref.get_ref() == site and request.get("demand") == A_POWER_DEMAND and request.get("order") == _a_allocation_order

func _a_allocation_matches(site: ConstructionSite) -> bool:
	if not _a_allocation_identity(site):
		return false
	var hub := (_refs["hub"] as WeakRef).get_ref() as PrototypePowerStructure
	var allocator := _a_allocator()
	return _live(hub) and allocator.get_allocated_units(site) == A_POWER_DEMAND and allocator.is_fully_allocated(site) and allocator.spare_generation_for(hub.get_power_node()) == 5

func _a_sealed_valid(site: ConstructionSite) -> bool:
	var escrow := _a_escrow()
	return _a_context() and _a_token != null and _live(site) and site == _original_site() and _live(escrow) and escrow.matches_sealed(self, _a_token) and _c_custody_valid(site)

func _a_take_next(action: StringName) -> bool:
	if not _a_busy or _a_permits.is_empty() or _a_permits[0] != action:
		return false
	_a_permits.pop_front()
	return true

func i2b_a_take_escrow_permit(service: Node, token: RefCounted, action: StringName) -> bool:
	if not _a_context() or not _latched or _exiting or _quarantined or token == null or token != _a_token or not _live(service):
		return false
	if action == &"handoff":
		if service != _c_controller():
			return false
	else:
		if service != _a_escrow():
			return false
	return _a_take_next(action)

func i2b_a_take_stage_permit(stage: Node, token: RefCounted, action: StringName) -> bool:
	if not _a_context() or not _latched or _exiting or _quarantined or token == null or token != _a_token or not _live(stage) or stage != _c_stage() or action not in [&"debit", &"rollback"]:
		return false
	return _a_take_next(action)

func i2b_a_take_allocation_permit(allocator: Node, token: RefCounted, site: ConstructionSite, demand: int, action: StringName) -> bool:
	if not _a_context() or not _latched or _exiting or token == null or token != _guard_token or allocator != _a_allocator() or not _live(allocator) or site != _original_site() or not _live(site) or site.job != _job or demand != A_POWER_DEMAND:
		return false
	if action == &"track":
		if _quarantined or _a_action != &"allocate" or not _a_sealed_valid(site):
			return false
	elif action == &"release":
		if (_a_action != &"fault_release" and not (_i2c_context() and _i2c_cancel_busy and not _quarantined and _a_action == &"cancel_release" and _job != null and _job._i2c_cancel_frozen) and not (_i2b2_c_context() and _c2_busy and _c2_phase == &"releasing" and not _quarantined and _a_action == &"success_release" and _c2_building_seen and _live(_a_escrow()) and not _a_escrow().snapshot().committed.is_empty())) or not _a_allocation_identity(site):
			return false
	else:
		return false
	return _a_take_next(action)

func _a_end_action() -> void:
	_a_permits.clear()
	_a_busy = false
	_a_action = &""

func _a_fault(reason: StringName) -> void:
	if _i2b2_c_mode:
		if _c2_fault_reason == &"":
			_c2_fault_reason = reason
			_c2_fault_phase = _c2_phase
		_c2_permit = &""
		_c2_busy = false
		_c2_phase = &"quarantined"
		var candidate_site := _original_site()
		if is_instance_valid(candidate_site):
			candidate_site.i2b2_c_discard_candidate()
	if _i2b2_b_mode and not _i2b2_b_faulting:
		_i2b2_b_fault(reason)
	_a_end_action()
	_a_fault_reason = reason
	_quarantined = true
	var site := _original_site()
	# Release only the original exact request, never normalize a tampered one.
	if _a_context() and _a_allocation_identity(site):
		_a_busy = true
		_a_action = &"fault_release"
		_a_permits.append(&"release")
		if _a_allocator().i2b_a_release_original(self, _guard_token, site):
			_a_allocation_order = -1
		_a_end_action()

func _a_observe_escrow_fault(service: Node, token: RefCounted, reason: StringName) -> void:
	if not _a_context() or _exiting or not _latched or token == null or token != _a_token or not _live(service) or service != _a_escrow() or reason not in [&"unexpected_cancellation", &"unexpected_completion", &"unexpected_site_exit"] or _a_escrow().snapshot().fault != reason:
		return
	_a_fault(reason)

func escrow_action_for_verification(site: ConstructionSite, caller: Node, action: StringName) -> bool:
	if not _i2c_b_enter(&"escrow", site, caller, action, 0.0):
		return false
	if _i2c_mode and (_i2c_busy or _i2c_open or _i2c_rearm_busy or _i2c_cancel_busy or _i2c_cancel_phase != &"idle"):
		return false
	if _i2b2_c_mode and _c2_phase != &"idle":
		return false
	if _i2b2_b_action != &"" or (_i2b2_b_token != null and action != &"observe"):
		return false
	if not _a_context() or not _c_fixture_caller(caller) or not _latched or _exiting or _quarantined or _settling or _a_busy or _c_busy or _b_busy or not _live(site) or site != _original_site() or site.job != _job or not _authorized_unclaimed:
		return false
	if not preflight_snapshot().ready or not _b_live_admission(site):
		_a_fault(&"admission_or_custody_fault")
		return false
	var escrow := _a_escrow()
	if action == &"observe":
		return _a_sealed_valid(site) and _a_allocation_matches(site)
	if action in [&"seal", &"seal_rollback_trial", &"seal_rollback_denied_trial", &"seal_handoff_denied_trial"]:
		if _a_token != null or not _c_launched or not _live(escrow) or not _c_controller().i2b_a_delivered_parked_proof(self):
			return false
		_a_token = RefCounted.new()
		_a_busy = true
		_a_action = action
		var rollback_trial := action in [&"seal_rollback_trial", &"seal_rollback_denied_trial"]
		_a_permits.append(&"bind")
		_a_permits.append(&"seal_rollback_trial" if rollback_trial else &"seal")
		_a_permits.append(&"debit")
		if action == &"seal_rollback_trial":
			_a_permits.append(&"rollback")
		elif action == &"seal":
			_a_permits.append(&"handoff")
		var ok := escrow.bind_original(self, site, _job, _guard_token, _a_token) and escrow.seal_original(self, _a_token, rollback_trial)
		var consumed := _a_permits.is_empty()
		_a_end_action()
		if not ok or not consumed or not _a_sealed_valid(site) or not preflight_snapshot().ready:
			_a_fault(&"seal_transaction_quarantined")
			return false
		return true
	if action == &"allocate":
		if _a_allocation_order >= 0 or not _a_sealed_valid(site) or not _live(_a_allocator()) or not _a_allocator()._requests.is_empty():
			return false
		_a_busy = true
		_a_action = action
		_a_permits.append(&"track")
		var order := _a_allocator()._next_order
		var ok := _a_allocator().i2b_a_track_original(self, _guard_token, site, A_POWER_DEMAND)
		var consumed := _a_permits.is_empty()
		if ok:
			_a_allocation_order = order
		_a_end_action()
		if not ok or not consumed or not _a_allocation_matches(site) or not preflight_snapshot().ready:
			_a_fault(&"allocation_quarantined")
			return false
		return true
	return false

func i2b_a_snapshot() -> Dictionary:
	var escrow := _a_escrow()
	var site := _original_site()
	var ready: bool = _a_context() and not _quarantined and bool(preflight_snapshot().get("ready", false))
	return {"enabled": _a_context(), "escrow": escrow.snapshot() if _live(escrow) else {}, "materials_ready": ready and _a_sealed_valid(site), "power_ready": ready and _a_allocation_matches(site), "quarantined": _quarantined, "fault": _a_fault_reason, "progress": _job.get_progress() if _job != null else 0.0}

func _i2b2_b_context() -> bool:
	return _i2b2_b_mode and enable_builder_execution_verification and _a_context()

func _i2b2_b_controller() -> MainConstructionBuilderC5BI2B2B:
	return _i2b2_b_controller_ref.get_ref() as MainConstructionBuilderC5BI2B2B if _i2b2_b_controller_ref != null else null

func _i2b2_b_job_phase_matches(site: ConstructionSite, job: ConstructionJob) -> bool:
	if not _i2b2_b_context() or _i2b2_b_token == null or not _live(site) or site != _original_site() or job != _job or site.job != job or not job.i2b2_b_guarded():
		return false
	var c := _i2b2_b_controller()
	if not _live(c):
		return false
	if job.state == ConstructionJob.State.QUEUED:
		if _i2c_mode and job._i2c_cancel_frozen:
			return c.phase in [&"outbound", &"arrived", &"i2c_park_return", &"i2c_parked"] and job._i2b_unclaimed() and c.slot_token() == null
		return c.phase in [&"outbound", &"arrived"] and job.get_progress() == 0.0 and job._lifecycle.state == ConstructionLifecycle.State.PLANNED and not job._power_available and not job._materials_available and not job._workers_available
	if job.state == ConstructionJob.State.CONSTRUCTING:
		return c.phase in [&"working", &"completion_pending"] and c.slot_matches(job._i2b2_b_slot) and job.get_wait_reasons().is_empty() and job._lifecycle.state == ConstructionLifecycle.State.CONSTRUCTING and job.get_progress() >= 0.0 and job.get_progress() < 1.0
	if _i2c_mode and job.state == ConstructionJob.State.PAUSED and job._i2c_paused and not job._i2b2_b_invalidated:
		return _i2c_open and c.phase in [&"i2c_park_return", &"i2c_parked", &"i2c_resume_outbound", &"i2c_resume_arrived"] and c.slot_token() == null and not job._power_available and not job._workers_available and not job._materials_available and job._lifecycle.state == ConstructionLifecycle.State.CONSTRUCTING and job.get_progress() < 1.0
	return job.state == ConstructionJob.State.PAUSED and c.phase == &"quarantined" and job._i2b2_b_invalidated and not job._power_available and not job._materials_available and not job._workers_available and job.get_progress() < 1.0

func _i2b2_b_site_valid(site: ConstructionSite) -> bool:
	if not _i2b2_b_job_phase_matches(site, _job) or site.get_parent() != _scope() or site.get_instance_id() != _plan_id or not _u1a_site_definition_valid(site) or not _u1a_mission_valid(site) or not site.global_transform.is_equal_approx(_plan_transform):
		return false
	return _job.priority == ConstructionJob.Priority.NORMAL and _job._configured and _job._requires_power and _job._requires_materials and _job._requires_workers and not _job._c5p_builder_guard_latched and _job._lifecycle.required_seconds == (u1a_active_duration() if u1a_context() else PRESS.construction_seconds) and _job._lifecycle.work_multiplier == 1.0 and is_finite(_job._lifecycle.elapsed_seconds) and _job._lifecycle.elapsed_seconds >= 0.0 and _job._lifecycle.elapsed_seconds <= _job._lifecycle.i2b2_b_terminal_boundary() and site._reserved_belts.is_empty() and not site.is_completed() and not site.is_in_group("player_built") and _live(site._collision) and not site._collision.disabled and not site.is_processing() and not site.is_physics_processing()

func _i2b2_b_live_execution(site: ConstructionSite) -> bool:
	return _i2b2_b_context() and not _quarantined and not _exiting and _latched and _authorized_unclaimed and _live(site) and site == _original_site() and site.job == _job and _job.i2b2_b_guarded() and preflight_snapshot().ready and _b_live_admission(site) and _a_sealed_valid(site) and _a_allocation_matches(site)

func i2b2_b_take_controller_permit(controller: Node, token: RefCounted, action: StringName, delta: float) -> bool:
	if not _i2b2_b_context() or _quarantined or _exiting or not _i2b2_b_permit or controller != _i2b2_b_controller() or token == null or token != _i2b2_b_token or action != _i2b2_b_action or delta != _i2b2_b_delta:
		return false
	_i2b2_b_permit = false
	return true

func i2b2_b_take_job_permit(job: ConstructionJob, generation: RefCounted, slot: RefCounted, action: StringName, delta: float) -> bool:
	var c := _i2b2_b_controller()
	if not _i2b2_b_context() or _quarantined or _exiting or not _i2b2_b_job_permit or _i2b2_b_permit or job != _job or generation != _guard_token or action != _i2b2_b_action or delta != _i2b2_b_delta or not _live(c) or not c.slot_matches(slot) or not c.arrival_proof():
		return false
	if not _a_allocation_matches(_original_site()) or not _b_live_admission(_original_site()):
		return false
	_i2b2_b_job_permit = false
	return true

func _i2b2_b_fault(reason: StringName) -> void:
	if _i2b2_b_faulting:
		return
	_i2b2_b_faulting = true
	_i2b2_b_permit = false
	_i2b2_b_job_permit = false
	_i2b2_b_action = &""
	if _i2b2_b_fault_reason == &"":
		_i2b2_b_fault_reason = reason
	_quarantined = true
	var c := _i2b2_b_controller()
	if is_instance_valid(c):
		c.invalidate(self, _i2b2_b_token)
	if _job != null:
		_i2b2_b_revoke_permit = true
		_job.i2b2_b_revoke_original(self, _guard_token)
		_i2b2_b_revoke_permit = false
	_i2b2_b_faulting = false

func i2b2_b_take_revoke_permit(job: ConstructionJob, generation: RefCounted) -> bool:
	# Revocation must survive failure of live admission, but is one-way.
	if not _i2b2_b_mode or not _i2b2_b_revoke_permit or not (_i2b2_b_faulting or _exiting) or job != _job or generation != _guard_token:
		return false
	_i2b2_b_revoke_permit = false
	return true

func i2b2_b_dependency_exiting(controller: Node, token: RefCounted) -> void:
	if _exiting or _i2b2_b_faulting or controller != _i2b2_b_controller() or token == null or token != _i2b2_b_token:
		return
	_a_fault(&"builder_dependency_exiting")

func builder_action_for_verification(site: ConstructionSite, caller: Node, action: StringName, delta: float = 0.0) -> bool:
	if not _i2c_b_enter(&"builder", site, caller, action, delta):
		return false
	if _i2c_mode and (_i2c_busy or _i2c_open or _i2c_rearm_busy or _i2c_cancel_busy or _i2c_cancel_phase != &"idle"):
		return false
	if _i2c_mode and _i2c_context() and _i2c_b_action_caller(caller) and site == _original_site() and _job != null and _job.state == ConstructionJob.State.CONSTRUCTING and not _a_allocation_matches(site) and _i2c_power_integrity(site):
		# A genuine outage has a separate explicit recovery action. No work or implicit quarantine.
		return false
	if _i2b2_c_mode and _c2_phase != &"idle":
		return false
	if not _i2b2_b_mode or not _live(caller) or not _i2c_b_action_caller(caller) or _quarantined or _exiting or _i2b2_b_action != &"" or _a_busy or _b_busy or _c_busy or site != _original_site():
		return false
	if not _i2b2_b_context() or not _live(site) or site.job != _job:
		if _i2b2_b_token != null:
			_a_fault(&"builder_scope_or_site_lost")
		return false
	if action not in [&"dispatch", &"step", &"grant", &"work", &"observe"]:
		return false
	var motion := action in [&"step", &"work"]
	if (motion and (not is_finite(delta) or delta <= 0.0 or delta > 0.1)) or (not motion and delta != 0.0):
		return false
	var c := _i2b2_b_controller()
	if not _i2b2_b_live_execution(site):
		if _i2b2_b_token != null or (_a_token != null and _a_allocation_order >= 0):
			_a_fault(&"builder_live_execution_fault")
		return false
	if action == &"observe":
		return true
	if not _live(c):
		return false
	if action == &"dispatch":
		if _i2b2_b_token != null or not c.pristine():
			return false
	elif _i2b2_b_token == null or not c.can_action(action):
		return false
	var frame := Engine.get_physics_frames()
	if (motion or action == &"grant") and _i2b2_b_last_frame == frame:
		return false
	if motion or action == &"grant":
		_i2b2_b_last_frame = frame
	if action == &"dispatch":
		if not _park.is_empty() and (site.global_transform != _park.handoff.pose or site.target_definition != _park.handoff.definition or not _drone_inert(_c2_worker(), _builder_anchor())):
			return _c2_fail(&"transfer_identity_lost")
		_i2b2_b_token = RefCounted.new()
	_i2b2_b_action = action
	_i2b2_b_delta = delta
	_i2b2_b_permit = true
	_i2b2_b_job_permit = action in [&"grant", &"work"]
	var ok := c.run_action(self, _i2b2_b_token, action, delta, (_refs["builder"] as WeakRef).get_ref() as PrototypeConstructionWorkerDrone, site, _job, _guard_token, _a_escrow().snapshot().sealed, _a_allocation_order)
	if ok and action == &"dispatch":
		_park = {}
	if ok and action == &"grant":
		ok = _job.i2b2_b_grant_original(self, _guard_token, c.slot_token())
	elif ok and action == &"work":
		ok = _job.i2b2_b_work_original(self, _guard_token, c.slot_token(), delta)
		if ok and _job._lifecycle.elapsed_seconds >= _job._lifecycle.i2b2_b_terminal_boundary():
			c.phase = &"completion_pending"
	var consumed := not _i2b2_b_permit and not _i2b2_b_job_permit
	_i2b2_b_permit = false
	_i2b2_b_job_permit = false
	_i2b2_b_action = &""
	if not ok or not consumed or not _i2b2_b_live_execution(site):
		_a_fault(&"builder_action_quarantined")
		return false
	site._refresh_progress_label()
	return true

func i2b2_b_snapshot() -> Dictionary:
	var c := _i2b2_b_controller()
	return {"enabled": _i2b2_b_context(), "builder": c.snapshot() if is_instance_valid(c) else {}, "fault": _i2b2_b_fault_reason, "quarantined": _quarantined, "progress": _job.get_progress() if _job != null else 0.0}


# I2B2-C: exact, opt-in successful completion. B's work API stays capped.
func _i2b2_c_context() -> bool:
	return _i2b2_c_mode and enable_construction_completion_verification and _i2b2_b_context()

func _c2_worker() -> PrototypeConstructionWorkerDrone:
	return (_refs["builder"] as WeakRef).get_ref() as PrototypeConstructionWorkerDrone if _refs.has("builder") else null

func _c2_hub() -> PrototypePowerStructure:
	return (_refs["hub"] as WeakRef).get_ref() as PrototypePowerStructure if _refs.has("hub") else null

func _c2_stock() -> InventoryComponent:
	return (_refs["stock"] as WeakRef).get_ref() as InventoryComponent if _refs.has("stock") else null

func _c2_building() -> Node3D:
	return _c2_building_ref.get_ref() as Node3D if _c2_building_ref != null else null

func _u1a_guarded_count() -> int:
	var count := _c2_press_count() + u1a_storage_count()
	if u1b_context():
		var interaction := _scope().get_node("WorldInteraction")
		for node: Node in _scope().get_children():
			if _live(node) and (migrated_path(node.scene_file_path) or (_scope().scene_file_path == P5C_WORLD and node.scene_file_path == GUN.building_scene.resource_path) or (_scope().scene_file_path in [P5B_WORLD, P5C_WORLD] and node.scene_file_path == SILO_RECIPE[1].resource_path) or (_scope().scene_file_path in [P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and P3.machine_path(node.scene_file_path)) or (node.scene_file_path == P3.MARKER.resource_path and p3_fixture())):
				if node == interaction.get("placement_ghost") and node.is_in_group("construction_preview") and node.process_mode == Node.PROCESS_MODE_DISABLED and not node.can_process():
					continue
				count += 1
	return count

func u1a_storage_count() -> int:
	if not u1a_context():
		return 0
	var count := 0
	var interaction := _scope().get_node_or_null("WorldInteraction")
	for node: Node in _scope().get_children():
		if _live(node) and node.scene_file_path == U1A_STORAGE.building_scene.resource_path:
			if _live(interaction) and bool(interaction.call("u1a_is_storage_preview", node)):
				continue
			count += 1
	return count

func _c2_press_count() -> int:
	var count := 0
	for node: Node in _scope().get_children():
		if _live(node) and node.scene_file_path == C2_PRESS_SCENE:
			# Only the exact I2C-B adapter's registered inert visual preview
			# is not a physical building. Every other Press still counts.
			if _i2c_b_mode and _i2c_b_context():
				var interaction := _scope().get_node_or_null("WorldInteraction")
				if _live(interaction) and (not _latched or _caller_valid(interaction)) and interaction.has_method("_i2c_b_is_press_preview") and bool(interaction.call("_i2c_b_is_press_preview", node)):
					continue
			count += 1
	return count

func _c2_services_live() -> bool:
	if _i2c_mode and not _i2c_history_valid():
		return false
	if _i2c_mode and not _live(_i2c_recovery_controller()):
		return false
	if not _i2b2_c_context() or not enable_foundation or not _latched or _quarantined or _exiting or not _modes_match():
		return false
	var nodes := _named(_scope())
	for key: String in nodes:
		if not _live(nodes[key]) or not _refs.has(key) or (_refs[key] as WeakRef).get_ref() != nodes[key]:
			return false
	var hub := _c2_hub()
	var network := nodes.network as ConstructionPowerCoverageNetwork
	var allocator := _a_allocator()
	var stock := _c2_stock()
	var power_node := hub.get_power_node()
	var health := hub.get_health()
	if not _live(stock) or stock != hub.get_node_or_null("InventoryComponent") or not _live(power_node) or not _live(health) or (_refs["power_node"] as WeakRef).get_ref() != power_node or (_refs["health"] as WeakRef).get_ref() != health or not health.is_intact() or not hub.generator_enabled or not hub.service_enabled or hub.available_nameplate_generation() != 12 or not power_node.operational or not power_node.source_online:
		return false
	if not _live(network) or not _live(allocator) or network.is_processing() or network.is_physics_processing() or allocator.is_processing() or allocator.is_physics_processing() or allocator._network != network or network._nodes.size() != 1 or network._nodes[0].get_ref() != power_node or not network._edges.is_empty() or not network.is_energized(power_node):
		return false
	if not _scope().global_transform.is_equal_approx(Transform3D.IDENTITY) or not hub.global_transform.is_equal_approx(Transform3D(Basis.IDENTITY, HUB_POSITION)) or power_node.link_range != 8.0 or power_node.coverage_radius != _expected_radius():
		return false
	var controller := _i2b2_b_controller()
	if not _live(controller) or controller != _scope().get_node_or_null("BuilderExecutionVerification") or not controller.i2b2_c_context() or not _live(_a_escrow()) or _a_escrow() != _scope().get_node_or_null("EscrowVerification") or not _live(_c_controller()) or _c_controller() != _scope().get_node_or_null("PhysicalLogisticsVerification") or not _live(_c_stage()) or _c_stage() != _scope().get_node_or_null("PhysicalStagingVerification") or not _live(_b_helper()) or _b_helper() != _scope().get_node_or_null("ReservationVerification"):
		return false
	var hub_body := hub.get_node_or_null("BuildingBody") as StaticBody3D
	var hub_collision := hub.get_node_or_null("BuildingBody/CollisionShape3D") as CollisionShape3D
	if hub.scene_file_path != HUB_SCENE or not _live(hub_body) or not _live(hub_collision) or (_refs["body"] as WeakRef).get_ref() != hub_body or (_refs["collision"] as WeakRef).get_ref() != hub_collision or hub_body.collision_layer != 6 or hub_collision.disabled or not hub_collision.shape is BoxShape3D or not (hub_collision.shape as BoxShape3D).size.is_equal_approx(Vector3(2, 1, 2)) or not hub_body.transform.is_equal_approx(Transform3D.IDENTITY) or not hub_collision.transform.is_equal_approx(Transform3D(Basis.IDENTITY, Vector3(0, 0.5, 0))):
		return false
	if _scope().has_meta(&"e3d5c6f_single_tick_owner"):
		return false
	for flag: String in LEGACY_FLAGS:
		if nodes.interaction.get(flag) != (flag == "enable_blueprint_planning"):
			return false
	var service_counts := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
	for node: Node in _scope().find_children("*", "", true, false):
		if not _live(node):
			continue
		var script := node.get_script() as Script
		if script != null and script.resource_path in COMPETING_SCRIPTS:
			return false
		if node is MainConstructionBuilderC5BI2B2B:
			service_counts[0] += 1
		if node is MainConstructionEscrowC5BI2B2A:
			service_counts[1] += 1
		if node is MainConstructionLogisticsC5BI2B:
			service_counts[2] += 1
		if node is MainConstructionStagingC5BI2B:
			service_counts[3] += 1
		if node is MainConstructionReservationsC5BI2B:
			service_counts[4] += 1
		if node is PrototypeConstructionWorkerDrone or node is PowerExtensionLogisticsDroneC5PB3B:
			service_counts[5] += 1
		if node is PrototypeConstructionPowerAllocator:
			service_counts[6] += 1
		if node is MainOrdinaryConstructionAuthorityC5BI2B or node is MainConstructionFoundationC5BI1 or node is MainOrdinaryConstructionAuthorityC5BI2:
			service_counts[7] += 1
		if node is PrototypePowerStructure:
			service_counts[8] += 1
		if node is ConstructionPowerCoverageNetwork:
			service_counts[9] += 1
		if node is PrototypeDroneStorageDock:
			service_counts[10] += 1
		if node is ConstructionSite and node != _original_site():
			return false
	if service_counts != [1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1]:
		return false
	for worker: PrototypeConstructionWorkerDrone in [_c2_worker(), _c_worker()]:
		if not _live(worker) or worker.is_processing() or worker.is_physics_processing():
			return false
		for flag: String in DRONE_FLAGS:
			if worker.get(flag) != false:
				return false
	return true

func _c2_capture_material() -> bool:
	var stock := _c2_stock()
	var stage := _c_stage()
	var buffer := stage.inventory()
	var marker := stage.marker()
	var logistics := _c_worker()
	var sealed: Dictionary = _a_escrow().snapshot().sealed
	if not _live(stock) or not _live(buffer) or not _live(marker) or not _live(logistics) or sealed.is_empty() or not sealed.is_read_only() or sealed.amount != u1a_active_amount():
		return false
	_c2_material = {"sealed": sealed, "stock_id": stock.get_instance_id(), "stock_revision": _b_helper().construction_revision(), "buffer_id": buffer.get_instance_id(), "buffer_revision": buffer.get_mutation_revision(), "marker_id": marker.get_instance_id(), "marker_transform": marker.global_transform, "logistics_transform": _c_controller()._expected_transform, "logistics_state": PrototypeConstructionWorkerDrone.FlightState.DOCKED}
	_c2_material.make_read_only()
	return _c2_custody_valid(false)

func _c2_custody_valid(committed: bool) -> bool:
	if not _c2_services_live() or _c2_material.is_empty() or not _c2_material.is_read_only() or not _b_helper().valid_ledger() or _b_helper().has_claim():
		return false
	var stock := _c2_stock()
	var stage := _c_stage()
	var buffer := stage.inventory()
	var marker := stage.marker()
	var logistics := _c_worker()
	var sealed: Dictionary = _c2_material.sealed
	if not _live(stock) or stock.get_instance_id() != _c2_material.stock_id or _b_helper().construction_revision() != _c2_material.stock_revision or _b_helper().construction_stock() != _b_helper()._i2c_base_stock - u1a_active_amount() or stock.get_amount(sealed.item) + _b_helper().freight.away(sealed.item) != _b_helper()._i2c_base_stock - u1a_active_amount() or stock._drone_stock_claims.size() != _b_helper().freight.claims() or not stock._drone_return_claims.is_empty():
		return false
	if not _live(buffer) or buffer.get_instance_id() != _c2_material.buffer_id or buffer.get_mutation_revision() != _c2_material.buffer_revision or buffer.get_total_amount() != 0 or buffer.get_parent() != stage or buffer.max_capacity != u1a_active_amount() or not buffer._drone_stock_claims.is_empty() or not buffer._drone_return_claims.is_empty() or not MainConstructionStagingC5BI2B.i2b_a_protected_source(buffer) or stage._a_debit_receipt != sealed.debit or stage._a_debited != u1a_active_amount():
		return false
	if not _live(marker) or marker.get_instance_id() != _c2_material.marker_id or marker.get_parent() != stage or not marker.global_transform.is_equal_approx(_c2_material.marker_transform) or not _live(logistics) or (not _b_helper().freight.flying(logistics) and (not logistics.global_transform.is_equal_approx(_c2_material.logistics_transform) or logistics.get_flight_state() != _c2_material.logistics_state or logistics.cargo_amount() != 0 or logistics.cargo_item() != null)):
		return false
	var snap := _a_escrow().snapshot()
	if snap.fault != &"" or snap.sealed != sealed or not _c_controller().i2b_a_handoff_matches(self, _a_token, sealed):
		return false
	if committed:
		return snap.sealed_amount == 0 and snap.committed_amount == u1a_active_amount() and _a_escrow().matches_committed(self, _a_token, snap.committed)
	return snap.sealed_amount == u1a_active_amount() and snap.committed_amount == 0

func _c2_exact_site(site: ConstructionSite) -> bool:
	return _live(site) and site == _original_site() and site.get_parent() == _scope() and site.get_instance_id() == _plan_id and site.job == _job and _job != null and _job.i2b2_c_guarded() and _job.i2b_guard_matches(self, _guard_token) and _u1a_site_definition_valid(site) and _u1a_mission_valid(site) and is_instance_valid(site.target_definition.building_scene) and (u1a_context() or (PRESS.building_scene.resource_path == C2_PRESS_SCENE and site.footprint == Vector2i(2, 2))) and site.global_transform.is_equal_approx(_plan_transform) and _b_bill_matches(site) and site._reserved_belts.is_empty() and not site.is_processing() and not site.is_physics_processing() and _job._lifecycle.required_seconds == u1a_active_duration() and _job._lifecycle.work_multiplier == 1.0

func _i2b2_c_terminal_preflight(site: ConstructionSite) -> bool:
	var controller := _i2b2_b_controller()
	return _i2b2_c_context() and _c2_services_live() and _c2_exact_site(site) and _job.state == ConstructionJob.State.CONSTRUCTING and _job._lifecycle.elapsed_seconds == _job._lifecycle.i2b2_b_terminal_boundary() and _job._lifecycle.state == ConstructionLifecycle.State.CONSTRUCTING and _live(controller) and controller.phase == &"completion_pending" and controller.slot_matches(_job._i2b2_b_slot) and _u1a_guarded_count() == _u1a_prior_guarded_count() and _i2b2_b_live_execution(site)

func _c2_take(action: StringName) -> bool:
	if not _i2b2_c_context() or not _c2_busy or _quarantined or _exiting or action == &"" or _c2_permit != action:
		return false
	_c2_permit = &""
	return true

func i2b2_c_take_job_permit(job: ConstructionJob, generation: RefCounted, slot: RefCounted, action: StringName, delta: float) -> bool:
	var controller := _i2b2_b_controller()
	if job != _job or generation != _guard_token or not _live(controller) or not controller.slot_matches(slot):
		return false
	if action == &"terminal":
		if _c2_phase != &"terminal" or delta != _c2_delta or not _i2b2_c_terminal_preflight(_original_site()) or not _c2_custody_valid(false):
			return false
	elif action == &"release":
		if _c2_phase != &"releasing" or delta != 0.0 or not _c2_building_valid(_c2_building()) or not _c2_custody_valid(true) or not _c2_power_released():
			return false
	else:
		return false
	return _c2_take(action)

func i2b2_c_clock_live(job: ConstructionJob, generation: RefCounted) -> bool:
	var site := _original_site()
	var controller := _i2b2_b_controller()
	return _c2_busy and _c2_phase == &"terminal" and _c2_permit == &"" and _c2_exact_site(site) and job == _job and generation == _guard_token and job.state == ConstructionJob.State.CONSTRUCTING and job._lifecycle.state == ConstructionLifecycle.State.COMPLETE and job._lifecycle.elapsed_seconds == u1a_active_duration() and not job._i2b2_b_invalidated and _live(controller) and controller.slot_matches(job._i2b2_b_slot) and _b_live_admission(site) and _a_allocation_matches(site) and _c2_custody_valid(false)

func i2b2_c_job_event_live(job: ConstructionJob, generation: RefCounted) -> bool:
	var site := _original_site()
	var controller := _i2b2_b_controller()
	# The allocator and coverage APIs deliberately exclude a COMPLETE job.
	# The final actual grant was checked while CONSTRUCTING, above. After
	# COMPLETE retain exact request identity and original physical admission.
	return _c2_busy and _c2_phase in [&"terminal", &"activating"] and _c2_state_seen and _c2_exact_site(site) and job == _job and generation == _guard_token and job.state == ConstructionJob.State.COMPLETE and job._lifecycle.state == ConstructionLifecycle.State.COMPLETE and job._lifecycle.elapsed_seconds == u1a_active_duration() and not job._i2b2_b_invalidated and _live(controller) and controller.slot_matches(job._i2b2_b_slot) and _a_allocation_identity(site) and _b_geometry(site) and _c2_custody_valid(false)

func i2b2_c_take_site_permit(site: ConstructionSite, generation: RefCounted, action: StringName) -> bool:
	if not _c2_exact_site(site) or generation != _guard_token:
		return false
	if action == &"prepare":
		if _c2_phase != &"terminal" or not _i2b2_c_terminal_preflight(site) or not _c2_custody_valid(false):
			return false
	elif action == &"activate":
		if _c2_phase != &"activating" or not _c2_job_seen or not i2b2_c_job_event_live(_job, generation) or _u1a_guarded_count() != _u1a_prior_guarded_count():
			return false
	elif action == &"finalize":
		if _c2_phase != &"site_pending" or not _i2b2_c_post_terminal_valid(false) or site._completed_building != _c2_building():
			return false
	else:
		return false
	return _c2_take(action)

func i2b2_c_activation_live(site: ConstructionSite, generation: RefCounted) -> bool:
	# After insertion the old collision is intentionally disabled, so the
	# pre-activation placement query no longer describes a valid blueprint.
	return _c2_busy and _c2_phase == &"activating" and _c2_job_seen and _c2_exact_site(site) and generation == _guard_token and _job.is_complete() and not _job._i2b2_b_invalidated and _live(site._completed_building) and site._collision.disabled and _a_allocation_identity(site) and _i2b2_b_controller().slot_matches(_job._i2b2_b_slot) and _c2_custody_valid(false)

# Only the original site can spend the consumed activation permit.
func u1b_insert_belt(site: ConstructionSite, generation: RefCounted, belt: ConveyorSegment) -> ConveyorSegment:
	if not u1b_context() or not _c2_busy or _c2_phase != &"activating" or _c2_permit != &"" or not _c2_exact_site(site) or site.target_definition != BELT or generation != _guard_token or not _job.is_complete() or not site._collision.disabled or belt != site._i2b2_c_candidate or belt.get_parent() != null:
		return null
	var route: Dictionary = _u1a_mission_contract.route
	var world := _scope()
	# Special pieces use the same canonical straight scene and the existing
	# geometry builders. Their temporary meshes never enter the world.
	if route.kind in ["fractional_straight", "offset_corner", "missing"]:
		belt.free()
		match route.kind:
			"fractional_straight": return ConveyorFractionalBridge.try_place(world, route)
			"offset_corner": return ConveyorOffsetCornerBridge.try_place(world, route)
			"missing": return ConveyorMissingCornerPlacement.try_place(world, route)
	world.add_child(belt)
	var linked := false
	match route.kind:
		"manual": return belt
		"auto": linked = true
		"bridge": linked = ConveyorDualEndedBridge.try_connect(route.source, belt, route.destination)
		"corner": linked = ConveyorCornerConversion.try_convert_and_connect(route.source, belt, route.turn)
		"port": linked = belt.try_connect_building_port(route.port)
		"snap": linked = belt.try_connect_to(route.source) if route.before else route.source.try_connect_to(belt)
	if not linked:
		return null
	ConveyorNearbyConnection.complete_open_ends(belt)
	if world.scene_file_path == P5C_WORLD and route.kind == "auto":
		world.get_node("ConstructionPlans").links.track(belt.global_transform, belt)
	return belt

func _c2_building_valid(building: Node3D, operating: bool = false) -> bool:
	if not _live(building) or building.get_parent() != _scope() or building.scene_file_path != u1a_active_spec().get("scene_path", C2_PRESS_SCENE) or not building.is_in_group("player_built") or not building.global_transform.is_equal_approx(_plan_transform) or _u1a_guarded_count() != _u1a_prior_guarded_count() + 1:
		return false
	if u1a_active_spec().has("materials") and p3_fixture():
		return P3.marker_valid(building, u1a_active_spec().definition, false)
	if u1b_context() and (U1B_RECIPES.has(u1a_active_spec().definition) or barrier(u1a_active_spec().definition) or electric(u1a_active_spec().definition) or is_gun(u1a_active_spec().definition) or is_silo(u1a_active_spec().definition) or p4_machine(u1a_active_spec().definition)):
		return _migrated_identity(building, u1a_active_spec().definition, false)
	if u1a_context() and u1a_active_spec().get("definition") == U1A_STORAGE:
		return _u1a_storage_identity(building, false, not operating)
	var runtime := building.get_node_or_null("BuildingRuntime") as BuildingRuntime
	var body := building.get_node_or_null("BuildingBody") as StaticBody3D
	var collision := building.get_node_or_null("BuildingBody/CollisionShape3D") as CollisionShape3D
	var input := building.get_node_or_null("InputInventory") as InventoryComponent
	var output := building.get_node_or_null("OutputInventory") as InventoryComponent
	var producer := building.get_node_or_null("ProducerComponent") as ProducerComponent
	var health := building.get_node_or_null("BuildingHealthComponent") as BuildingHealthComponent
	return _live(runtime) and runtime.building_definition == PRESS and _live(body) and _live(collision) and not collision.disabled and body.collision_layer == 6 and collision.shape is BoxShape3D and (collision.shape as BoxShape3D).size.is_equal_approx(Vector3(2, 1, 2)) and body.transform.is_equal_approx(Transform3D.IDENTITY) and collision.transform.is_equal_approx(Transform3D(Basis.IDENTITY, Vector3(0, 0.5, 0))) and _live(input) and _live(output) and _live(producer) and producer.input_inventory == input and producer.output_inventory == output and _live(health) and health.is_intact() and (operating or (input.get_total_amount() == 0 and output.get_total_amount() == 0))

func _c2_expected_site_exit(site: ConstructionSite) -> bool:
	return _i2b2_c_context() and not _quarantined and not _exiting and _c2_phase == &"site_pending" and is_instance_valid(site) and site == _original_site() and site.get_instance_id() == _plan_id and site.is_queued_for_deletion() and site._i2b2_c_finalized and not _c2_receipt.is_empty() and _c2_receipt.is_read_only() and _c2_receipt.site_id == _plan_id and _i2b2_c_post_terminal_valid(false)

func i2b2_c_accept_escrow_event(service: Node, token: RefCounted, event: StringName, building: Node3D) -> bool:
	if not _i2b2_c_context() or _quarantined or _exiting or service != _a_escrow() or token == null or token != _a_token:
		return false
	var site := _original_site()
	match event:
		&"job":
			if not _c2_job_seen and _c2_phase == &"terminal" and _job != null and _job._i2b2_c_emitting_job and i2b2_c_job_event_live(_job, _guard_token):
				_c2_job_seen = true
				return true
		&"building":
			if not _c2_building_seen and _c2_phase == &"activating" and _live(site) and site._i2b2_c_emitting_building and site._completed_building == building and i2b2_c_activation_live(site, _guard_token) and _c2_building_valid(building):
				_c2_building_ref = weakref(building)
				_c2_building_seen = true
				return true
		&"site_exit":
			if not _c2_escrow_exit_seen and _c2_expected_site_exit(site):
				_c2_escrow_exit_seen = true
				return true
	return false

func i2b2_c_accept_builder_site_exit(controller: Node, token: RefCounted, site: ConstructionSite) -> bool:
	if controller != _i2b2_b_controller() or token == null or token != _i2b2_b_token or _c2_builder_exit_seen or not _c2_expected_site_exit(site):
		return false
	_c2_builder_exit_seen = true
	return true

func i2b2_c_take_escrow_commit(service: Node, token: RefCounted, site: ConstructionSite, building: Node3D) -> bool:
	if _c2_phase != &"committing" or not _c2_building_seen or service != _a_escrow() or token != _a_token or not _c2_exact_site(site) or building != _c2_building() or site._completed_building != building or not _job.is_complete() or not _c2_building_valid(building) or not _a_allocation_identity(site) or not _c2_custody_valid(false):
		return false
	return _c2_take(&"commit")

func _c2_power_released() -> bool:
	return _c2_services_live() and _a_allocation_order == -1 and _a_allocator()._requests.is_empty() and _a_allocator().get_allocations().is_empty() and _a_allocator().spare_generation_for(_c2_hub().get_power_node()) == 12

func i2b2_c_take_controller_permit(controller: Node, token: RefCounted, action: StringName, delta: float) -> bool:
	if controller != _i2b2_b_controller() or token == null or token != _i2b2_b_token or delta != _c2_delta:
		return false
	if action == &"release":
		if _c2_phase != &"releasing" or _job == null or not _job._i2b2_c_released or not _c2_power_released() or not _c2_custody_valid(true):
			return false
	elif action == &"return_begin":
		if _c2_phase != &"return_ready" or not _i2b2_c_post_terminal_valid(true):
			return false
	elif action == &"return_step":
		if _c2_phase != &"returning" or not _i2b2_c_post_terminal_valid(true):
			return false
	elif action == &"retire":
		if not _can_retire() or not _i2b2_c_post_terminal_valid(true):
			return false
	else:
		return false
	return _c2_take(action)

func _c2_site_absent() -> bool:
	var site := _original_site()
	var body: Variant = _c2_old_body_ref.get_ref() if _c2_old_body_ref != null else null
	return not is_instance_valid(site) and not is_instance_valid(body)

func _i2b2_c_post_terminal_valid(require_exit: bool) -> bool:
	if not _c2_services_live() or _c2_receipt.is_empty() or not _c2_receipt.is_read_only() or not (_i2c_c_postcommit_building_valid() if _i2c_c_mode else (_c2_building_valid(_c2_building()) and _c2_receipt.building_id == _c2_building().get_instance_id())) or not _c2_custody_valid(true) or _c2_receipt.commit != _a_escrow().snapshot().committed or not _c2_power_released():
		return false
	var job: ConstructionJob = _c2_receipt.job
	if job == null or not job.is_complete() or not job.i2b2_c_guarded() or not job.i2b_guard_matches(self, _c2_receipt.generation) or not job._i2b2_c_released or job._i2b2_b_invalidated or job._i2b2_b_slot != null or job._power_available or job._materials_available or job._workers_available or job._lifecycle.elapsed_seconds != u1a_active_duration() or job._lifecycle.state != ConstructionLifecycle.State.COMPLETE:
		return false
	if not _i2b2_b_controller().i2b2_c_matches_completed(self, _i2b2_b_token, _c2_receipt):
		return false
	if require_exit:
		return not _c2_exit_receipt.is_empty() and _c2_exit_receipt.is_read_only() and _c2_exit_receipt.site_id == _c2_receipt.site_id and _c2_escrow_exit_seen and _c2_builder_exit_seen and _c2_site_absent()
	return true

func _c2_fail(reason: StringName) -> bool:
	_a_fault(reason)
	return false

func _c2_terminal(site: ConstructionSite, delta: float) -> bool:
	if not _i2b2_c_terminal_preflight(site):
		return _c2_fail(&"terminal_preflight_fault")
	if not _c2_capture_material():
		return _c2_fail(&"terminal_custody_fault")
	var controller := _i2b2_b_controller()
	var slot := controller.slot_token()
	var order := _a_allocation_order
	var controller_snapshot := controller.snapshot()
	_c2_old_body_ref = _b_body_ref
	_c2_phase = &"terminal"
	_c2_busy = true
	_c2_delta = delta
	_c2_permit = &"prepare"
	if not site.i2b2_c_prepare_candidate(self, _guard_token) or _c2_permit != &"" or _quarantined:
		return _c2_fail(&"completion_candidate_denied")
	_c2_permit = &"terminal"
	if not _job.i2b2_c_finish_original(self, _guard_token, slot, delta) or _c2_permit != &"" or not _c2_job_seen or not _c2_state_seen or _quarantined:
		return _c2_fail(&"terminal_clock_or_job_fault")
	_c2_phase = &"activating"
	_c2_permit = &"activate"
	if not site.i2b2_c_activate_original(self, _guard_token) or _c2_permit != &"" or not _c2_building_seen or not _c2_building_valid(_c2_building()) or _quarantined:
		return _c2_fail(&"completed_building_unproved")
	_c2_phase = &"committing"
	_c2_permit = &"commit"
	if not _a_escrow().commit_original(self, _a_token, site, _c2_building()) or _c2_permit != &"" or not _c2_custody_valid(true) or _quarantined:
		return _c2_fail(&"completion_commit_unproved")
	_c2_phase = &"releasing"
	_a_busy = true
	_a_action = &"success_release"
	_a_permits.append(&"release")
	var released := _a_allocator().i2b_a_release_original(self, _guard_token, site)
	var consumed := _a_permits.is_empty()
	_a_end_action()
	if not released or not consumed or _quarantined:
		return _c2_fail(&"completion_allocation_release_unproved")
	_a_allocation_order = -1
	if not _c2_power_released():
		return _c2_fail(&"completion_power_balance_unproved")
	_c2_receipt = {"site_id": _plan_id, "job": _job, "generation": _guard_token, "mission": _i2b2_b_token, "builder_id": _c2_worker().get_instance_id(), "home": controller_snapshot.assignment.home, "assignment": controller_snapshot.assignment, "arrival": controller_snapshot.arrival, "sealed": _c2_material.sealed, "commit": _a_escrow().snapshot().committed, "allocation_order": order, "allocation_released": true, "building_id": _c2_building().get_instance_id(), "transform": _plan_transform}
	if u1a_context():
		_c2_receipt["definition_spec"] = u1a_active_spec()
	_c2_receipt.make_read_only()
	_c2_delta = 0.0
	_c2_permit = &"release"
	if not _job.i2b2_c_release_original(self, _guard_token, slot) or _c2_permit != &"" or _quarantined:
		return _c2_fail(&"completion_job_release_unproved")
	_c2_permit = &"release"
	if not controller.i2b2_c_release_success(self, _i2b2_b_token, _c2_receipt) or _c2_permit != &"" or _quarantined:
		return _c2_fail(&"completion_slot_release_unproved")
	_c2_phase = &"site_pending"
	_c2_permit = &"finalize"
	if not site.i2b2_c_finalize_site(self, _guard_token) or _c2_permit != &"" or _quarantined:
		return _c2_fail(&"completion_site_finalize_unproved")
	_c2_busy = false
	if is_instance_valid(opening_observer):
		opening_observer.completed(_c2_building(), site.target_definition)
	return true

func completion_action_for_verification(site: ConstructionSite, caller: Node, action: StringName, delta: float = 0.0) -> bool:
	if not _i2c_b_enter(&"completion", site, caller, action, delta):
		return false
	if _i2c_mode and (_i2c_busy or _i2c_open or _i2c_rearm_busy or _i2c_cancel_busy or _i2c_cancel_phase != &"idle"):
		return false
	if _i2c_mode and action == &"terminal" and _i2c_context() and _i2c_b_action_caller(caller) and site == _original_site() and _job != null and _job.state == ConstructionJob.State.CONSTRUCTING and _i2c_power_integrity(site) and not _a_allocation_matches(site):
		return false
	if not _i2b2_c_mode or not _live(caller) or not _i2c_b_action_caller(caller) or (not _i2c_b_mode and caller.scene_file_path != (I2C_SCOPE if _i2c_mode else C2_SCOPE)) or _c2_busy or _c2_permit != &"" or _quarantined or _exiting or _a_busy or _b_busy or _c_busy or _i2b2_b_action != &"" or _c2_phase == &"retired":
		return false
	if not _i2b2_c_context() or not _c_fixture_caller(caller):
		if _i2b2_b_token != null:
			return _c2_fail(&"completion_scope_lost")
		return false
	var frame := Engine.get_physics_frames()
	if action == &"terminal":
		if _c2_phase != &"idle" or not _live(site) or site != _original_site() or _job == null or _job._lifecycle.elapsed_seconds != _job._lifecycle.i2b2_b_terminal_boundary() or not is_finite(delta) or delta <= 0.0 or delta > 0.1 or absf((_job._lifecycle.required_seconds - _job._lifecycle.elapsed_seconds) - delta) > 0.000001 or _i2b2_b_last_frame == frame:
			return false
		_i2b2_b_last_frame = frame
		return _c2_terminal(site, delta)
	if site != null or action not in [&"confirm_exit", &"return_begin", &"return_step", &"retire", &"observe"]:
		return false
	if action == &"return_step":
		if not is_finite(delta) or delta <= 0.0 or delta > 0.1 or _i2b2_b_last_frame == frame:
			return false
	elif delta != 0.0:
		return false
	if action == &"confirm_exit":
		if _c2_phase != &"site_exited" or frame <= _c2_exit_physics or Engine.get_process_frames() <= _c2_exit_process:
			return false
		if not _c2_site_absent() or not _i2b2_c_post_terminal_valid(false):
			return _c2_fail(&"completion_site_exit_unproved")
		_c2_exit_receipt = {"site_id": _c2_receipt.site_id, "physics_frame": frame, "process_frame": Engine.get_process_frames(), "building_id": _c2_receipt.building_id}
		_c2_exit_receipt.make_read_only()
		_c2_phase = &"return_ready"
		return true
	if _c2_phase not in [&"return_ready", &"returning", &"home"]:
		return false
	if (action == &"return_begin" and _c2_phase != &"return_ready") or (action == &"return_step" and _c2_phase != &"returning") or (action == &"retire" and not _can_retire()):
		return false
	if not _i2b2_c_post_terminal_valid(true):
		return _c2_fail(&"post_terminal_dependency_fault")
	if action == &"observe":
		return true
	if _i2b2_b_last_frame == frame:
		return false
	_i2b2_b_last_frame = frame
	_c2_busy = true
	_c2_delta = delta
	_c2_permit = action
	var controller := _i2b2_b_controller()
	var ok := false
	if action == &"retire":
		ok = controller.i2b2_c_retire(self, _i2b2_b_token, _c2_receipt)
	else:
		if action == &"return_step":
			_direct = _destination()
		ok = controller.i2b2_c_run_return(self, _i2b2_b_token, _c2_receipt, action, delta)
	if not ok or _c2_permit != &"" or _quarantined or not _i2b2_c_post_terminal_valid(true):
		return _c2_fail(&"completion_return_or_retirement_unproved")
	_c2_busy = false
	_c2_delta = 0.0
	if action == &"retire":
		_c2_retirement = {"completion": _c2_receipt, "site_exit": _c2_exit_receipt, "home": _c2_worker().global_position, "frame": frame}
		if _c2_phase == &"returning":
			_c2_retirement.erase("home")
			_c2_retirement["handoff"] = _direct
		_c2_retirement.make_read_only()
		_c2_phase = &"retired"
		_plan_ref = null
		_plan_id = 0
		_job = null
		_guard_token = null
		_authorized_unclaimed = false
		_settling = false
	else:
		_c2_phase = controller.phase
	return true

func i2b2_c_snapshot() -> Dictionary:
	return {"enabled": _i2b2_c_context(), "phase": _c2_phase, "fault": _c2_fault_reason, "fault_phase": _c2_fault_phase, "quarantined": _quarantined, "active_job": _job != null, "completion": _c2_receipt, "site_exit": _c2_exit_receipt, "retirement": _c2_retirement, "state_seen": _c2_state_seen, "job_seen": _c2_job_seen, "building_seen": _c2_building_seen, "escrow_exit_seen": _c2_escrow_exit_seen, "builder_exit_seen": _c2_builder_exit_seen}


# I2C-A power recovery: expected power loss is distinct from permanent B
# fault invalidation. The clock remains constructing but only the live job
# and one-shot owner permit can advance it; no clock reset or direct mutation.
var _i2c_open: bool = false
var _i2c_busy: bool = false
var _i2c_action: StringName = &""
var _i2c_job_permit: bool = false
var _i2c_builder_permit: bool = false
var _i2c_state_seen: bool = false
var _i2c_delta: float = 0.0
var _i2c_outage: Dictionary = {}
var _i2c_power_history: Array[Dictionary] = []

func _i2c_context() -> bool:
	return _i2c_mode and enable_recovery_verification and _i2b2_c_context()

func _i2c_recovery_controller() -> Node:
	var world := _scope()
	if not _live(world):
		return null
	var n := world.get_node_or_null("RecoveryVerification")
	if not _live(n):
		return null
	var sc := n.get_script() as Script
	if sc == null or sc.resource_path != "res://scripts/ui/main_construction_recovery_c5b_i2c.gd" or (_latched and (_i2c_controller_ref == null or _i2c_controller_ref.get_ref() != n)) or not bool(n.call("exact_context", self, _i2c_b_driver() if _i2c_b_mode else get_tree().current_scene)):
		return null
	return n

func _i2c_power_integrity(site: ConstructionSite) -> bool:
	if not _i2c_context() or _quarantined or _exiting or not _latched or not _live(site) or site != _original_site() or _job == null or site.job != _job or not _job.i2b_guard_matches(self, _guard_token) or not _job._i2c_guard_latched or _job._i2b2_b_invalidated or not _i2b2_b_site_valid(site) or not _b_bill_matches(site) or not _b_geometry(site) or not _a_allocation_identity(site) or not _a_sealed_valid(site):
		return false
	var nodes := _named(_scope())
	if _composition_reason(nodes, site) != &"valid_composition":
		return false
	for key: String in _refs:
		if not nodes.has(key) or (_refs[key] as WeakRef).get_ref() != nodes[key]:
			return false
	var network := nodes.network as ConstructionPowerCoverageNetwork
	var allocator := _a_allocator()
	var hub := nodes.hub as PrototypePowerStructure
	var power_node := hub.get_power_node()
	return network._nodes.size() == 1 and network._nodes[0].get_ref() == power_node and network._edges.is_empty() and allocator._network == network and hub.service_enabled and hub.get_health().is_intact() and power_node.operational and power_node.source_online == hub.generator_enabled and _live(_i2c_recovery_controller())

func _i2c_outage_matches(site: ConstructionSite) -> bool:
	return _i2c_open and not _i2c_outage.is_empty() and _i2c_outage.is_read_only() and _i2c_outage.site_id == site.get_instance_id() and _i2c_outage.job == _job and _i2c_outage.generation == _guard_token and _i2c_outage.mission == _i2b2_b_token and _i2c_outage.sealed == _a_escrow().snapshot().sealed and _i2c_outage.order == _a_allocation_order and _i2c_outage.elapsed == _job._lifecycle.elapsed_seconds

func i2c_take_job_permit(job: ConstructionJob, generation: RefCounted, slot: RefCounted, action: StringName) -> bool:
	var controller := _i2b2_b_controller()
	if not _i2c_context() or _quarantined or not _i2c_busy or not _i2c_job_permit or job != _job or generation != _guard_token or action != _i2c_action or not _live(controller) or not controller.slot_matches(slot):
		return false
	_i2c_job_permit = false
	return true

func i2c_take_builder_permit(controller: Node, token: RefCounted, action: StringName, delta: float) -> bool:
	if not _i2c_context() or _quarantined or not _i2c_busy or not _i2c_builder_permit or controller != _i2b2_b_controller() or token == null or token != _i2b2_b_token or action != _i2c_action or delta != _i2c_delta:
		return false
	_i2c_builder_permit = false
	return true

func _i2c_end_power_action() -> void:
	_i2c_busy = false
	_i2c_action = &""
	_i2c_job_permit = false
	_i2c_builder_permit = false
	_i2c_delta = 0.0

func i2c_power_action_for_verification(requester: Node, caller: Node, site: ConstructionSite, action: StringName, delta: float) -> bool:
	if not _i2c_b_enter(&"recovery", site, caller, action, delta):
		return false
	if not _i2c_context() or _i2c_rearm_busy or _i2c_cancel_phase != &"idle" or not _live(caller) or not _i2c_b_action_caller(caller) or requester != _i2c_recovery_controller() or not _live(requester) or _i2c_busy or _i2c_cancel_busy or _a_busy or _b_busy or _c_busy or _c2_busy or _c2_phase != &"idle" or _i2b2_b_action != &"" or _quarantined or not _live(site) or site != _original_site():
		return false
	if not bool(requester.call("take_request", self, caller, site, action, delta)):
		return false
	if action not in [&"pause", &"park_step", &"resume_begin", &"resume_step", &"repark", &"resume_grant"]:
		return false
	if _job == null or _i2b2_b_token == null or _a_token == null or _job.state not in [ConstructionJob.State.CONSTRUCTING, ConstructionJob.State.PAUSED]:
		return false
	var motion := action in [&"park_step", &"resume_step"]
	if (motion and (not is_finite(delta) or delta <= 0.0 or delta > 0.1)) or (not motion and delta != 0.0):
		return false
	var frame := Engine.get_physics_frames()
	if _i2b2_b_last_frame == frame:
		return false
	if not _i2c_power_integrity(site):
		_a_fault(&"i2c_power_integrity_lost")
		return false
	var controller := _i2b2_b_controller()
	var powered := _a_allocation_matches(site)
	if action == &"pause":
		if _i2c_open or powered or _a_allocator().get_allocated_units(site) != 0 or _c2_hub().generator_enabled or _job.state != ConstructionJob.State.CONSTRUCTING or controller.phase not in [&"working", &"completion_pending"]:
			return false
	else:
		if not _i2c_outage_matches(site) or not _job._i2c_paused or _job.state != ConstructionJob.State.PAUSED:
			return false
		match action:
			&"park_step":
				if controller.phase != &"i2c_park_return": return false
			&"resume_begin":
				if not powered or not _b_live_admission(site) or controller.phase != &"i2c_parked": return false
			&"resume_step":
				if not powered or not _b_live_admission(site) or controller.phase != &"i2c_resume_outbound": return false
			&"repark":
				if powered or _a_allocator().get_allocated_units(site) != 0 or _c2_hub().generator_enabled or controller.phase not in [&"i2c_resume_outbound", &"i2c_resume_arrived"]: return false
			&"resume_grant":
				if not powered or not _b_live_admission(site) or controller.phase != &"i2c_resume_arrived": return false
	_i2b2_b_last_frame = frame
	_i2c_busy = true
	_i2c_action = action
	_i2c_delta = delta
	_i2c_state_seen = false
	var ok := true
	if action == &"pause":
		var old_slot := controller.slot_token()
		_i2c_outage = {"site_id": _plan_id, "job": _job, "generation": _guard_token, "mission": _i2b2_b_token, "sealed": _a_escrow().snapshot().sealed, "order": _a_allocation_order, "elapsed": _job._lifecycle.elapsed_seconds, "old_slot": old_slot, "arrival": controller.snapshot().arrival}
		_i2c_outage.make_read_only()
		_i2c_open = true
		_i2c_job_permit = true
		ok = _job.i2c_pause_original(self, _guard_token, old_slot) and not _i2c_job_permit and _i2c_state_seen and not _quarantined
	if ok:
		_i2c_builder_permit = true
		ok = controller.i2c_power_action(self, _i2b2_b_token, action, delta) and not _i2c_builder_permit and not _quarantined
	if ok and action == &"resume_grant":
		var slot := controller.slot_token()
		_i2c_job_permit = true
		ok = slot != _i2c_outage.old_slot and _job.i2c_resume_original(self, _guard_token, slot) and not _i2c_job_permit and _i2c_state_seen and not _quarantined
	_i2c_end_power_action()
	if not ok or not _i2c_power_integrity(site) or not _i2c_outage_matches(site):
		_a_fault(&"i2c_power_action_unproved")
		return false
	if action == &"resume_grant":
		var history := {"outage": _i2c_outage, "resumed_slot": controller.slot_token(), "arrival": controller.snapshot().arrival, "frame": frame}
		history.make_read_only()
		_i2c_power_history.append(history)
		_i2c_open = false
		_i2c_outage = {}
	site._refresh_progress_label()
	return true

func i2c_power_snapshot() -> Dictionary:
	return {"open": _i2c_open, "outage": _i2c_outage, "history": _i2c_power_history.duplicate(), "quarantined": _quarantined}


# I2C-A cancellation: original intent freezes other actions; footprint
# stays reserved until custody and both physical returns are settled.
# Same-world successor rearm is still a separate unfinished slice.
var _i2c_cancel_phase: StringName = &"idle"
var _i2c_cancel_busy: bool = false
var _i2c_cancel_permit: StringName = &""
var _i2c_cancel_token: RefCounted
var _i2c_cancel_intent: Dictionary = {}
var _i2c_cancel_state_seen: bool = false
var _i2c_cancel_escrow_seen: bool = false
var _i2c_cancel_escrow_exit_seen: bool = false
var _i2c_cancel_builder_exit_seen: bool = false
var _i2c_cancel_exit_frame: int = -1
var _i2c_cancel_exit_process: int = -1
var _i2c_cancel_expected: Transform3D
var _i2c_cancel_target: Vector3
var _i2c_cancel_delta: float = 0.0
var _i2c_cancel_last_frame: int = -1
var _i2c_cancel_fault_reason: StringName = &""
var _i2c_cancel_receipt: Dictionary = {}

func _i2c_cancel_fault(reason: StringName) -> bool:
	if _i2c_cancel_fault_reason == &"":
		_i2c_cancel_fault_reason = reason
	_i2c_cancel_permit = &""
	_i2c_cancel_busy = false
	_i2c_cancel_phase = &"quarantined"
	_quarantined = true
	if _i2b2_b_token != null and not _i2b2_b_faulting:
		_a_fault(reason)
	return false

func i2c_cancel_snapshot() -> Dictionary:
	return {"phase": _i2c_cancel_phase, "intent": _i2c_cancel_intent, "receipt": _i2c_cancel_receipt, "fault": _i2c_cancel_fault_reason}

func i2c_take_cancel_permit(service: Variant, token: RefCounted, action: StringName) -> bool:
	if not _i2c_context() or _quarantined or _exiting or not _i2c_cancel_busy or token == null or token != _i2c_cancel_token or action == &"" or action != _i2c_cancel_permit:
		return false
	match action:
		&"settle":
			if service != _a_escrow(): return false
		&"stage_credit", &"stage_pickup":
			if service != _c_stage(): return false
		&"fly", &"collect", &"deposit":
			if service != _c_worker(): return false
		&"cancel", &"freeze":
			if service != _job: return false
		_: return false
	_i2c_cancel_permit = &""
	return true

func i2c_take_cancel_worker_permit(worker: Node, token: RefCounted, action: StringName, target: Vector3, delta: float, item: ItemDefinition, amount: int) -> bool:
	if _i2c_cancel_intent.is_empty() or target != _i2c_cancel_target or delta != _i2c_cancel_delta or item != _i2c_cancel_intent.item or amount != u1a_active_amount():
		return false
	return i2c_take_cancel_permit(worker, token, action)

func i2c_cancel_escrow_event(service: Node, token: RefCounted, event: StringName) -> bool:
	if not _i2c_context() or _quarantined or service != _a_escrow() or token != _a_token or _job == null or _job.state != ConstructionJob.State.CANCELLED or _i2c_cancel_intent.is_empty() or _i2c_cancel_intent.sealed.is_empty():
		return false
	if event == &"cancelled" and _i2c_cancel_busy and _i2c_cancel_phase == &"finalizing" and _job._i2c_cancel_emitting and _i2c_cancel_state_seen and not _i2c_cancel_escrow_seen:
		_i2c_cancel_escrow_seen = true
		return true
	if event == &"site_exit" and _i2c_cancel_phase in [&"site_pending", &"site_exited"] and _i2c_cancel_escrow_seen and not _i2c_cancel_escrow_exit_seen:
		_i2c_cancel_escrow_exit_seen = true
		return true
	return false

func _i2c_cancel_inventory(site: ConstructionSite, action: StringName) -> bool:
	if not _i2c_cancel_busy or _b_busy or not _live(_b_helper()):
		return false
	_b_busy = true
	_b_helper_action = action
	var ok := false
	if action == &"d_reserve":
		ok = _b_helper().d_reserve(self, site, _job, _guard_token, _b_bill.item, _b_bill.amount)
	elif action == &"d_deposit":
		ok = _b_helper().d_deposit(self, _b_bill.item, _b_bill.amount)
	elif action == &"release":
		ok = _b_helper().release_original(self, site, _job, _guard_token, _b_bill.item, _b_bill.amount)
	elif action in [&"d_aux_add", &"d_aux_remove"]:
		ok = _b_helper().d_aux(self, action)
	var consumed := _b_helper_action == &""
	_b_helper_action = &""
	_b_busy = false
	return ok and consumed

func i2c_cancel_collect(worker: Node, token: RefCounted) -> bool:
	if not _i2c_cancel_busy or _quarantined or token != _i2c_cancel_token or worker != _c_worker() or _i2c_cancel_phase != &"at_stage" or _i2c_cancel_permit != &"" or worker.global_position.distance_to(_i2c_cancel_intent.stage_target) > 0.00001:
		return false
	_i2c_cancel_permit = &"stage_pickup"
	return _c_stage().i2c_cancel_pickup(self, token, _original_site(), _job, _guard_token) and _i2c_cancel_permit == &""

func i2c_cancel_deposit(worker: Node, token: RefCounted) -> bool:
	return _i2c_cancel_busy and not _quarantined and token == _i2c_cancel_token and worker == _c_worker() and _i2c_cancel_phase == &"at_dock" and _i2c_cancel_permit == &"" and worker.global_position.distance_to(_i2c_cancel_intent.dock_target) <= 0.00001 and _i2c_cancel_inventory(_original_site(), &"d_deposit")

func _i2c_cancel_live(site: ConstructionSite) -> bool:
	if not _i2c_history_valid() or _u1a_guarded_count() != _u1a_prior_guarded_count():
		return false
	if not _i2c_context() or _quarantined or _exiting or not _live(_i2c_recovery_controller()) or not _live(site) or site != _original_site() or site.job != _job or not _job.i2b_guard_matches(self, _guard_token) or _job.state not in [ConstructionJob.State.QUEUED, ConstructionJob.State.PAUSED] or not _job._i2c_cancel_frozen or not _c2_exact_site(site) or not _b_geometry(site) or _a_allocation_order != -1:
		return false
	if _i2c_cancel_intent.is_empty() or not _i2c_cancel_intent.is_read_only():
		return false
	var x := _i2c_cancel_intent
	if _job._lifecycle.elapsed_seconds != x.elapsed or _job.priority != ConstructionJob.Priority.NORMAL or (_job.state == ConstructionJob.State.PAUSED and _job._lifecycle.state != ConstructionLifecycle.State.CONSTRUCTING) or (_job.state == ConstructionJob.State.QUEUED and not _job._i2b_unclaimed()) or _job._i2b2_b_invalidated or _job._i2b2_b_slot != null or _job._power_available or _job._materials_available or _job._workers_available or x.builder_mission != _i2b2_b_token or not _i2c_cancel_builder_valid(site):
		return false
	var stage := _c_stage()
	var worker := _c_worker()
	var helper := _b_helper()
	var stock := _c2_stock()
	var dock := _b_dock_ref.get_ref() as PrototypeDroneStorageDock
	var allocator := _a_allocator()
	if not _live(stage) or not _live(worker) or not _live(helper) or not _live(stock) or not _live(dock) or not _live(allocator) or not _live(_a_escrow()) or not _live(_c_controller()) or not _live(stage.marker()) or not _live(stage.inventory()):
		return false
	if x.job != _job or x.generation != _guard_token or x.site_id != _plan_id or x.worker_id != worker.get_instance_id() or x.stage_id != stage.get_instance_id() or x.buffer_id != stage.inventory().get_instance_id() or x.marker_id != stage.marker().get_instance_id() or x.stock_id != stock.get_instance_id() or x.dock_id != dock.get_instance_id() or x.flight != _c_controller()._flight_token or x.pickup != helper._picked_receipt or x.sealed != _a_escrow().snapshot().sealed or _a_escrow().snapshot().committed_amount != 0 or _a_escrow().snapshot().fault != &"":
		return false
	if not helper.valid_ledger() or helper.has_claim() or dock.global_position != x.dock_target or stage.marker().global_position != x.stage_target or not worker.global_transform.is_equal_approx(_i2c_cancel_expected) or not allocator._requests.is_empty():
		return false
	var cargo := worker.cargo_amount()
	var staged := stage.physical_amount()
	var sealed := int(_a_escrow().snapshot().sealed_amount)
	var waiting := _i2c_cancel_phase == &"capacity_wait"
	var expected_cargo := u1a_active_amount() if _i2c_cancel_phase in [&"loaded", &"to_dock", &"at_dock"] or (waiting and x.kind == &"loaded") else 0
	var expected_staged := u1a_active_amount() if _i2c_cancel_phase in [&"to_stage", &"at_stage"] or (waiting and x.kind == &"staged") else 0
	var expected_sealed := u1a_active_amount() if waiting and x.kind == &"sealed" else 0
	var returned := _i2c_cancel_phase in [&"returned", &"to_home", &"home"]
	var buffer := stage.inventory()
	if buffer.get_amount(x.item) != staged or buffer.get_mutation_revision() != stage._revision or buffer.max_capacity != u1a_active_amount() or not MainConstructionStagingC5BI2B.i2b_a_protected_source(buffer) or not buffer._drone_stock_claims.is_empty() or not buffer._drone_return_claims.is_empty() or stage._received != staged + expected_sealed or stage._a_debited != expected_sealed or not stage.marker().global_transform.is_equal_approx(Transform3D(Basis.IDENTITY, x.stage_target)):
		return false
	if (_i2c_cancel_phase == &"home" and (worker.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.DOCKED or worker.global_position.distance_to(x.home) > 0.00001)) or (_i2c_cancel_phase == &"at_stage" and worker.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.AT_DELIVERY) or (_i2c_cancel_phase == &"at_dock" and worker.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.AT_RECOVERY):
		return false
	var expected_stock := helper._i2c_base_stock - (0 if returned else u1a_active_amount()) + helper._d_aux_balance
	var claim_expected := not returned and not waiting
	return cargo == expected_cargo and worker.cargo_item() == (x.item if cargo > 0 else null) and staged == expected_staged and sealed == expected_sealed and stock.get_amount(x.item) + helper.freight.away(x.item) == expected_stock and helper.construction_stock() + cargo + staged + sealed == helper._i2c_base_stock + helper._d_aux_balance and (helper._d_return_token != null) == claim_expected and not worker.grants_worker_readiness()


func i2c_cancel_action_for_verification(requester: Node, caller: Node, site: ConstructionSite, action: StringName, delta: float) -> bool:
	if not _i2c_b_enter(&"recovery", site, caller, action, delta):
		return false
	if not _i2c_context() or not _live(caller) or not _i2c_b_action_caller(caller) or requester != _i2c_recovery_controller() or _quarantined or _i2c_busy or _i2c_rearm_busy or _i2c_cancel_busy or _a_busy or _b_busy or _c_busy or _c2_busy or _i2b2_b_action != &"" or _guard_action != &"" or _c2_phase != &"idle" or not bool(requester.call("take_request", self, caller, site, action, delta)):
		return false
	var motion := action in [&"cancel_to_stage", &"cancel_to_dock", &"cancel_to_home", &"cancel_builder_step"]
	if (motion and (not is_finite(delta) or delta <= 0.0 or delta > 0.1)) or (not motion and delta != 0.0):
		return false
	var frame := Engine.get_physics_frames()
	if frame == _i2c_cancel_last_frame or frame == _i2b2_b_last_frame or (_live(_c_controller()) and frame == _c_controller()._last_step_frame):
		return false
	if action == &"cancel_confirm":
		if site != null or _i2c_cancel_phase != &"site_exited" or frame <= _i2c_cancel_exit_frame or Engine.get_process_frames() <= _i2c_cancel_exit_process:
			return false
		if is_instance_valid(_original_site()) or (_b_body_ref != null and is_instance_valid(_b_body_ref.get_ref())) or _job == null or _job.state != ConstructionJob.State.CANCELLED or (_a_token != null and not _i2c_cancel_escrow_exit_seen) or (_i2b2_b_token != null and not _i2c_cancel_builder_exit_seen) or not _live(_c2_stock()) or not _live(_c_worker()) or not _live(_c_stage()) or not _live(_b_helper()) or not _b_helper().valid_ledger() or _b_helper().construction_stock() != _b_helper()._i2c_base_stock + _b_helper()._d_aux_balance or not _i2c_cancel_builder_home() or _c_worker().cargo_amount() != 0 or _c_stage().physical_amount() != 0 or _b_helper()._d_return_token != null or not _c_worker().global_transform.is_equal_approx(_i2c_cancel_expected) or _c_worker().global_position.distance_to(_i2c_cancel_intent.home) > 0.00001 or _c_worker().get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.DOCKED or not _live(_a_allocator()) or not _a_allocator()._requests.is_empty() or not _live(_a_escrow()) or _a_escrow().snapshot().sealed_amount != 0 or _a_escrow().snapshot().committed_amount != 0:
			return _i2c_cancel_fault(&"cancel_exit_unproved")
		_i2c_cancel_receipt = {"intent": _i2c_cancel_intent, "return": _b_helper()._d_return_receipt, "home": _c_worker().global_position, "builder_home": _c2_worker().global_position, "external_balance": _b_helper()._d_aux_balance, "exit_frame": frame}
		_i2c_cancel_receipt.make_read_only()
		_i2c_cancel_phase = &"retired"
		# No rearm yet. Retain original identity for audit.
		return true
	if not _live(site) or site != _original_site():
		return false
	if action == &"cancel_capacity_fill":
		# Explicit fixture-only, audited external stock transfer. Not a gameplay API.
		if _i2c_cancel_phase != &"idle" or _a_token != null or _i2b2_b_token != null or not _c_launched or not _c_custody_valid(site) or _c_controller().phase not in [&"cargo_held", &"delivery_outbound", &"at_delivery", &"staged_hold", &"parked"] or _b_helper()._d_aux_added:
			return false
		_i2c_cancel_busy = true
		var filled := _i2c_cancel_inventory(site, &"d_aux_add")
		_i2c_cancel_busy = false
		_i2c_cancel_last_frame = frame
		if not filled or not _c_custody_valid(site):
			return _i2c_cancel_fault(&"external_fill_unproved")
		return true
	if action == &"cancel_begin":
		if _i2c_cancel_phase != &"idle" or _job == null or _job.state not in [ConstructionJob.State.QUEUED, ConstructionJob.State.CONSTRUCTING, ConstructionJob.State.PAUSED] or not _c_launched or _job._i2b2_b_invalidated:
			return false
		if _i2b2_b_token != null:
			if not _i2c_power_integrity(site) or (_job.state == ConstructionJob.State.PAUSED and not _i2c_outage_matches(site)):
				return _i2c_cancel_fault(&"cancel_builder_admission_lost")
		elif not preflight_snapshot().ready:
			return false
		if not _c_custody_valid(site) or (_a_token != null and not _a_sealed_valid(site)):
			return _i2c_cancel_fault(&"cancel_original_custody_lost")
		var stage := _c_stage()
		var worker := _c_worker()
		var logistics := _c_controller()
		var helper := _b_helper()
		var dock := _b_dock_ref.get_ref() as PrototypeDroneStorageDock
		var kind: StringName
		if logistics.phase in [&"pickup_outbound", &"at_pickup"]:
			kind = &"unpicked"
		elif logistics.phase in [&"cargo_held", &"delivery_outbound", &"at_delivery"]:
			kind = &"loaded"
		elif logistics.phase in [&"staged_hold", &"return_home", &"parked"] and (_a_token != null or stage.physical_amount() == u1a_active_amount()):
			kind = &"sealed" if _a_token != null else &"staged"
		else:
			return false
		if kind == &"unpicked" and not helper.matches_claim(site, _job, _guard_token, _b_bill.item, _b_bill.amount):
			return false
		_i2c_cancel_token = RefCounted.new()
		_i2c_cancel_intent = {"job": _job, "generation": _guard_token, "site_id": _plan_id, "worker_id": worker.get_instance_id(), "stage_id": stage.get_instance_id(), "buffer_id": stage.inventory().get_instance_id(), "marker_id": stage.marker().get_instance_id(), "stock_id": _c2_stock().get_instance_id(), "dock_id": dock.get_instance_id(), "flight": logistics._flight_token, "pickup": helper._picked_receipt, "stock_claim": helper._claim_token, "sealed": _a_escrow().snapshot().sealed, "item": _b_bill.item, "stage_target": stage.marker().global_position, "dock_target": dock.global_position, "home": logistics._d_home, "kind": kind, "elapsed": _job._lifecycle.elapsed_seconds, "allocation_order": _a_allocation_order, "builder_mission": _i2b2_b_token}
		_i2c_cancel_intent.make_read_only()
		_i2c_cancel_expected = worker.global_transform
		_i2c_cancel_busy = true
		_i2c_cancel_last_frame = frame
		var ok := _i2c_freeze_cancel(site)
		if ok and kind == &"unpicked":
			ok = _i2c_cancel_inventory(site, &"release")
			_i2c_cancel_phase = &"returned"
		elif ok and (not dock.available or helper.stock().get_available_space() < _b_bill.amount):
			_i2c_cancel_phase = &"capacity_wait"
		elif ok:
			ok = _i2c_cancel_claim_and_settle(site)
		_i2c_cancel_busy = false
		if not ok or not _i2c_cancel_live(site):
			return _i2c_cancel_fault(&"cancel_begin_unproved")
		return true
	if action in [&"cancel_capacity_drain", &"cancel_retry"]:
		if _i2c_cancel_phase != &"capacity_wait":
			return false
		if not _i2c_cancel_live(site):
			return _i2c_cancel_fault(&"cancel_wait_integrity_lost")
		if action == &"cancel_retry" and (not (_b_dock_ref.get_ref() as PrototypeDroneStorageDock).available or _b_helper().stock().get_available_space() < _b_bill.amount):
			return false
		if action == &"cancel_capacity_drain" and (not _b_helper()._d_aux_added or _b_helper()._d_aux_removed):
			return false
		_i2c_cancel_busy = true
		_i2c_cancel_last_frame = frame
		var ok := _i2c_cancel_inventory(site, &"d_aux_remove") if action == &"cancel_capacity_drain" else _i2c_cancel_claim_and_settle(site)
		_i2c_cancel_busy = false
		if not ok or not _i2c_cancel_live(site):
			return _i2c_cancel_fault(&"cancel_capacity_action_unproved")
		return true
	if action == &"cancel_builder_step":
		if _i2c_cancel_phase == &"idle" or _i2c_cancel_phase in [&"retired", &"site_pending", &"site_exited"] or _i2b2_b_token == null:
			return false
		if not _i2c_cancel_live(site):
			return _i2c_cancel_fault(&"cancel_builder_integrity_lost")
		if _i2b2_b_controller().phase != &"i2c_park_return":
			return false
		_i2c_cancel_busy = true
		_i2c_cancel_last_frame = frame
		var ok := _i2c_cancel_builder_action(&"park_step", delta)
		_i2c_cancel_busy = false
		if not ok or not _i2c_cancel_live(site):
			return _i2c_cancel_fault(&"cancel_builder_return_unproved")
		return true
	if _i2c_cancel_phase == &"idle" or _i2c_cancel_phase in [&"retired", &"site_pending", &"site_exited"]:
		return false
	if not _i2c_cancel_live(site):
		return _i2c_cancel_fault(&"cancel_custody_changed")
	if action in [&"cancel_to_stage", &"cancel_pickup", &"cancel_to_dock", &"cancel_deposit"] and not (_b_dock_ref.get_ref() as PrototypeDroneStorageDock).available:
		return false
	var next: StringName = _i2c_cancel_phase
	var target: Vector3 = _i2c_cancel_expected.origin
	var permit: StringName
	match action:
		&"cancel_to_stage":
			if next != &"to_stage": return false
			target = _i2c_cancel_intent.stage_target
			permit = &"fly"
		&"cancel_pickup":
			if next != &"at_stage": return false
			permit = &"collect"
			next = &"loaded"
		&"cancel_to_dock":
			if next not in [&"loaded", &"to_dock"]: return false
			target = _i2c_cancel_intent.dock_target
			next = &"to_dock"
			permit = &"fly"
		&"cancel_deposit":
			if next != &"at_dock": return false
			next = &"returned"
			permit = &"deposit"
		&"cancel_to_home":
			if next not in [&"returned", &"to_home"]: return false
			target = _i2c_cancel_intent.home
			next = &"to_home"
			permit = &"fly"
		&"cancel_finish":
			if next != &"home" or not _i2c_cancel_builder_home(): return false
			next = &"finalizing"
			permit = &"cancel"
		_: return false
	_i2c_cancel_busy = true
	_i2c_cancel_permit = permit
	_i2c_cancel_target = target
	_i2c_cancel_delta = delta
	_i2c_cancel_last_frame = frame
	var ok := false
	if permit == &"cancel":
		_i2c_cancel_phase = next
		ok = _job.i2c_cancel_settled(self, _guard_token, _i2c_cancel_token) and _i2c_cancel_state_seen and (_a_token == null or _i2c_cancel_escrow_seen)
		next = &"site_pending"
	else:
		ok = _c_worker().i2c_recovery_action(self, _i2c_cancel_token, permit, target, delta, _i2c_cancel_intent.item, u1a_active_amount())
		if motion:
			_i2c_cancel_expected.origin = _i2c_cancel_expected.origin.move_toward(target, 2.0 * delta)
			if _i2c_cancel_expected.origin.distance_to(target) <= 0.00001:
				next = &"at_stage" if action == &"cancel_to_stage" else (&"at_dock" if action == &"cancel_to_dock" else &"home")
	_i2c_cancel_busy = false
	_i2c_cancel_phase = next
	if not ok or _i2c_cancel_permit != &"" or _quarantined or (next != &"site_pending" and not _i2c_cancel_live(site)):
		return _i2c_cancel_fault(&"cancel_action_unproved")
	return true

func i2c_arm_stage_credit(service: Node, token: RefCounted) -> bool:
	if not _i2c_cancel_busy or _quarantined or service != _a_escrow() or token != _i2c_cancel_token or _i2c_cancel_phase not in [&"idle", &"capacity_wait"] or _i2c_cancel_permit != &"":
		return false
	_i2c_cancel_permit = &"stage_credit"
	return true


# Cancellation can use the existing bounded builder parking path, but never
# its resume grant. Both job and controller are frozen before custody moves.
func _i2c_cancel_builder_action(action: StringName, delta: float) -> bool:
	_i2c_busy = true
	_i2c_action = action
	_i2c_delta = delta
	_i2c_builder_permit = true
	var ok := _i2b2_b_controller().i2c_power_action(self, _i2b2_b_token, action, delta) and not _i2c_builder_permit and not _quarantined
	_i2c_end_power_action()
	return ok

func _i2c_freeze_cancel(site: ConstructionSite) -> bool:
	if not _i2c_cancel_busy or _job == null:
		return false
	if _job.state == ConstructionJob.State.CONSTRUCTING:
		var controller := _i2b2_b_controller()
		_i2c_open = true
		_i2c_busy = true
		_i2c_action = &"pause"
		_i2c_job_permit = true
		_i2c_state_seen = false
		var ok := _job.i2c_pause_original(self, _guard_token, controller.slot_token()) and not _i2c_job_permit and _i2c_state_seen and not _quarantined
		_i2c_end_power_action()
		if not ok or not _i2c_cancel_builder_action(&"pause", 0.0):
			return false
	_i2c_cancel_permit = &"freeze"
	if not _job.i2c_freeze_cancel(self, _guard_token, _i2c_cancel_token) or _i2c_cancel_permit != &"":
		return false
	if _i2b2_b_token != null:
		var controller := _i2b2_b_controller()
		if controller.phase in [&"outbound", &"arrived", &"i2c_resume_outbound", &"i2c_resume_arrived"]:
			if not _i2c_cancel_builder_action(&"cancel_repark", 0.0):
				return false
		elif controller.phase not in [&"i2c_park_return", &"i2c_parked"]:
			return false
	if _a_allocation_order >= 0:
		if not _a_allocation_identity(site):
			return false
		_a_busy = true
		_a_action = &"cancel_release"
		_a_permits.append(&"release")
		var ok := _a_allocator().i2b_a_release_original(self, _guard_token, site) and _a_permits.is_empty()
		_a_end_action()
		if not ok:
			return false
		_a_allocation_order = -1
	return true

func _i2c_cancel_claim_and_settle(site: ConstructionSite) -> bool:
	if not _i2c_cancel_inventory(site, &"d_reserve"):
		return false
	if _a_token != null:
		_i2c_cancel_permit = &"settle"
		if not _a_escrow().i2c_settle_cancel(self, _i2c_cancel_token, _a_token) or _i2c_cancel_permit != &"":
			return false
	_i2c_cancel_phase = &"loaded" if _i2c_cancel_intent.kind == &"loaded" else &"to_stage"
	# The old outage is no longer resumable; its immutable history remains.
	_i2c_open = false
	return true

func _i2c_cancel_builder_valid(site: ConstructionSite) -> bool:
	var worker := _c2_worker()
	if not _live(worker) or worker.cargo_amount() != 0 or worker.grants_worker_readiness():
		return false
	if _i2b2_b_token == null:
		return worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and worker.global_position.distance_to(HUB_POSITION + BUILDER_OFFSET) <= 0.00001
	var controller := _i2b2_b_controller()
	return _live(controller) and controller.phase in [&"i2c_park_return", &"i2c_parked"] and controller.slot_token() == null and controller.matches_original(self, _i2b2_b_token, worker, site, _job, _guard_token)

func _i2c_cancel_builder_home() -> bool:
	var worker := _c2_worker()
	if not _live(worker) or worker.cargo_amount() != 0 or worker.grants_worker_readiness() or worker.global_position.distance_to(HUB_POSITION + BUILDER_OFFSET) > 0.00001:
		return false
	if _i2b2_b_token == null:
		return worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE
	var controller := _i2b2_b_controller()
	return _live(controller) and controller.phase == &"i2c_parked" and controller.slot_token() == null and worker.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED

func i2c_accept_cancel_builder_exit(controller: Node, token: RefCounted, site: ConstructionSite) -> bool:
	if not _i2c_context() or _quarantined or _i2c_cancel_phase != &"site_pending" or _i2c_cancel_builder_exit_seen or controller != _i2b2_b_controller() or token == null or token != _i2b2_b_token or site != _original_site() or _job == null or _job.state != ConstructionJob.State.CANCELLED or not _i2c_cancel_state_seen or not _i2c_cancel_builder_home():
		return false
	_i2c_cancel_builder_exit_seen = true
	return true


# Retired history is immutable per mission. The same Hub, inventory, drones
# and controllers survive; only empty mission-owned staging is removed.
var _i2c_retired_history: Array[Dictionary] = []
var _i2c_early_exit_ids: Array[int] = []
var _i2c_rearm_busy: bool = false
var _i2c_rearm_permit: StringName = &""
var _i2c_rearm_receipt: Dictionary = {}
var _i2c_rearm_frame: int = -1

func _u1a_prior_guarded_count() -> int:
	var count := 0
	for entry: Dictionary in _i2c_retired_history:
		count += 1 if entry.committed > 0 and (not _i2c_c_mode or not _i2c_c_losses.has(entry.building_id)) else 0
	return count

func _i2c_prior_press_count() -> int:
	var count := 0
	for entry: Dictionary in _i2c_retired_history:
		var spec: Dictionary = entry.get("definition_spec", {})
		count += 1 if entry.committed == 5 and (not u1a_context() or spec.get("definition") == PRESS) and (not _i2c_c_mode or not _i2c_c_losses.has(entry.building_id)) else 0
	return count

func _i2c_history_valid() -> bool:
	var committed := 0
	var external := 0
	var crafted_at_retirement := 0
	var returned_ingots := 0
	var seen: Array[int] = []
	var seen_jobs: Array[ConstructionJob] = []
	var seen_generations: Array[RefCounted] = []
	var seen_buildings: Array[int] = []
	for entry: Dictionary in _i2c_retired_history:
		# Read the live mode once per entry. Do not cache across callbacks,
		# receipts or frames. Validate every bill and physical identity below.
		if not entry.is_read_only() or entry.site_id in seen or entry.job == null or entry.generation == null:
			return false
		var universal := u1a_context()
		var amounts := [0, 5]
		if universal:
			amounts = [0, 3, 5]
			if _u1b_mode and enable_u1b:
				var path := _scope().scene_file_path
				if path == P5C_WORLD or p3_fixture():
					amounts = [0, 1, 2, 3, 4, 5, 6, 8]
				elif path in [P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD]:
					amounts = [0, 1, 2, 3, 4, 5, 8]
				else:
					amounts = [0, 1, 2, 3, 5, 8]
		if entry.committed not in amounts:
			return false
		seen.append(entry.site_id)
		var spec: Dictionary = entry.get("definition_spec", {}) if universal else u1a_definition_contract(PRESS)
		if universal and (not _mission_matches(spec, spec.get("definition") as BuildingDefinition) or entry.committed not in [0, int(spec.amount)]):
			return false
		if _i2c_c_mode:
			if entry.job in seen_jobs or entry.generation in seen_generations:
				return false
			seen_jobs.append(entry.job)
			seen_generations.append(entry.generation)
			if entry.committed > 0:
				if entry.building_id <= 0 or entry.building_id in seen_buildings or entry.retirement.is_empty() or not entry.retirement.is_read_only() or not entry.retirement.completion.is_read_only() or entry.retirement.completion.building_id != entry.building_id or entry.retirement.completion.generation != entry.generation or entry.retirement.completion.job != entry.job:
					return false
				if u1a_context() and (entry.retirement.completion.get("definition_spec", {}) != spec or int(entry.retirement.completion.commit.amount) != int(spec.amount) or entry.retirement.completion.commit.item != spec.item):
					return false
				seen_buildings.append(entry.building_id)
		committed += int(entry.committed)
		external += int(entry.external)
		if _scope().scene_file_path in [P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD]:
			if not entry.has("crafted") or entry.crafted < crafted_at_retirement or entry.crafted > _b_helper().crafted:
				return false
			crafted_at_retirement = entry.crafted
		if _scope().scene_file_path in [P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD]:
			if not entry.has("received_ingots") or entry.received_ingots < returned_ingots or entry.received_ingots > _b_helper().received_ingots:
				return false
			returned_ingots = entry.received_ingots
		if entry.stock + committed != 15 + external + crafted_at_retirement + returned_ingots:
			return false
		if entry.committed > 0:
			if _i2c_c_mode and _i2c_c_losses.has(entry.building_id):
				if not _i2c_c_loss_valid(entry.building_id, entry.generation, entry.retirement.completion.commit):
					return false
				continue
			var building := entry.building.get_ref() as Node3D
			if not _live(building) or building.get_instance_id() != entry.building_id or building.get_parent() != _scope() or building.scene_file_path != spec.get("scene_path", C2_PRESS_SCENE) or not building.is_in_group("player_built") or not building.global_transform.is_equal_approx(entry.transform):
				return false
			var health: Variant = _mission_health(building)
			if not _live(health) or not health.is_intact():
				return false
			if _i2c_c_mode and not _i2c_c_identity(building, entry.building_id, entry.transform, false, spec.get("definition", PRESS) as BuildingDefinition):
				return false
	# Current committed identity is still checked before retirement, even
	# while the driver is between scheduled actions. Every loss must belong
	# to one immutable retired or current committed identity.
	if _i2c_c_mode:
		if not _c2_receipt.is_empty() and _c2_phase in [&"site_pending", &"site_exited", &"return_ready", &"returning", &"home", &"retired"]:
			if not _i2c_c_postcommit_building_valid() or _c2_receipt.building_id in seen_buildings:
				return false
			seen_buildings.append(_c2_receipt.building_id)
		for id: Variant in _i2c_c_losses:
			if not id is int or id not in seen_buildings:
				return false
	return true

func i2c_history_snapshot() -> Dictionary:
	var committed := 0
	var external := 0
	for entry: Dictionary in _i2c_retired_history:
		committed += int(entry.committed)
		external += int(entry.external)
	var result := {"missions": _i2c_retired_history.duplicate(), "committed": committed, "external": external, "valid": _i2c_history_valid()}
	if _i2c_c_mode:
		result["losses"] = _i2c_c_losses.duplicate()
		result["live_retired"] = _u1a_prior_guarded_count()
	return result

func _i2c_job_state_changed(state: int, job: ConstructionJob, generation: RefCounted) -> void:
	if job != _job or generation != _guard_token:
		return
	_on_job_state_changed(state)

func _i2c_disconnect_job(job: ConstructionJob, generation: RefCounted) -> void:
	if job == null:
		return
	var cb := _i2c_job_state_changed.bind(job, generation)
	if job.state_changed.is_connected(cb):
		job.state_changed.disconnect(cb)
	if tree_exiting.is_connected(job._i2b2_b_invalidate):
		tree_exiting.disconnect(job._i2b2_b_invalidate)

func i2c_take_rearm(service: Node, generation: RefCounted, receipt: Dictionary, action: StringName) -> bool:
	if not _i2c_context() or _quarantined or _exiting or not _i2c_rearm_busy or _i2c_rearm_permit != action or action == &"" or not receipt.is_read_only() or receipt != _i2c_rearm_receipt or generation != receipt.generation:
		return false
	var services := {&"reservations": _b_helper(), &"logistics": _c_controller(), &"staging": _c_stage(), &"escrow": _a_escrow(), &"builder": _i2b2_b_controller(), &"logistics_drone": _c_worker(), &"builder_drone": _c2_worker()}
	if not services.has(action) or service != services[action]:
		return false
	_i2c_rearm_permit = &""
	return true

func i2c_rearm_for_verification(requester: Node, caller: Node, site: ConstructionSite, action: StringName, delta: float) -> bool:
	if not _i2c_b_enter(&"recovery", site, caller, action, delta):
		return false
	if not _i2c_context() or _quarantined or _exiting or _i2c_rearm_busy or _i2c_busy or _i2c_cancel_busy or _a_busy or _b_busy or _c_busy or _c2_busy or requester != _i2c_recovery_controller() or not _i2c_b_action_caller(caller) or site != null or action != &"rearm" or delta != 0.0 or not bool(requester.call("take_request", self, caller, site, action, delta)):
		return false
	var frame := Engine.get_physics_frames()
	if frame in [_i2c_cancel_last_frame, _i2b2_b_last_frame, _i2c_rearm_frame]:
		return false
	var success := _c2_phase == &"retired" and _i2c_cancel_phase == &"idle"
	var cancelled := _i2c_cancel_phase == &"retired" and _c2_phase == &"idle"
	if not success and not cancelled:
		return false
	var prior := i2c_history_snapshot()
	var helper := _b_helper()
	var worker := _c_worker()
	var builder := _c2_worker()
	var stage := _c_stage()
	var old_job: ConstructionJob = _c2_receipt.job if success else _i2c_cancel_intent.job
	var generation: RefCounted = _c2_receipt.generation if success else _i2c_cancel_intent.generation
	var id: int = _c2_receipt.site_id if success else _i2c_cancel_intent.site_id
	var committed := u1a_active_amount() if success else 0
	if not prior.valid or _u1a_guarded_count() != _u1a_prior_guarded_count() + (1 if success and (not _i2c_c_mode or not _i2c_c_losses.has(_c2_receipt.building_id)) else 0) or not _live(helper) or not helper.valid_ledger() or helper.has_claim() or helper._d_return_token != null or not _live(worker) or not _live(builder) or not _live(stage) or not _live(_a_escrow()) or not _live(_c_controller()) or not _live(_i2b2_b_controller()) or not _live(_a_allocator()) or not _a_allocator()._requests.is_empty() or not _a_allocator().get_allocations().is_empty() or is_instance_valid(_original_site()) or (not helper.freight.flying(worker) and (worker.cargo_amount() != 0 or worker.global_position.distance_to(HUB_POSITION + LOGISTICS_OFFSET) > 0.00001 or worker.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.DOCKED)) or builder.cargo_amount() != 0 or stage.physical_amount() != 0 or not _retirement_proved(builder) or helper.construction_stock() + int(prior.committed) + committed != 15 + int(prior.external) + helper._d_aux_balance + helper.crafted + helper.received_ingots:
		return _i2c_cancel_fault(&"rearm_integrity_lost")
	if success and not _i2b2_c_post_terminal_valid(true):
		return _i2c_cancel_fault(&"rearm_success_unproved")
	if cancelled and (_i2c_cancel_receipt.is_empty() or not _i2c_cancel_receipt.is_read_only() or old_job.state != ConstructionJob.State.CANCELLED or not _i2c_cancel_builder_home() or _a_escrow().snapshot().sealed_amount != 0 or _a_escrow().snapshot().committed_amount != 0):
		return _i2c_cancel_fault(&"rearm_cancel_unproved")
	var building := _c2_building() if success else null
	var completed_ref: WeakRef = _c2_building_ref if success else null
	var completed_id: int = int(_c2_receipt.building_id) if success else 0
	var completed_transform: Transform3D = _c2_receipt.transform if success else _plan_transform
	var evidence := {"job": old_job, "generation": generation, "site_id": id, "flight": _c_controller()._flight_token, "stock": helper.construction_stock(), "revision": helper.stock().get_mutation_revision(), "committed": committed, "external": helper._d_aux_balance, "building": completed_ref if _i2c_c_mode else (weakref(building) if success else null), "building_id": completed_id if _i2c_c_mode else (building.get_instance_id() if success else 0), "transform": completed_transform if _i2c_c_mode else (building.global_transform if success else _plan_transform), "retirement": _c2_retirement if success else _i2c_cancel_receipt, "pickup": helper._picked_receipt, "return": helper._d_return_receipt, "escrow": _a_escrow().snapshot().sealed, "settlement": _a_escrow().snapshot().settlement, "outages": _i2c_power_history.duplicate()}
	if u1a_context():
		evidence["definition_spec"] = u1a_active_spec()
	if _scope().scene_file_path in [P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD]:
		evidence["crafted"] = helper.crafted
		if _scope().scene_file_path in [P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD]:
			evidence["received_ingots"] = helper.received_ingots
	evidence.outages.make_read_only()
	evidence.make_read_only()
	_i2c_rearm_receipt = evidence
	_i2c_rearm_busy = true
	_i2c_rearm_frame = frame
	_i2c_disconnect_job(old_job, generation)
	var ok := true
	for role: StringName in [&"logistics_drone", &"builder_drone", &"builder", &"escrow", &"staging", &"logistics", &"reservations"]:
		_i2c_rearm_permit = role
		match role:
			&"logistics_drone": ok = worker.i2c_rearm(self, generation, evidence, role)
			&"builder_drone": ok = builder.i2c_rearm(self, generation, evidence, role)
			&"builder": ok = _i2b2_b_controller().i2c_rearm(self, generation, evidence)
			&"escrow": ok = _a_escrow().i2c_rearm(self, generation, evidence)
			&"staging": ok = stage.i2c_rearm(self, generation, evidence)
			&"logistics": ok = _c_controller().i2c_rearm(self, generation, evidence)
			&"reservations": ok = helper.i2c_rearm(self, generation, evidence)
		if not ok or _i2c_rearm_permit != &"" or _quarantined:
			_i2c_rearm_busy = false
			_i2c_rearm_permit = &""
			return _i2c_cancel_fault(&"rearm_partial_failure")
	_i2c_retired_history.append(evidence)
	if success and _c2_retirement.has("handoff"):
		_park = _c2_retirement
		_park_origin = _direct.target
	_direct = {}
	_i2c_rearm_busy = false
	_i2c_rearm_receipt = {}
	_i2c_reset_mission()
	if not _i2c_history_valid() or not preflight_snapshot().can_plan or _u1a_guarded_count() != _u1a_prior_guarded_count():
		return _i2c_cancel_fault(&"rearm_postcondition_failed")
	return true

func _i2c_reset_mission() -> void:
	_u1a_mission_contract = {}
	_u1a_candidate_spec = {}
	_plan_ref = null
	_job = null
	_plan_id = 0
	_guard_token = null
	_authorized_unclaimed = false
	_settling = false
	_b_body_ref = null
	_b_collision_ref = null
	_b_shape = null
	_b_bill = {}
	_b_geometry_ready = false
	_b_deny_queue_once = false
	_c_launched = false
	_a_token = null
	_a_allocation_order = -1
	_i2b2_b_token = null
	_c2_phase = &"idle"
	_c2_state_seen = false
	_c2_job_seen = false
	_c2_building_seen = false
	_c2_escrow_exit_seen = false
	_c2_builder_exit_seen = false
	_c2_building_ref = null
	_c2_old_body_ref = null
	_c2_material = {}
	_c2_receipt = {}
	_c2_exit_receipt = {}
	_c2_retirement = {}
	_c2_exit_physics = -1
	_c2_exit_process = -1
	_i2c_open = false
	_i2c_outage = {}
	_i2c_power_history = []
	_i2c_cancel_phase = &"idle"
	_i2c_cancel_token = null
	_i2c_cancel_intent = {}
	_i2c_cancel_receipt = {}
	_i2c_cancel_state_seen = false
	_i2c_cancel_escrow_seen = false
	_i2c_cancel_escrow_exit_seen = false
	_i2c_cancel_builder_exit_seen = false
	_i2c_cancel_exit_frame = -1
	_i2c_cancel_exit_process = -1

# I2C-C0: immutable construction commitment is independent of legitimate
# removal. All new evidence is scoped to the exact production world.
var _i2c_c_losses: Dictionary = {}
var _i2c_c_loss_exits: Dictionary = {}
var _i2c_c_pending_loss: Dictionary = {}

func _i2c_c_context() -> bool:
	return _i2c_c_mode and enable_main_gameplay_construction and _i2c_b_context()

func _u1a_storage_identity(source: Node3D, allow_dead: bool, require_empty: bool = false) -> bool:
	if not u1a_context() or not _live(source) or source.scene_file_path != U1A_STORAGE.building_scene.resource_path:
		return false
	var runtime := source.get_node_or_null("BuildingRuntime") as BuildingRuntime
	var health := source.get_node_or_null("BuildingHealthComponent") as BuildingHealthComponent
	var body := source.get_node_or_null("BuildingBody") as StaticBody3D
	var collision := source.get_node_or_null("BuildingBody/CollisionShape3D") as CollisionShape3D
	var inventory := source.get_node_or_null("InventoryComponent") as InventoryComponent
	var input_port := source.get_node_or_null("InputPort") as ItemPortComponent
	var output_port := source.get_node_or_null("OutputPort") as ItemPortComponent
	return _live(runtime) and runtime.building_definition == U1A_STORAGE and _live(health) and (allow_dead or health.is_intact()) and _live(body) and _live(collision) and not collision.disabled and body.collision_layer == 6 and collision.shape is BoxShape3D and (collision.shape as BoxShape3D).size.is_equal_approx(Vector3(1, 1, 2.8)) and body.transform.is_equal_approx(Transform3D.IDENTITY) and collision.transform.is_equal_approx(Transform3D(Basis.IDENTITY, Vector3(0, 0.5, 0))) and _live(inventory) and inventory.max_capacity == 200 and (not require_empty or inventory.get_total_amount() == 0) and _live(input_port) and _live(output_port) and input_port.inventory == inventory and output_port.inventory == inventory and input_port.direction == ItemPortComponent.PortDirection.INPUT and output_port.direction == ItemPortComponent.PortDirection.OUTPUT

func _mission_health(source: Node3D) -> Node:
	return source.get_node_or_null("ConveyorHealthComponent" if source is ConveyorSegment else "BuildingHealthComponent")

func _migrated_identity(source: Node3D, definition: BuildingDefinition, allow_dead: bool) -> bool:
	var health: Variant = _mission_health(source)
	if mission_spec(definition).is_empty() or not _live(health) or (not allow_dead and not health.is_intact()):
		return false
	if definition == BELT:
		return source is ConveyorSegment and health is ConveyorHealthComponent and source.get_node_or_null("CargoInventory") is InventoryComponent and source.get_node_or_null("ConveyorBody/ConveyorBody") is CollisionShape3D and source.get_node_or_null("ConveyorTransportComponent") is ConveyorTransportComponent
	var runtime := source.get_node_or_null("BuildingRuntime") as BuildingRuntime
	var collision := source.get_node_or_null("BuildingBody/CollisionShape3D") as CollisionShape3D
	if not _live(runtime) or runtime.building_definition != definition or not health is BuildingHealthComponent or not _live(collision) or collision.disabled or not collision.shape is BoxShape3D:
		return false
	if electric(definition):
		return collision.shape.size == Vector3.ONE and source.is_in_group(&"distribution") and source.has_node("InventoryComponent") and collision.get_parent().collision_layer == 6
	if barrier(definition):
		var body := collision.get_parent() as StaticBody3D
		return body != null and collision.shape.size == Vector3.ONE and source.has_node("InventoryComponent") and (body.collision_layer == 6 or (definition == GATE and body.collision_layer == 8 and _scope().get_node("Perimeter").is_open(source)))
	if is_gun(definition):
		var mag := source.get_node_or_null("AmmunitionInventory") as InventoryComponent
		return _live(mag) and mag.max_capacity == 4 and mag.get_script() == preload("res://scripts/components/inventory_component.gd") and not source.has_node("InputPort") and collision.shape.size.is_equal_approx(Vector3.ONE)
	if p4_machine(definition):
		if definition == P3.EXTRACTOR:
			return source.has_node("ExtractorComponent") and source.get_node_or_null("InventoryComponent") is InventoryComponent and source.has_node("OutputPort")
		return source.has_node("ProducerComponent") and source.get_node_or_null("InputInventory") is InventoryComponent and source.get_node_or_null("OutputInventory") is InventoryComponent and source.has_node("OutputPort") and source.has_node("InputPort")
	if is_silo(definition):
		var bin := source.get_node_or_null("InventoryComponent") as InventoryComponent
		var port := source.get_node_or_null("InputPort") as ItemPortComponent
		return _live(bin) and bin.max_capacity == 16 and _live(port) and port.inventory == bin and port.get_script() == preload("res://scripts/p5b_input.gd") and collision.shape.size.is_equal_approx(Vector3(0.96, 1, 0.96))
	if definition == LARGE:
		return source.get_node_or_null("InventoryComponent") is InventoryComponent and collision.shape.size.is_equal_approx(Vector3(1.8, 1, 1.8))
	return source.has_node("MergerComponent" if definition.building_id == &"conveyor_merger" else "SplitterComponent")

func _i2c_c_identity(source: Node3D, id: int, placement: Transform3D, allow_dead: bool, definition: BuildingDefinition = PRESS) -> bool:
	if not _live(source) or source.get_instance_id() != id or source.get_parent() != _scope() or (not is_instance_valid(definition) or not is_instance_valid(definition.building_scene) or source.scene_file_path != (P3.MARKER.resource_path if P3.RECIPES.has(definition) and p3_fixture() else definition.building_scene.resource_path)) or not source.is_in_group("player_built") or source.is_in_group("construction_preview") or not source.global_transform.is_equal_approx(placement):
		return false
	if u1b_context() and (U1B_RECIPES.has(definition) or barrier(definition) or electric(definition) or is_silo(definition) or is_gun(definition) or p4_machine(definition)):
		return _migrated_identity(source, definition, allow_dead)
	if P3.RECIPES.has(definition) and p3_fixture():
		return P3.marker_valid(source, definition, allow_dead)
	if definition == U1A_STORAGE:
		return _u1a_storage_identity(source, allow_dead)
	if definition != PRESS:
		return false
	var runtime := source.get_node_or_null("BuildingRuntime") as BuildingRuntime
	var health := source.get_node_or_null("BuildingHealthComponent") as BuildingHealthComponent
	var body := source.get_node_or_null("BuildingBody") as StaticBody3D
	var collision := source.get_node_or_null("BuildingBody/CollisionShape3D") as CollisionShape3D
	var input := source.get_node_or_null("InputInventory") as InventoryComponent
	var output := source.get_node_or_null("OutputInventory") as InventoryComponent
	var producer := source.get_node_or_null("ProducerComponent") as ProducerComponent
	return _live(runtime) and runtime.building_definition == PRESS and _live(health) and (allow_dead or health.is_intact()) and _live(body) and _live(collision) and not collision.disabled and body.collision_layer == 6 and collision.shape is BoxShape3D and (collision.shape as BoxShape3D).size.is_equal_approx(Vector3(2, 1, 2)) and body.transform.is_equal_approx(Transform3D.IDENTITY) and collision.transform.is_equal_approx(Transform3D(Basis.IDENTITY, Vector3(0, 0.5, 0))) and _live(input) and _live(output) and _live(producer) and producer.input_inventory == input and producer.output_inventory == output

func _i2c_c_committed_identity(source: Node3D) -> Dictionary:
	if not _i2c_c_context() or not _latched or _quarantined or _exiting or not _live(source) or _i2c_c_losses.has(source.get_instance_id()):
		return {}
	for entry: Dictionary in _i2c_retired_history:
		if entry.committed > 0 and entry.building.get_ref() == source and _i2c_c_identity(source, entry.building_id, entry.transform, true, entry.get("definition_spec", {}).get("definition", PRESS) as BuildingDefinition):
			return entry.retirement.completion
	if not _c2_busy and _c2_permit == &"" and _c2_phase in [&"site_pending", &"site_exited", &"return_ready", &"returning", &"home", &"retired"] and not _c2_receipt.is_empty() and _c2_receipt.is_read_only() and _c2_receipt.allocation_released and _c2_receipt.job.is_complete() and _c2_receipt.job._i2b2_c_released and _c2_building() == source and _i2c_c_identity(source, _c2_receipt.building_id, _c2_receipt.transform, true, _c2_receipt.get("definition_spec", {}).get("definition", PRESS) as BuildingDefinition):
		return _c2_receipt
	return {}

func _i2c_c_service_valid(service: Node) -> bool:
	return _i2c_c_context() and _latched and not _quarantined and not _exiting and _live(service) and _refs.has("destruction") and (_refs["destruction"] as WeakRef).get_ref() == service and service == _scope().get_node_or_null("WorldDestructionService") and service.get_script() != null and service.get_script().resource_path == "res://scripts/components/world_destruction_service.gd"

func _i2c_c_begin_loss(service: Node, source: Node3D, cause: StringName, ticket: RefCounted, cargo: Dictionary) -> bool:
	if not _i2c_c_service_valid(service) or not _i2c_c_pending_loss.is_empty() or ticket == null or not cargo.is_read_only() or cause not in [&"combat", &"demolition"]:
		return false
	var completion := _i2c_c_committed_identity(source)
	if completion.is_empty() or not completion.is_read_only() or not bool(service.call("_i2c_c_take_loss", self, source, ticket, &"begin", null)):
		return false
	var health: Variant = _mission_health(source)
	if (cause == &"combat" and health.current_health != 0) or (cause == &"demolition" and not health.is_intact()):
		return false
	_i2c_c_pending_loss = {"ticket": ticket, "source": weakref(source), "completion": completion, "cause": cause, "cargo": cargo, "phase": _c2_phase if not _c2_receipt.is_empty() and completion == _c2_receipt else &"historical"}
	return true

func _i2c_c_abort_loss(service: Node, ticket: RefCounted) -> void:
	if _i2c_c_service_valid(service) and not _i2c_c_pending_loss.is_empty() and _i2c_c_pending_loss.ticket == ticket and bool(service.call("_i2c_c_take_loss", self, _i2c_c_pending_loss.source.get_ref(), ticket, &"abort", null)):
		_i2c_c_pending_loss = {}

func _i2c_c_finish_loss(service: Node, ticket: RefCounted, source: Node3D, cache: Node3D) -> bool:
	if not _i2c_c_service_valid(service) or _i2c_c_pending_loss.is_empty() or _i2c_c_pending_loss.ticket != ticket or _i2c_c_pending_loss.source.get_ref() != source or not is_instance_valid(source) or not source.is_inside_tree() or not source.is_queued_for_deletion() or source.get_parent() != _scope() or not _live(cache) or cache.get_parent() != _scope():
		return false
	var pending := _i2c_c_pending_loss
	var completion: Dictionary = pending.completion
	var id := source.get_instance_id()
	if id != completion.building_id or _i2c_c_losses.has(id) or not source.global_transform.is_equal_approx(completion.transform) or not bool(service.call("_i2c_c_take_loss", self, source, ticket, &"finish", cache)):
		return false
	var salvage := cache as WorldSalvageCache
	if not _live(salvage) or not _live(salvage.inventory) or salvage.inventory.items != pending.cargo:
		return false
	var credited: Dictionary = salvage.inventory.items.duplicate()
	credited.make_read_only()
	var receipt := {"ticket": ticket, "source": weakref(source), "building_id": id, "generation": completion.generation, "job": completion.job, "site_id": completion.site_id, "commit": completion.commit, "transform": completion.transform, "cause": pending.cause, "phase": pending.phase, "cargo": pending.cargo, "credited": credited, "cache_id": cache.get_instance_id(), "cache": weakref(cache), "frame": Engine.get_physics_frames()}
	receipt.make_read_only()
	_i2c_c_losses[id] = receipt
	if is_instance_valid(opening_observer):
		opening_observer.lost(id)
	_i2c_c_pending_loss = {}
	source.tree_exiting.connect(_i2c_c_loss_exit.bind(id, ticket), CONNECT_ONE_SHOT)
	return true

func _i2c_c_loss_exit(id: int, ticket: RefCounted) -> void:
	if _exiting or not is_instance_valid(_scope()) or _scope().is_queued_for_deletion():
		return
	if not _i2c_c_losses.has(id):
		_quarantined = true
		return
	var receipt: Dictionary = _i2c_c_losses[id]
	var source: Node3D = receipt.source.get_ref() as Node3D
	if receipt.ticket != ticket or not is_instance_valid(source) or source.get_instance_id() != id or not source.is_queued_for_deletion() or source.get_parent() != _scope() or _i2c_c_loss_exits.has(id):
		_quarantined = true
		return
	_i2c_c_loss_exits[id] = ticket

func _i2c_c_loss_valid(id: int, generation: RefCounted, commit: Dictionary) -> bool:
	if not _i2c_c_context() or not _i2c_c_losses.has(id):
		return false
	var receipt: Dictionary = _i2c_c_losses[id]
	if not receipt.is_read_only() or receipt.building_id != id or receipt.generation != generation or receipt.commit != commit or not receipt.cargo.is_read_only() or not receipt.credited.is_read_only() or receipt.cargo != receipt.credited or receipt.commit.job != receipt.job or receipt.commit.site_id != receipt.site_id or receipt.commit.building_id != id or receipt.commit.generation != generation:
		return false
	var source: Node3D = receipt.source.get_ref() as Node3D
	if is_instance_valid(source):
		return source.get_instance_id() == id and source.is_queued_for_deletion() and (source.get_parent() == _scope() or _i2c_c_loss_exits.get(id) == receipt.ticket)
	return _i2c_c_loss_exits.get(id) == receipt.ticket

func _i2c_c_postcommit_building_valid() -> bool:
	if not _i2c_c_context() or _c2_receipt.is_empty() or not _c2_receipt.is_read_only():
		return false
	var id: int = _c2_receipt.building_id
	if _i2c_c_losses.has(id):
		return _i2c_c_loss_valid(id, _c2_receipt.generation, _c2_receipt.commit) and _u1a_guarded_count() == _u1a_prior_guarded_count()
	var source := _c2_building()
	return _i2c_c_identity(source, id, _c2_receipt.transform, false, _c2_receipt.get("definition_spec", {}).get("definition", PRESS) as BuildingDefinition) and _c2_building_valid(source, true)
