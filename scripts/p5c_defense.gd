extends Node

const AMMO := preload("res://data/items/prototype_ammunition.tres")
const GUN := preload("res://scenes/buildings/regional_turret.tscn")
const HOSTILE := preload("res://scenes/enemies/prototype_moving_zombie.tscn")
@export var attack_radius := 7.0
@export var damage := 10
@export var interval := 1.0
@export var refill_interval := 1.0
@onready var authority := $"../OrdinaryConstructionAuthority"
@onready var supply := $"../RegionalSupply"
@onready var allocator := $"../PowerAllocator"
@onready var status := $"../Commander/Display/DefenseStatus" as Label
var shots := 0
var draws := 0
var kills := 0
var attempts := 0
var grants := 0
var _frame := -1
var _loading: Node3D
var _last_draw := 0
var _last_shot := 0
var released: Node3D

func _live(node: Node) -> bool:
	return is_instance_valid(node) and node.is_inside_tree() and not node.is_queued_for_deletion()

func _valid(gun: Node3D) -> bool:
	if not _live(gun) or gun.scene_file_path != GUN.resource_path or gun.is_in_group("construction_preview"):
		return false
	var health := gun.get_node_or_null("BuildingHealthComponent") as BuildingHealthComponent
	return _live(health) and health.is_intact() and not authority._i2c_c_committed_identity(gun).is_empty()

func refilling(gun: Node3D, magazine: InventoryComponent) -> bool:
	return gun == _loading and _frame == Engine.get_physics_frames() and Engine.is_in_physics_frame() and _valid(gun) and gun.get_node("AmmunitionInventory") == magazine

func _clear(gun: Node3D, target: Node3D) -> bool:
	var space := gun.get_world_3d().direct_space_state
	var eye := Vector3.UP * 0.65
	var ray := PhysicsRayQueryParameters3D.create(gun.global_position + eye, target.global_position + eye, 7)
	var skip: Array[RID] = []
	# Trace again past friendly bodies. Solid terrain, including the reference
	# cube, blocks direct fire. Enemy roots use health rather than colliders.
	while true:
		ray.exclude = skip
		var hit := space.intersect_ray(ray)
		if hit.is_empty():
			return true
		var body: Node = hit.collider
		var root := body
		while root != null and root.get_parent() != get_parent():
			root = root.get_parent()
		if root == target:
			return true
		if root == null or not (root.is_in_group("player_built") or root is ConstructionSite or root == $"../MainHub" or root == $"../Commander"):
			return false
		skip.append(hit.rid)
	return false

func target_for(gun: Node3D) -> Node3D:
	var best: Node3D
	var limit := attack_radius * attack_radius
	for enemy in get_tree().get_nodes_in_group("hostile_targets"):
		if not enemy is Node3D or not _live(enemy) or enemy.get_parent() != get_parent() or not enemy.can_process():
			continue
		var health := enemy.get_node_or_null("HealthComponent") as CombatHealthComponent
		if not _live(health) or not health.is_alive():
			continue
		var offset: Vector3 = enemy.global_position - gun.global_position
		var distance := Vector2(offset.x, offset.z).length_squared()
		if distance > limit or (distance == limit and best != null and enemy.get_instance_id() >= best.get_instance_id()):
			continue
		if _clear(gun, enemy):
			best = enemy
			limit = distance
	return best

# Stable lifetime IDs with separate round-robin cursors for ammo and power.
func _order(guns: Array[Node3D], previous: int) -> Array[Node3D]:
	var result := guns.duplicate()
	result.sort_custom(func(a: Node3D, b: Node3D) -> bool:
		var x := a.get_instance_id()
		var y := b.get_instance_id()
		return x < y if (x > previous) == (y > previous) else x > previous)
	return result

func _reload(gun: Node3D, delta: float) -> void:
	var mag := gun.get_node("AmmunitionInventory") as InventoryComponent
	var delay := maxf(0.0, float(gun.get_meta(&"next_draw", 0.0)) - delta)
	gun.set_meta(&"next_draw", delay)
	if delay > 0.000001 or mag.is_full():
		return
	gun.set_meta(&"next_draw", refill_interval)
	_loading = gun
	attempts += 1
	var receipt: Dictionary = supply.redeem(supply.request(gun, mag, 1, false))
	_loading = null
	if receipt.moved == 1:
		draws += 1
		_last_draw = gun.get_instance_id()
		gun.set_meta(&"supplier", receipt.order)

func _engage(gun: Node3D, source: ConstructionPowerNetworkNode, delta: float) -> String:
	var wait := maxf(0.0, float(gun.get_meta(&"cooldown", 0.0)) - delta)
	gun.set_meta(&"cooldown", wait)
	var mag := gun.get_node("AmmunitionInventory") as InventoryComponent
	if mag.get_unreserved_amount(AMMO) < 1:
		return "Empty"
	if wait > 0.000001:
		return "Cooling"
	var target := target_for(gun)
	if target == null:
		return "Ready"
	if (not source.source_online and not get_parent().has_node("Distribution")) or not allocator.industrial_coverage(source, gun, Vector2i.ONE):
		return "No power"
	# All preconditions are synchronous. The allocator holds the full charge
	# before the exact inventory debit. No render loop or independent firing API.
	if not allocator.grant_shot(self,gun):
		return "Power wait"
	if not mag.remove_item(AMMO, 1):
		authority._quarantined = true
		return "Inventory fault"
	grants += 2
	shots += 1
	_last_shot = gun.get_instance_id()
	gun.set_meta(&"cooldown", interval)
	gun.set_meta(&"shots", int(gun.get_meta(&"shots", 0)) + 1)
	var barrel := gun.get_node("BarrelMesh") as MeshInstance3D
	var aim := target.global_position - gun.global_position
	aim.y = 0
	if aim.length_squared() > 0.000001:
		barrel.global_position = gun.global_position + Vector3.UP * 1.05 + aim.normalized() * 0.36
		barrel.global_basis = Basis.looking_at(aim, Vector3.UP)
	var health := target.get_node("HealthComponent") as CombatHealthComponent
	health.take_damage(damage)
	if not health.is_alive():
		kills += 1
	return "Fired"

func settle(caller: Node, source: ConstructionPowerNetworkNode, delta: float) -> void:
	var frame := Engine.get_physics_frames()
	if not Engine.is_in_physics_frame() or caller != allocator or not allocator._shots_open or _frame == frame or source != $"../MainHub".get_power_node():
		return
	_frame = frame
	grants = 0
	var guns: Array[Node3D] = []
	for node in get_parent().get_children():
		if node is Node3D and _valid(node):
			guns.append(node)
	for gun in _order(guns, _last_draw):
		_reload(gun, delta)
	for gun in _order(guns, _last_shot):
		if not _valid(gun):
			continue
		var state := _engage(gun, source, delta)
		gun.get_node("State").text = "%d/4 • %s" % [gun.get_node("AmmunitionInventory").get_amount(AMMO), state]
	status.text = "0  Turret • Range 7 • Fire %d • Shots %d • Kills %d" % [grants, shots, kills]
	if _controlled():
		status.text += " • Y  Release zombie"

func _controlled() -> bool:
	return get_parent().scene_file_path == "res://scenes/core/main_gameplay_p5c.tscn" and $"../ConstructionPlans".radius() == 12.0

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo or event.physical_keycode != KEY_Y or not _controlled():
		return
	if _live(released):
		if released.get_node("HealthComponent").is_alive():
			return
		released.queue_free()
	released = HOSTILE.instantiate()
	released.position = $"../PrototypeMovingZombie".position
	get_parent().add_child(released)
	get_viewport().set_input_as_handled()
