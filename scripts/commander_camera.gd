extends "res://scripts/camera_controller.gd"

# Provisional PC01–11 tuning. These are view constraints only.
@export var follow_rate := 14.0
@export var pan_speed := 13.0
@export var tether := 13.5
@export var follow_limits := Vector2(8, 20)
@export var build_limits := Vector2(10, 28)
@export var follow_distance := 14.0
@export var build_distance := 18.0
@export var return_seconds := 0.32
@export var warning_seconds := 2.5
@export var exit_on_damage := false

const ACTIONS := [&"move_left", &"move_right", &"move_forward", &"move_backward"]
const ARROWS := [KEY_LEFT, KEY_RIGHT, KEY_UP, KEY_DOWN]
@onready var actor: CharacterBody3D = $"../Commander"
@onready var adapter: Node = $"../WorldInteraction"
@onready var warning: Label = $"../Commander/Display/DamageWarning"
var building := false
var _blocked := {}
var _return_left := 0.0
var _offset := Vector3.ZERO
var _health: CombatHealthComponent
var _seen := 0
var _warning_left := 0.0

func _ready() -> void:
	process_priority = -20
	global_position = actor.global_position
	_apply_distance(follow_distance)
	# No health is added to the commander. Only observe its own component.
	actor.child_entered_tree.connect(_watch)
	actor.child_exiting_tree.connect(_forget)
	for child in actor.get_children():
		_watch(child)

func _watch(child: Node) -> void:
	if child is CombatHealthComponent and child.name == &"HealthComponent":
		_health = child
		_seen = _health.total_damage_taken

func _forget(child: Node) -> void:
	if child == _health:
		_health = null

func _check_damage(delta: float) -> void:
	_warning_left = maxf(0, _warning_left - delta)
	if is_instance_valid(_health) and _health.total_damage_taken != _seen:
		var lost := _health.total_damage_taken - _seen
		_seen = _health.total_damage_taken
		if lost > 0:
			_warning_left = warning_seconds
			warning.text = "COMMANDER HIT   −%d" % lost
			if exit_on_damage and adapter.placement_mode_active:
				adapter._toggle_placement_mode()
	warning.visible = _warning_left > 0

func _latch_held() -> void:
	_blocked.clear()
	for action in ACTIONS:
		if Input.is_action_pressed(action):
			_blocked[action] = true
	for key in ARROWS:
		if Input.is_physical_key_pressed(key):
			_blocked[key] = true

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		_latch_held()

func _input(event: InputEvent) -> void:
	if event is InputEventKey and not event.pressed:
		_blocked.erase(event.physical_keycode)
		for action in ACTIONS:
			if event.is_action_released(action):
				_blocked.erase(action)

func set_build_mode(active: bool) -> void:
	if active == building:
		return
	building = active
	_latch_held()
	actor._reset_input()
	_offset = (global_position - actor.global_position).limit_length(tether)
	_return_left = 0.0 if active else return_seconds
	if active:
		_apply_distance(build_distance)

func _axis(index: int) -> float:
	var action: StringName = ACTIONS[index]
	var key: int = ARROWS[index]
	if not Input.is_action_pressed(action):
		_blocked.erase(action)
	if not Input.is_physical_key_pressed(key):
		_blocked.erase(key)
	if not building and not _blocked.has(key) and Input.is_physical_key_pressed(key):
		return 1.0
	return 0.0 if _blocked.has(action) else Input.get_action_strength(action)

func _direction() -> Vector3:
	var right := camera.global_basis.x
	right.y = 0
	right = right.normalized()
	var forward := Vector3.UP.cross(right)
	return (right * (_axis(1) - _axis(0)) + forward * (_axis(2) - _axis(3))).limit_length()

func commander_direction() -> Vector3:
	return Vector3.ZERO if building or adapter.placement_mode_active else _direction()

func _apply_distance(distance: float) -> void:
	camera.position = camera.position.normalized() * distance

func _zoom_camera(amount: float) -> void:
	if building:
		build_distance = clampf(build_distance + amount, build_limits.x, build_limits.y)
		_apply_distance(build_distance)
	else:
		follow_distance = clampf(follow_distance + amount, follow_limits.x, follow_limits.y)
		_apply_distance(follow_distance)

func _process(delta: float) -> void:
	set_build_mode(adapter.placement_mode_active)
	_check_damage(delta)
	var center := actor.global_position
	if building:
		# Keep external rig translations in the same frame of reference as
		# the cursor ray. Clamp the actual displacement, including such moves.
		_offset = global_position - center
		if get_viewport().gui_get_focus_owner() == null and not adapter.build_hud.is_catalog_open():
			_offset += _direction() * pan_speed * delta
		_offset.y = 0
		_offset = _offset.limit_length(tether)
		global_position = center + _offset
	elif _return_left > 0:
		_return_left = maxf(0, _return_left - delta)
		var weight := smoothstep(0, return_seconds, _return_left)
		global_position = center + _offset * weight
		_apply_distance(lerpf(follow_distance, clampf(build_distance, follow_limits.x, follow_limits.y), weight))
	else:
		global_position = global_position.lerp(center, 1.0 - exp(-follow_rate * delta))
