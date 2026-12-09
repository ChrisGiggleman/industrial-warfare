extends "res://scripts/ui/main_ordinary_construction_interaction_c5b_i2c.gd"

# Production is a separate exact direct world, never a hosted fixture.
const MAIN_GAMEPLAY_ROOT := "res://scenes/core/main_gameplay_c5b_i2c_c.tscn"
var _demolition_target: WeakRef

func _i2_scope() -> bool:
	if not _interactive_scope_latched:
		return false
	var root := get_parent()
	if not is_instance_valid(root) or root.scene_file_path != MAIN_GAMEPLAY_ROOT or root.get_node_or_null("WorldInteraction") != self or root.get_parent() != get_tree().root:
		return false
	var owner := root.get_node_or_null("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	return is_instance_valid(owner) and owner.enable_main_gameplay_construction and (owner._i2c_b_authored(true) if _interactive_startup else owner._i2c_c_context())

func _i2c_c_demolition_intent(target: Node3D) -> bool:
	return _i2_scope() and _demolition_target != null and _demolition_target.get_ref() == target and placement_mode_active and demolition_mode_active

func _handle_guarded_player_demolition(target: Node) -> bool:
	if not is_instance_valid(target) or target.scene_file_path != I2_PRESS.building_scene.resource_path:
		return false
	# Even an invalid or not-yet-committed Press cannot fall through to
	# the legacy direct queue_free path in this production adapter.
	if not _i2_scope() or not target is Node3D or not placement_mode_active or not demolition_mode_active or _demolition_target != null:
		return true
	var service := get_parent().get_node_or_null("WorldDestructionService") as WorldDestructionService
	if not is_instance_valid(service):
		return true
	_demolition_target = weakref(target)
	var cache := service.request_guarded_press_demolition(self, target as Node3D)
	_demolition_target = null
	if is_instance_valid(cache) and target == demolition_hover_target:
		demolition_hover_target = null
	_i2_result(&"press_demolished" if is_instance_valid(cache) else &"press_demolition_denied")
	return true
