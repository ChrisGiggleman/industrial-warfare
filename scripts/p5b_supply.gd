extends Node

const AMMO := preload("res://data/items/prototype_ammunition.tres")
const SILO := preload("res://scenes/buildings/ammo_silo.tscn")
const INVENTORY := preload("res://scripts/components/inventory_component.gd")
@export var radius := 6.0
@onready var authority := $"../OrdinaryConstructionAuthority"
@onready var status := $"../Commander/Display/SupplyStatus" as Label
var probe: Node3D
var receiver: InventoryComponent
var _requests := {}
var _feedback := ""

func _ready() -> void:
	# The only current consumer is a finite, isolated developer receiver.
	if $"../ConstructionPlans".radius() == 12.0:
		probe = Node3D.new()
		probe.name = "TestReceiver"
		add_child(probe)
		receiver = InventoryComponent.new()
		receiver.max_capacity = 64
		probe.add_child(receiver)

func _live(node: Node) -> bool:
	return is_instance_valid(node) and node.is_inside_tree() and not node.is_queued_for_deletion()

func _stock(source: Node3D) -> InventoryComponent:
	if not _live(source) or source.scene_file_path != SILO.resource_path or source.is_in_group("construction_preview"):
		return null
	var health := source.get_node_or_null("BuildingHealthComponent") as BuildingHealthComponent
	var bin := source.get_node_or_null("InventoryComponent") as InventoryComponent
	if not _live(health) or not health.is_intact() or not _live(bin) or bin.get_script() != INVENTORY:
		return null
	var receipt: Dictionary = authority._i2c_c_committed_identity(source)
	if receipt.is_empty() or not receipt.job.has_meta(&"silo_order"):
		return null
	return bin

func candidates(point: Vector3) -> Array[Dictionary]:
	var choices: Array[Dictionary] = []
	if not point.is_finite():
		return choices
	for child in get_parent().get_children():
		if not child is Node3D or child.scene_file_path != SILO.resource_path:
			continue
		var stock := _stock(child)
		if stock == null or stock.get_unreserved_amount(AMMO) <= 0:
			continue
		var delta: Vector3 = child.global_position - point
		var distance := Vector2(delta.x, delta.z).length_squared()
		if distance <= radius * radius:
			var receipt: Dictionary = authority._i2c_c_committed_identity(child)
			choices.append({"source": child, "distance": distance, "order": receipt.job.get_meta(&"silo_order")})
	choices.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return a.order < b.order if a.distance == b.distance else a.distance < b.distance)
	return choices

func _eligible(consumer: Node3D, destination: InventoryComponent) -> bool:
	if get_parent().scene_file_path == "res://scenes/core/main_gameplay_p5c.tscn" and _live(consumer) and _live(destination) and consumer != probe:
		return $"../Defense".refilling(consumer, destination)
	return _live(consumer) and _live(destination) and consumer == probe and consumer.get_parent() == self \
		and destination == receiver and destination.get_parent() == consumer and destination.get_script() == INVENTORY

# No stock is held. Tickets expire on the next physics frame. Recheck the
# original receiver, its position and revision, then select from live stock.
func request(consumer: Node3D, destination: InventoryComponent, amount: int, allow_partial := true) -> RefCounted:
	if not _eligible(consumer, destination) or amount <= 0 or (consumer != probe and amount != 1):
		return null
	var ticket := RefCounted.new()
	_requests[ticket] = {"frame": Engine.get_physics_frames(), "point": consumer.global_position,
		"revision": destination.get_mutation_revision(), "amount": amount, "partial": allow_partial,
		"consumer": weakref(consumer), "destination": weakref(destination)}
	return ticket

func redeem(ticket: RefCounted) -> Dictionary:
	var stale := {"status": &"stale", "moved": 0}
	if not _requests.has(ticket):
		return stale
	var intent: Dictionary = _requests[ticket]
	_requests.erase(ticket)
	var consumer: Node3D = intent.consumer.get_ref()
	var destination: InventoryComponent = intent.destination.get_ref()
	if intent.frame != Engine.get_physics_frames() or not _eligible(consumer, destination) or consumer.global_position != intent.point or destination.get_mutation_revision() != intent.revision:
		return stale
	# Exact InventoryComponent endpoints, synchronous transfer with no signal
	# or await. One source per request, even when only part fits.
	for choice in candidates(intent.point):
		var stock := _stock(choice.source)
		if stock != null:
			if not intent.partial and (stock.get_unreserved_amount(AMMO) < intent.amount or destination.get_available_space() < intent.amount):
				continue
			var moved := stock.transfer_to(destination, AMMO, intent.amount)
			if moved > 0:
				return {"status": &"supplied", "moved": moved, "order": choice.order}
	return {"status": &"unavailable", "moved": 0}

func _cursor() -> Variant:
	var camera := get_viewport().get_camera_3d()
	if camera == null:
		return null
	var at := get_viewport().get_mouse_position()
	return Plane(Vector3.UP, 0).intersects_ray(camera.project_ray_origin(at), camera.project_ray_normal(at))

func _unhandled_input(event: InputEvent) -> void:
	if not _eligible(probe, receiver) or not event is InputEventKey or not event.pressed or event.echo or event.physical_keycode != KEY_J:
		return
	var point = _cursor()
	if point != null:
		probe.global_position = point
		var result := redeem(request(probe, receiver, 1))
		_feedback = "From #%d" % result.order if result.moved else "Unavailable"
		get_viewport().set_input_as_handled()

func _physics_process(_delta: float) -> void:
	for ticket in _requests.keys():
		if _requests[ticket].frame != Engine.get_physics_frames():
			_requests.erase(ticket)
	for child in get_parent().get_children():
		if child is Node3D and child.scene_file_path == SILO.resource_path:
			var bin := _stock(child)
			if bin != null:
				var receipt: Dictionary = authority._i2c_c_committed_identity(child)
				child.get_node("Stock").text = "#%d  %d/%d" % [receipt.job.get_meta(&"silo_order"), bin.get_amount(AMMO), bin.max_capacity]
	status.text = "9  Ammo Silo • Blueprint • supply radius %.1f" % radius
	var point = _cursor()
	if point != null:
		var choices := candidates(point)
		status.text += " • " + ("No supply" if choices.is_empty() else "Nearest #%d (%d stocked)" % [choices[0].order, choices.size()])
	if _eligible(probe, receiver):
		status.text += "\nJ  Test one round here • Receiver %d/%d   %s" % [receiver.get_amount(AMMO), receiver.max_capacity, _feedback]
