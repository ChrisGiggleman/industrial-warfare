extends "res://scripts/ui/main_ordinary_construction_interaction_c5b_i2c.gd"

# Production is a separate exact direct world, never a hosted fixture.
const MAIN_GAMEPLAY_ROOT := "res://scenes/core/main_gameplay_c5b_i2c_c.tscn"
var _demolition_target: WeakRef

func _i2_scope() -> bool:
	if not _interactive_scope_latched:
		return false
	var root := get_parent()
	if not is_instance_valid(root) or root.scene_file_path not in [MAIN_GAMEPLAY_ROOT, U1A_WORLD, U1B_WORLD, P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] or root.get_node_or_null("WorldInteraction") != self or root.get_parent() != get_tree().root:
		return false
	var owner := root.get_node_or_null("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	return is_instance_valid(owner) and owner.enable_main_gameplay_construction and (owner._i2c_b_authored(true) if _interactive_startup else owner._i2c_c_context())

func _i2c_c_demolition_intent(target: Node3D) -> bool:
	return _i2_scope() and _demolition_target != null and _demolition_target.get_ref() == target and placement_mode_active and demolition_mode_active

func _handle_guarded_player_demolition(target: Node) -> bool:
	if not is_instance_valid(target):
		return false
	var migrated := get_parent().scene_file_path in [U1B_WORLD, P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and (MainOrdinaryConstructionAuthorityC5BI2B.migrated_path(target.scene_file_path) or (get_parent().scene_file_path == P5C_WORLD and target.scene_file_path == MainOrdinaryConstructionAuthorityC5BI2B.GUN.building_scene.resource_path) or (get_parent().scene_file_path in [P5B_WORLD, P5C_WORLD] and target.scene_file_path == MainOrdinaryConstructionAuthorityC5BI2B.SILO_RECIPE[1].resource_path) or (get_parent().scene_file_path in [P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and MainOrdinaryConstructionAuthorityC5BI2B.P3.machine_path(target.scene_file_path)))
	if not migrated and target.scene_file_path != I2_PRESS.building_scene.resource_path and not (get_parent().scene_file_path in [U1A_WORLD, U1B_WORLD, P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and target.scene_file_path == U1A_STORAGE.building_scene.resource_path):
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
	if migrated:
		_i2_result(&"demolished" if is_instance_valid(cache) else &"demolition_denied")
	elif get_parent().scene_file_path in [U1A_WORLD, U1B_WORLD, P2A_WORLD, P2B_WORLD, P4_WORLD, P5A_WORLD, P5A1_WORLD, P5B_WORLD, P5C_WORLD] and target.scene_file_path == U1A_STORAGE.building_scene.resource_path:
		_i2_result(&"storage_demolished" if is_instance_valid(cache) else &"storage_demolition_denied")
	else:
		_i2_result(&"press_demolished" if is_instance_valid(cache) else &"press_demolition_denied")
	return true

# Match the authoritative inset footprint test for production Press plans.
# Keep real overlap blocked; exact shared edges are not physical overlap.
func _is_placement_clear() -> bool:
	var definition := _get_selected_building_definition()
	if _i2_scope() and _u1a_plan_mode(definition) and (definition == I2_PRESS or (_u1a_scope() and definition == U1A_STORAGE) or (_i2_owner() != null and _i2_owner().p4_machine(definition))) and is_instance_valid(placement_ghost):
		var owner := _i2_owner()
		return is_instance_valid(owner) and owner._plan_geometry(placement_ghost.global_transform, null, definition) and _blueprint_placement_clear(definition, placement_ghost.global_transform)
	return super._is_placement_clear()

# Production-only, after successful rearm. Reuse the physical connection
# API for exactly one compatible, free endpoint; never move a conveyor,
# change inventory, or connect an uncommitted Press or a preview.
func c1r_connect_completed_press(building: Node3D) -> void:
	var owner := _i2_owner()
	if not is_instance_valid(owner) or not is_instance_valid(building) or building.is_queued_for_deletion() or building.get_parent() != get_parent() or owner._i2c_c_committed_identity(building).is_empty():
		return
	var building_health := building.get_node_or_null("BuildingHealthComponent") as BuildingHealthComponent
	if not is_instance_valid(building_health) or not building_health.is_intact():
		return
	for child: Node in building.get_children():
		var port := child as ItemPortComponent
		if not is_instance_valid(port) or is_instance_valid(port.connected_conveyor):
			continue
		var matches: Array[ConveyorSegment] = []
		for node: Node in get_parent().get_children():
			var belt := node as ConveyorSegment
			if not is_instance_valid(belt) or belt.is_queued_for_deletion() or not belt.is_in_group("player_built") or belt.is_in_group("construction_preview"):
				continue
			var health := belt.get_node_or_null("ConveyorHealthComponent") as ConveyorHealthComponent
			if not is_instance_valid(health) or not health.is_intact():
				continue
			var input_side := port.direction == ItemPortComponent.PortDirection.INPUT
			if input_side and (is_instance_valid(belt.next_segment) or is_instance_valid(belt.output_building_port)):
				continue
			if not input_side and (is_instance_valid(belt.previous_segment) or is_instance_valid(belt.input_building_port)):
				continue
			var endpoint := belt.get_node_or_null("OutputEndpoint" if input_side else "InputEndpoint") as Marker3D
			var outgoing: Marker3D = endpoint if input_side else port
			var incoming: Marker3D = port if input_side else endpoint
			if LogisticsConnectionGeometry.are_endpoints_aligned(outgoing, incoming, ConveyorSegment.CONNECTION_GAP):
				matches.append(belt)
		if matches.size() == 1:
			if matches[0].try_connect_building_port(port):
				var building_label := building.name
				print("C1R physical " + building_label + " connection: ", port.name, " -> ", matches[0].name)
