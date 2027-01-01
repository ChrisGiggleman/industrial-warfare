extends Node
class_name WorldDestructionService

# =============================================================================
# MAIN-WORLD DESTRUCTION — SALVAGE DESTINATION
# =============================================================================

# Keeps salvage outside destroyed buildings and belts. In the playable
# world, a health-depleted building uses the same guarded transaction
# as the already validated isolated salvage removal.
# Conveyor health uses the same recovered-cargo transaction; removing
# one damaged segment never cascades deletion into adjacent belts.

const SALVAGE_SCENE: PackedScene = preload(
	"res://scenes/logistics/world_salvage_cache.tscn"
)

@export var destroy_on_zero_hp: bool = true
@export var destroy_conveyors_on_zero_hp: bool = true

var successful_destructions: int = 0
var failed_health_destructions: int = 0


# =============================================================================
# HEALTH DEPLETION — GUARDED LIVE BUILDING DESTRUCTION
# =============================================================================

# BuildingHealthComponent connects its health_depleted signal while
# entering the Main scene tree. Legacy isolated tests can switch this
# off without changing the result of manual damage assertions.

func _on_building_health_depleted(source: Node3D) -> void:
	if not destroy_on_zero_hp or not _is_valid_world_target(source):
		return

	var health := source.get_node_or_null(
		"BuildingHealthComponent"
	) as BuildingHealthComponent
	if not is_instance_valid(health) or health.is_intact():
		return

	var cache: WorldSalvageCache
	if _i2c_c_press(source):
		if _c_route_source != null:
			return
		_c_route_source = weakref(source)
		_c_route_cause = &"combat"
		cache = _i2c_c_destroy(source, &"combat")
	else:
		cache = try_destroy_with_salvage(source)
	if not is_instance_valid(cache):
		# A failed salvage transaction does not delete the structure.
		# It remains disabled at zero HP for recovery/retry later.
		failed_health_destructions += 1
		return

	# The world still owns both objects until the end of this frame.
	# Release any player selection before queue_free completes.
	var world := get_parent() as Node3D
	var interaction := world.get_node_or_null("WorldInteraction")
	if is_instance_valid(interaction) and interaction.get("selected_object") == source:
		interaction.call("_select_object", null)

	var hud := world.get_node_or_null("ProductionDebugHUD") as ProductionDebugHUD
	if is_instance_valid(hud) and hud.selected_building == source:
		hud.clear_selection()


# =============================================================================
# CONVEYOR DEPLETION — GUARDED BELT DESTRUCTION
# =============================================================================

# The ConveyorHealthComponent emits once on reaching zero HP.
# This signal is handled independently from building health so
# legacy conveyor durability tests can turn off only belt deletion.

func _on_conveyor_health_depleted(source: ConveyorSegment) -> void:
	if not destroy_conveyors_on_zero_hp:
		return
	if not _is_valid_world_target(source):
		return

	var health := source.get_node_or_null(
		"ConveyorHealthComponent"
	) as ConveyorHealthComponent
	if not is_instance_valid(health) or health.is_intact():
		return

	var cache: WorldSalvageCache
	if _i2c_c_press(source):
		if _c_route_source != null:
			return
		_c_route_source = weakref(source)
		_c_route_cause = &"combat"
		cache = _i2c_c_destroy(source, &"combat")
	else:
		cache = try_destroy_with_salvage(source)
	if not is_instance_valid(cache):
		# Never delete carried items or disconnected network parts on
		# a failed salvage transaction. Allow an explicit future retry.
		failed_health_destructions += 1
		return

	# Do not leave a destroyed selected belt referenced by the world UI.
	var world := get_parent() as Node3D
	var interaction := world.get_node_or_null("WorldInteraction")
	if is_instance_valid(interaction) and interaction.get("selected_object") == source:
		interaction.call("_select_object", null)

	var hud := world.get_node_or_null(
		"ProductionDebugHUD"
	) as ProductionDebugHUD
	if is_instance_valid(hud) and hud.selected_building == source:
		hud.clear_selection()


# =============================================================================
# WORLD OWNERSHIP AND TARGET GUARDS
# =============================================================================

func _is_valid_world_target(source: Node3D) -> bool:
	var world := get_parent() as Node3D
	if not is_instance_valid(world):
		return false
	if not is_instance_valid(source):
		return false
	if not source.is_inside_tree() or source.is_queued_for_deletion():
		return false
	if not world.is_ancestor_of(source):
		return false
	if not source.is_in_group("player_built"):
		return false
	if source.is_in_group("construction_preview"):
		return false
	if source is ConveyorSegment:
		return true

	return is_instance_valid(
		source.get_node_or_null("BuildingRuntime") as BuildingRuntime
	)


# =============================================================================
# RECOVER CARGO, REMOVE SOURCE, AND LEAVE WORLD SALVAGE
# =============================================================================

# The new cache is a sibling owned by Main. The destruction transaction
# moves all owned materials into it BEFORE queueing the source for removal.
# A failed transaction removes the empty cache and leaves the source intact.

func try_destroy_with_salvage(source: Node3D) -> WorldSalvageCache:
	# Production Press removal has only the real health listener or the
	# registered player-demolition intent as an entry point.
	if _i2c_c_press(source):
		return null
	if not _is_valid_world_target(source):
		return null

	var world := get_parent() as Node3D
	var cache := SALVAGE_SCENE.instantiate() as WorldSalvageCache
	if not is_instance_valid(cache):
		return null

	world.add_child(cache)
	cache.global_position = source.global_position

	if not is_instance_valid(cache.inventory):
		world.remove_child(cache)
		cache.free()
		return null

	if not DestructionTransaction.try_destroy(source, cache.inventory):
		# No removal was authorized; a failed preflight must not leave
		# behind an empty or duplicate salvage cache.
		world.remove_child(cache)
		cache.free()
		return null

	cache.refresh_display()
	successful_destructions += 1
	return cache

# I2C-C0: exact production transaction handshake. The service owns the
# one-use token and real cargo transaction, not a caller-supplied receipt.
const C_WORLD := "res://scenes/core/main_gameplay_c5b_i2c_c.tscn"
const C_PRESS := "res://scenes/buildings/prototype_ammunition_press.tscn"
const C_OWNER := "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd"
var _c_loss: Dictionary = {}
var _c_route_source: WeakRef
var _c_route_cause: StringName = &""

func _i2c_c_press(source: Node3D) -> bool:
	var world := get_parent()
	if is_instance_valid(world) and world.scene_file_path in ["res://scenes/core/main_gameplay_u1b.tscn", "res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] and is_instance_valid(source):
		if world.scene_file_path in ["res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] and source.scene_file_path in ["res://scenes/buildings/test_extractor.tscn", "res://scenes/buildings/test_smelter.tscn"]:
			return true
		if world.scene_file_path == "res://scenes/core/main_gameplay_p5c.tscn" and source.scene_file_path in ["res://scenes/buildings/regional_turret.tscn", "res://scenes/buildings/ammo_silo.tscn", "res://scenes/buildings/perimeter_wall.tscn", "res://scenes/buildings/personnel_gate.tscn", "res://scenes/buildings/line_pole.tscn", "res://scenes/buildings/solar_array.tscn"]:
			return true
		if world.scene_file_path == "res://scenes/core/main_gameplay_p5b.tscn" and source.scene_file_path == "res://scenes/buildings/ammo_silo.tscn":
			return true
		if source.scene_file_path == "res://tests/p3_receipt.tscn":
			var authority := _i2c_c_owner()
			return authority != null and bool(authority.call("p3_fixture"))
		return source.scene_file_path in [C_PRESS, "res://scenes/buildings/test_storage.tscn", "res://scenes/logistics/conveyor_straight.tscn", "res://scenes/buildings/conveyor_merger.tscn", "res://scenes/buildings/conveyor_splitter.tscn", "res://scenes/buildings/test_building_large.tscn"]
	return is_instance_valid(world) and world.scene_file_path in [C_WORLD, "res://scenes/core/main_gameplay_u1a.tscn"] and is_instance_valid(source) and (source.scene_file_path == C_PRESS or (world.scene_file_path == "res://scenes/core/main_gameplay_u1a.tscn" and source.scene_file_path == "res://scenes/buildings/test_storage.tscn"))

func _i2c_c_owner() -> Node:
	var world := get_parent()
	if not is_instance_valid(world) or world.scene_file_path not in [C_WORLD, "res://scenes/core/main_gameplay_u1a.tscn", "res://scenes/core/main_gameplay_u1b.tscn", "res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] or world.get_node_or_null("WorldDestructionService") != self:
		return null
	var authority := world.get_node_or_null("OrdinaryConstructionAuthority")
	if not is_instance_valid(authority) or authority.get_script() == null or authority.get_script().resource_path != C_OWNER or not bool(authority.call("_i2c_c_service_valid", self)):
		return null
	return authority

func _i2c_c_cargo(source: Node) -> Dictionary:
	var result: Dictionary = {}
	var inventories := DestructionCargoRecovery.collect_inventories(source)
	if inventories.is_empty():
		return {}
	for inventory: InventoryComponent in inventories:
		if not is_instance_valid(inventory) or inventory.is_queued_for_deletion():
			return {}
		for item: Variant in inventory.items:
			if not item is ItemDefinition or not is_instance_valid(item) or not inventory.items[item] is int or int(inventory.items[item]) <= 0:
				return {}
			result[item] = int(result.get(item, 0)) + int(inventory.items[item])
	result.make_read_only()
	return result

func _i2c_c_take_loss(authority: Node, source: Node3D, ticket: RefCounted, action: StringName, cache: Node3D) -> bool:
	if _c_loss.is_empty() or authority != _c_loss.authority or source != _c_loss.source or ticket != _c_loss.ticket or action != _c_loss.permit or (action == &"finish" and cache != _c_loss.cache):
		return false
	_c_loss.permit = &""
	return true

func request_guarded_press_demolition(caller: Node, source: Node3D) -> WorldSalvageCache:
	var authority := _i2c_c_owner()
	if not is_instance_valid(authority) or not _i2c_c_press(source) or caller != get_parent().get_node_or_null("WorldInteraction") or not bool(authority.call("_caller_valid", caller)) or not caller.has_method("_i2c_c_demolition_intent") or not bool(caller.call("_i2c_c_demolition_intent", source)):
		return null
	# The exact production Press route recovers cargo, rather than requiring
	# empty inventories. _i2c_c_destroy independently checks the registered
	# owner, committed identity, actual cargo and lossless transaction preflight.
	if _c_route_source != null:
		return null
	_c_route_source = weakref(source)
	_c_route_cause = &"demolition"
	return _i2c_c_destroy(source, &"demolition")

func _i2c_c_destroy(source: Node3D, cause: StringName) -> WorldSalvageCache:
	if _c_route_source == null or _c_route_source.get_ref() != source or _c_route_cause != cause:
		return null
	_c_route_source = null
	_c_route_cause = &""
	var authority := _i2c_c_owner()
	if not is_instance_valid(authority) or not _i2c_c_press(source) or not _is_valid_world_target(source) or not _c_loss.is_empty():
		return null
	var health: Variant = source.get_node_or_null("ConveyorHealthComponent" if source is ConveyorSegment else "BuildingHealthComponent")
	if not is_instance_valid(health) or (cause == &"combat" and health.current_health != 0) or (cause == &"demolition" and not health.is_intact()) or cause not in [&"combat", &"demolition"]:
		return null
	var cargo := _i2c_c_cargo(source)
	if not cargo.is_read_only():
		return null
	var world := get_parent() as Node3D
	var cache := SALVAGE_SCENE.instantiate() as WorldSalvageCache
	if not is_instance_valid(cache):
		return null
	world.add_child(cache)
	cache.global_position = source.global_position
	if not is_instance_valid(cache.inventory) or cache.inventory.get_total_amount() != 0 or not DestructionTransaction.can_destroy(source, cache.inventory):
		world.remove_child(cache)
		cache.free()
		return null
	var ticket := RefCounted.new()
	_c_loss = {"authority": authority, "source": source, "ticket": ticket, "permit": &"begin", "cache": cache}
	if not bool(authority.call("_i2c_c_begin_loss", self, source, cause, ticket, cargo)) or _c_loss.permit != &"":
		_c_loss = {}
		world.remove_child(cache)
		cache.free()
		return null
	var life := world.get_node_or_null("Survival")
	var snapshot: Dictionary = {}
	if life != null and cause == &"combat":
		snapshot = life.rebuild.capture(source,authority._i2c_c_pending_loss.completion)
	if not DestructionTransaction.try_destroy(source, cache.inventory):
		_c_loss.permit = &"abort"
		authority.call("_i2c_c_abort_loss", self, ticket)
		var restored: bool = _c_loss.permit == &"" and _i2c_c_cargo(source) == cargo and cache.inventory.get_total_amount() == 0
		_c_loss = {}
		if restored:
			world.remove_child(cache)
			cache.free()
		else:
			# Preserve any actually transferred cargo; never erase it.
			authority.set("_quarantined", true)
			cache.refresh_display()
		return null
	# Exact real receipt: all source cargo is empty and the new independent
	# cache owns exactly the preflight quantities, after the source was
	# disabled and queued by the existing destruction transaction.
	var after := _i2c_c_cargo(source)
	if not source.is_queued_for_deletion() or source.process_mode != Node.PROCESS_MODE_DISABLED or not after.is_read_only() or not after.is_empty() or cache.inventory.items != cargo:
		authority.set("_quarantined", true)
		_c_loss = {}
		cache.refresh_display()
		return null
	_c_loss.permit = &"finish"
	var proved: bool = bool(authority.call("_i2c_c_finish_loss", self, ticket, source, cache)) and _c_loss.permit == &""
	_c_loss = {}
	cache.refresh_display()
	if not proved:
		authority.set("_quarantined", true)
		return null
	successful_destructions += 1
	if life != null:
		life.recovery.salvage(cache,source)
		life.rebuild.remember(snapshot)
	var interaction := world.get_node_or_null("WorldInteraction")
	if is_instance_valid(interaction) and interaction.get("selected_object") == source:
		interaction.call("_select_object", null)
	var hud := world.get_node_or_null("ProductionDebugHUD") as ProductionDebugHUD
	if is_instance_valid(hud) and hud.selected_building == source:
		hud.clear_selection()
	return cache
