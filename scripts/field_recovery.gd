extends Node
## Only real transaction receipts and this body's defeat enter this registry.
const CACHE := preload("res://scenes/logistics/world_salvage_cache.tscn")
const AMMO := preload("res://data/items/prototype_ammunition.tres")
@onready var life := get_parent()
@onready var actor: CharacterBody3D = $"../../Commander"
@onready var supply: Node = $"../../RegionalSupply"
var chests := {}
var dropped_ore := 0
var dropped_ingots := 0
var rounds := 0
var target: WorldSalvageCache
var left := 0.0
var revision := -1
var limit := 0
var attempts := 0
var longest := 0

func register(cache: WorldSalvageCache, owner_id: int, tool: bool) -> void:
	cache.get_node("SelectableBody").collision_layer = 0
	cache.remove_from_group("selectable")
	chests[cache] = {"id":owner_id,"tool":tool,"at":cache.global_position,"bin":cache.inventory}
	refresh(cache)

func refresh(cache: WorldSalvageCache) -> void:
	var entry: Dictionary = chests[cache]
	if cache.can_clear_safely() and not entry.tool:
		chests.erase(cache)
		cache.queue_free()
		return
	var title := "Field pack" if entry.id < 0 else "Wreck"
	cache.status_label.text = "%s · Z collect\n%d cargo%s" % [title,cache.inventory.get_total_amount()," + welder" if entry.tool else ""]

func salvage(cache: WorldSalvageCache, source: Node3D) -> void:
	var id := source.get_instance_id()
	var receipt: Dictionary = actor.authority._i2c_c_losses.get(id,{})
	if not receipt.is_empty() and receipt.cache_id == cache.get_instance_id() and receipt.cache.get_ref() == cache and not chests.has(cache):
		register(cache,id,false)

func drop_pack() -> void:
	if actor.carried == 0 and rounds == 0 and life.pack.is_empty():
		return
	var cache := CACHE.instantiate() as WorldSalvageCache
	life.world.add_child(cache)
	cache.global_position = actor.global_position
	if actor.carried > 0:
		var qty: int = cache.inventory.add_item(actor.INGOT if actor.ingot_cargo else actor.ORE,actor.carried)
		if actor.ingot_cargo:
			dropped_ingots += qty
		else:
			dropped_ore += qty
		actor.carried -= qty
		if not actor.carried:
			actor.ingot_cargo = false
	if rounds:
		rounds -= cache.inventory.add_item(AMMO,rounds)
	var tool: bool = life.pack.erase(life.TOOL)
	register(cache,-life.defeats,tool)

func reachable(cache: WorldSalvageCache) -> bool:
	if not actor.available() or not is_instance_valid(cache) or not chests.has(cache) or cache.is_queued_for_deletion() or cache.get_parent() != life.world:
		return false
	var entry: Dictionary = chests[cache]
	if entry.bin != cache.inventory or cache.global_position != entry.at or actor.global_position.distance_to(entry.at) > actor.reach:
		return false
	var ray := PhysicsRayQueryParameters3D.create(actor.global_position+Vector3.UP*0.45,entry.at+Vector3.UP*0.45,6,[actor.get_rid()])
	return actor.get_world_3d().direct_space_state.intersect_ray(ray).is_empty()

func blocked(box: Rect2) -> bool:
	for entry in chests.values():
		if box.has_point(Vector2(entry.at.x,entry.at.z)):
			return true
	return false

func room(item: ItemDefinition) -> int:
	if item == AMMO:
		return 8-rounds
	if item not in [actor.ORE,actor.INGOT] or (actor.carried > 0 and actor.ingot_cargo != (item == actor.INGOT)):
		return 0
	return actor.capacity-actor.carried

func fits(cache: WorldSalvageCache) -> bool:
	if chests[cache].tool and not life.installed.has(life.SLOT) and not life.pack.has(life.TOOL):
		return true
	for item in cache.inventory.items:
		if room(item) > 0:
			return true
	return false

func request(cache: WorldSalvageCache, single := false) -> bool:
	if is_instance_valid(target) or not reachable(cache) or not fits(cache) or not actor._cargo_valid():
		return false
	target = cache
	revision = cache.inventory.get_mutation_revision()
	left = 0.6
	limit = 1 if single else 8
	return true

func cancel() -> void:
	target = null
	left = 0

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		cancel()

func _physics_process(delta: float) -> void:
	if target == null:
		return
	if not reachable(target) or revision != target.inventory.get_mutation_revision() or not actor._cargo_valid():
		cancel()
		return
	left -= delta
	if left > 0:
		return
	var cache := target
	cancel()
	var start := Time.get_ticks_usec()
	attempts += 1
	var entry: Dictionary = chests[cache]
	if entry.tool and not life.installed.has(life.SLOT) and not life.pack.has(life.TOOL):
		entry.tool = false
		life.pack[life.TOOL] = true
		limit -= 1
	for item in cache.inventory.items.keys():
		var qty := mini(limit,mini(room(item),cache.inventory.get_unreserved_amount(item)))
		if qty <= 0 or not cache.inventory.remove_item(item,qty):
			continue
		limit -= qty
		if item == AMMO:
			rounds += qty
			continue
		actor.carried += qty
		actor.ingot_cargo = item == actor.INGOT
		if actor.ingot_cargo:
			actor.collected_ingots += qty
		else:
			actor.collected_ore += qty
	refresh(cache)
	longest = maxi(longest,Time.get_ticks_usec()-start)

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or event.physical_keycode != KEY_Z or not event.pressed or event.echo or not actor.available():
		return
	get_viewport().set_input_as_handled()
	if is_instance_valid(target):
		cancel()
		return
	var nearest: WorldSalvageCache
	for cache in chests:
		if reachable(cache) and fits(cache) and (nearest == null or actor.position.distance_to(cache.position) < actor.position.distance_to(nearest.position)):
			nearest = cache
	if request(nearest,event.shift_pressed):
		actor._message("Collecting · Z cancel")
		return
	if rounds:
		for child in life.world.get_children():
			if child is Node3D:
				var bin: InventoryComponent = supply._stock(child)
				if bin != null and actor.nearby(child.get_node("BuildingBody")):
					rounds -= bin.add_item(AMMO,rounds)
					return
	actor._message("Stand near compatible cargo with space")
