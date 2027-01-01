extends CharacterBody3D

# Only collision-resolved travel has this provenance. Position assignments
# (deployment, relocation, reconstruction) never create a swept path.
signal walked(start: Vector3, finish: Vector3)

@export var speed := 4.0
@export var reach := 1.5
@export var capacity := 8
@export var cycle := 3.0
@export var bend := Vector2(-8.4, 3.5)

const ORE := preload("res://data/items/test_ore.tres")
@onready var ledger: MainConstructionReservationsC5BI2B = $"../ReservationVerification"
@onready var _rig := get_node_or_null("../CameraRig")
@onready var adapter: MainOrdinaryConstructionInteractionC5BI2B = $"../WorldInteraction"
@onready var hub: StaticBody3D = $"../MainHub/BuildingBody"
@onready var deposit: StaticBody3D = $"../TestOreDeposit/CollisionBody"
@onready var source: ResourceNodeRuntime = $"../TestOreDeposit/ResourceNodeRuntime"
@onready var home := Vector2(position.x, position.z)

var carried := 0
var _issued := 0
var progress := 0.0
var _held := false
var _pressed := false
var _pending := -1
var _feedback := ""
var _seconds := 0.0
var _target: ResourceNodeRuntime
var _definition: ResourceNodeDefinition

func _ready() -> void:
	# Make the existing runtime infinite only in this scene.
	source.definition = source.definition.duplicate()
	source.definition.infinite_resource = true
	$"../ConstructionStatus/Panel/Margin/Rows/Generator".focus_mode = Control.FOCUS_NONE
	$OreLabel.top_level = true
	$OreLabel.global_position = deposit.global_position + Vector3.UP * 0.85

func route_clear(point: Vector3, tiles: Vector2i, occupied_site := false) -> bool:
	# Reserve the swept capsule and both approach rays on the P1 walk.
	var size := Vector2(tiles)
	var box := Rect2(Vector2(point.x, point.z) - size / 2, size).grow(0.32)
	var life := get_node_or_null("../Survival")
	if life != null and not occupied_site and life.recovery.blocked(box):
		return false
	var face := Vector2(bend.x, deposit.global_position.z)
	var end := Vector2(hub.global_position.x, home.y)
	return not (box.intersects(Rect2(bend, end - bend).abs(), true) or box.intersects(Rect2(bend, face - bend).abs(), true)
		or box.intersects(Rect2(face, Vector2(deposit.global_position.x - face.x, 0)), true)
		or (not occupied_site and box.has_point(Vector2(global_position.x, global_position.z))))

func operational() -> bool:
	var life := get_node_or_null("../Survival")
	return life == null or not life.down

func available() -> bool:
	if not operational():
		return false
	return not (adapter.placement_mode_active or adapter.demolition_mode_active
		or adapter.blueprint_mode_active or get_viewport().gui_get_focus_owner() != null)

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		_reset_input()

func _reset_input() -> void:
	_held = false
	_pressed = false
	_pending = -1
	progress = 0.0
	_target = null

func _input(event: InputEvent) -> void:
	if event is InputEventKey and not event.pressed:
		if event.physical_keycode == KEY_F:
			_held = false
			progress = 0.0
			_target = null
		elif event.physical_keycode == KEY_G:
			_pressed = false

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo or not available():
		return
	match event.physical_keycode:
		KEY_F:
			_held = true
		KEY_G:
			if not _pressed and _pending < 0 and ledger.stock() != null:
				_pressed = true
				_pending = ledger.stock().get_mutation_revision()
		_:
			return
	get_viewport().set_input_as_handled()

func nearby(body: StaticBody3D) -> bool:
	if not operational() or not is_instance_valid(body) or not body.is_inside_tree() or body.is_queued_for_deletion():
		return false
	var start := global_position + Vector3.UP * 0.4
	var end := body.global_position
	end.y = start.y
	var query := PhysicsRayQueryParameters3D.create(start, end, 6)
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	return hit.get("collider") == body and start.distance_to(hit.position) <= reach

func can_unload() -> bool:
	return available() and nearby(hub) and carried > 0 and carried <= capacity \
		and _issued == carried + ledger._received_ore and _pending == ledger.stock().get_mutation_revision()

func _message(text: String) -> void:
	_feedback = text
	_seconds = 2.0

func unload() -> void:
	if _pending < 0:
		return
	if not nearby(hub):
		_message("Move closer to a clear Hub face")
	elif carried == 0:
		_message("Cargo empty")
	elif not ledger.valid_ledger() or _pending != ledger.stock().get_mutation_revision():
		_message("Hub changed • press G again")
	elif ledger.ore_space() == 0:
		_message("Hub full or space held for returns")
	else:
		var moved := ledger.receive_ore(self, _pending)
		_message("Deposited %d ore" % moved if moved else "Transfer unavailable")
	_pending = -1

func harvest(delta: float) -> void:
	if not _held or not available() or carried >= capacity:
		progress = 0.0
		_target = null
		return
	if not is_instance_valid(source) or not is_instance_valid(deposit) or deposit != get_node_or_null("../TestOreDeposit/CollisionBody") or source.is_queued_for_deletion() or source != get_node_or_null("../TestOreDeposit/ResourceNodeRuntime") or source.definition == null or source.definition.resource_item != ORE or not nearby(deposit):
		progress = 0.0
		_target = null
		_message("Move closer to a clear ore face")
		return
	if _target != source or _definition != source.definition:
		progress = 0.0
		_target = source
		_definition = source.definition
	progress += delta
	if progress + 1e-9 >= cycle:
		var amount := source.extract(1)
		_issued += amount
		carried += amount
		progress = maxf(0.0, progress - cycle)
		if carried == capacity or amount == 0:
			_held = false
			progress = 0.0

func walk(direction: Vector3, delta: float) -> void:
	if not operational() or direction.is_zero_approx():
		return
	look_at(global_position + direction)
	var step := direction.normalized() * speed * delta
	var next := global_position + step
	var ground := PhysicsRayQueryParameters3D.create(next + Vector3.UP, next - Vector3.UP, 1)
	if get_world_3d().direct_space_state.intersect_ray(ground).get("collider") == get_node("../Ground/StaticBody3D"):
		var start := global_position
		move_and_collide(step)
		if global_position != start:
			walked.emit(start, global_position)

func _physics_process(delta: float) -> void:
	_seconds -= delta
	if not available():
		_reset_input()
	else:
		var x := int(Input.is_physical_key_pressed(KEY_RIGHT)) - int(Input.is_physical_key_pressed(KEY_LEFT))
		var z := int(Input.is_physical_key_pressed(KEY_DOWN)) - int(Input.is_physical_key_pressed(KEY_UP))
		walk(_rig.commander_direction() if _rig != null and _rig.has_method("commander_direction") else Vector3(x, 0, z), delta)
		harvest(delta)
		unload()
	var stock := ledger.stock()
	if not is_instance_valid(stock):
		$Display/Readout.text = "Hub unavailable"
		return
	var prompt := "Arrows move • WASD camera • west lane to ore"
	var follow := _rig != null and _rig.has_method("commander_direction")
	if follow:
		prompt = "WASD move • Wheel zoom • B build"
	if not available():
		prompt = "WASD pan • Wheel zoom • B return" if follow and adapter.placement_mode_active else "Exit build mode or UI to interact • west lane protected"
	elif _held and nearby(deposit):
		prompt = "Harvesting  %.1f / %.1f s" % [progress, cycle]
	elif _seconds > 0:
		prompt = _feedback
	elif nearby(deposit):
		prompt = "Hold F to harvest" if carried < capacity else "Cargo full • return to Hub"
	elif nearby(hub):
		prompt = "G  Deposit ore" if carried else ("A west then W north • hold F at ore" if follow else "Arrows west then north • hold F at ore")
	$Display/Readout.text = "ORE  %d/%d   |   HUB  %d ore • %d ingots (%d free)\n%d/40 stored • %d open for ore\n%s" % [
		carried, capacity, stock.get_amount(ORE), stock.get_amount(ledger.INGOT),
		stock.get_unreserved_amount(ledger.INGOT), stock.get_total_amount(), ledger.ore_space(), prompt]
