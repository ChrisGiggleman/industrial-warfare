extends "res://scripts/ui/main_ordinary_construction_interaction_c5b_i2b.gd"

# Preserve the proven preview, geometry, catalog and alternate-route guards.
const INTERACTIVE_ROOT := "res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn"
const DRIVER_PATH := "res://scripts/ui/main_ordinary_construction_driver_c5b_i2c.gd"

var _interactive_scope_latched: bool = false
var _interactive_startup: bool = false

func _ready() -> void:
	_interactive_startup = true
	var owner := get_parent().get_node_or_null("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	_interactive_scope_latched = is_instance_valid(owner) and owner._i2c_b_authored(true)
	super._ready()
	_interactive_startup = false

func _i2_scope() -> bool:
	if not _interactive_scope_latched:
		return false
	var root := get_parent()
	if not is_instance_valid(root) or root.scene_file_path != INTERACTIVE_ROOT or root.get_node_or_null("WorldInteraction") != self:
		return false
	var driver := root.get_node_or_null("InteractiveConstructionDriver")
	var script := driver.get_script() as Script if is_instance_valid(driver) else null
	var owner := root.get_node_or_null("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	return script != null and script.resource_path == DRIVER_PATH and is_instance_valid(owner) and (owner._i2c_b_authored(true) if _interactive_startup else owner._i2c_b_context())


# Record only the actual instance produced by the inherited placement tool.
# The Press PackedScene itself carries player_built, so neither that group
# nor construction_preview alone can distinguish a ghost from a real Press.
var _i2c_b_preview_ref: WeakRef
var _u1a_storage_preview_ref: WeakRef

func _create_placement_ghost(scene_override: PackedScene = null) -> void:
	_i2c_b_preview_ref = null
	_u1a_storage_preview_ref = null
	super._create_placement_ghost(scene_override)
	if _i2_scope() and is_instance_valid(placement_ghost) and placement_ghost.scene_file_path == I2_PRESS.building_scene.resource_path:
		_i2c_b_preview_ref = weakref(placement_ghost)
	if is_instance_valid(placement_ghost) and placement_ghost.scene_file_path == U1A_STORAGE.building_scene.resource_path:
		_u1a_storage_preview_ref = weakref(placement_ghost)

func _destroy_placement_ghost() -> void:
	_i2c_b_preview_ref = null
	_u1a_storage_preview_ref = null
	super._destroy_placement_ghost()

# Read-only, exact-instance classification. Never admit a different Press,
# even if it copies the preview group, disabled mode and collision flags.
func _i2c_b_is_press_preview(candidate: Node) -> bool:
	if not _i2_scope() or not placement_mode_active or demolition_mode_active or _get_selected_building_definition() != I2_PRESS or _i2c_b_preview_ref == null:
		return false
	var world := get_parent()
	if not is_instance_valid(candidate) or candidate != placement_ghost or _i2c_b_preview_ref.get_ref() != candidate or candidate.get_parent() != world or get_tree().current_scene != world or not candidate.is_inside_tree() or candidate.is_queued_for_deletion():
		return false
	if candidate.scene_file_path != I2_PRESS.building_scene.resource_path or not candidate.is_in_group("construction_preview") or candidate.process_mode != Node.PROCESS_MODE_DISABLED or candidate.can_process():
		return false
	var runtime := candidate.get_node_or_null("BuildingRuntime") as BuildingRuntime
	var body_shape := candidate.get_node_or_null("BuildingBody/CollisionShape3D") as CollisionShape3D
	if not is_instance_valid(runtime) or runtime.building_definition != null or not is_instance_valid(body_shape) or body_shape.shape == null or not placement_ghost_collisions.has(body_shape):
		return false
	for child: Node in candidate.find_children("*", "", true, false):
		if child.can_process():
			return false
		if child is CollisionShape3D and (not child.disabled or (child.get_parent() is PhysicsBody3D and not placement_ghost_collisions.has(child))):
			return false
	return true

func u1a_is_storage_preview(candidate: Node) -> bool:
	if not _u1a_scope() or not placement_mode_active or demolition_mode_active or _get_selected_building_definition() != U1A_STORAGE or _u1a_storage_preview_ref == null:
		return false
	if not is_instance_valid(candidate) or candidate != placement_ghost or _u1a_storage_preview_ref.get_ref() != candidate or candidate.get_parent() != get_parent() or candidate.is_queued_for_deletion() or candidate.scene_file_path != U1A_STORAGE.building_scene.resource_path or not candidate.is_in_group("construction_preview") or candidate.process_mode != Node.PROCESS_MODE_DISABLED or candidate.can_process():
		return false
	var runtime := candidate.get_node_or_null("BuildingRuntime") as BuildingRuntime
	var body_shape := candidate.get_node_or_null("BuildingBody/CollisionShape3D") as CollisionShape3D
	if not is_instance_valid(runtime) or runtime.building_definition != null or not is_instance_valid(body_shape) or not placement_ghost_collisions.has(body_shape):
		return false
	for child: Node in candidate.find_children("*", "", true, false):
		if child.can_process() or (child is CollisionShape3D and (not child.disabled or (child.get_parent() is PhysicsBody3D and not placement_ghost_collisions.has(child)))):
			return false
	return true

func _interactive_driver() -> Node:
	return get_parent().get_node_or_null("InteractiveConstructionDriver") if _i2_scope() else null

func _authorize_blueprint_site(site: ConstructionSite) -> bool:
	if site == null and _plans() != null:
		return _plans().point_action(false)
	var driver := _interactive_driver()
	var ok := is_instance_valid(driver) and bool(driver.call("request_intent", self, site, &"authorize"))
	_i2_result(&"authorization_requested" if ok else &"authorization_denied")
	return ok

func _authorize_all_blueprint_sites() -> int:
	var owner := _i2_owner()
	var count := 0
	if is_instance_valid(owner) and is_instance_valid(owner._original_site()) and (_plans() == null or (owner._job.state == ConstructionJob.State.PLANNED and not owner._authorized_unclaimed and _interactive_driver()._intent.is_empty())) and _authorize_blueprint_site(owner._original_site()):
		count += 1
	if _plans() != null:
		count += _plans().authorize_all()
	return count

func _authorize_selected_blueprint_sites() -> int:
	return 0

func _cancel_blueprint_site(site: ConstructionSite) -> bool:
	if site == null and _plans() != null:
		return _plans().point_action(true)
	var driver := _interactive_driver()
	var ok := is_instance_valid(driver) and bool(driver.call("request_intent", self, site, &"cancel"))
	_i2_result(&"cancel_requested" if ok else &"cancel_denied")
	return ok
