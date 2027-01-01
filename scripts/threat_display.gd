extends CanvasLayer
## Read-only presentation of the current world's OP-C response and OP-D sensor.
## Timers here only sample the UI. The owner alone advances preparation.
const OWNER := preload("res://scripts/opening_progression.gd")
const WATCH := preload("res://scripts/exploration_watch.gd")
const RESPONSE := preload("res://scripts/organized_response.gd")
const CALM := Color("88e7d1")
const CAUTION := Color("ffd182")
const DANGER := Color("ff9885")
@onready var response: RESPONSE = $"../OrganizedResponse"
@onready var watch: WATCH = $"../Exploration"
@onready var owner_state: OWNER = response.progression
@onready var phase: Label = $Card/Phase
@onready var nearby: Label = $Card/Local
@onready var remaining: Label = $Card/Remaining
@onready var details: Label = $Details
@onready var production: ProductionDebugHUD = $"../ProductionDebugHUD"
var _debug_left := 0.0
var _last_seconds := -1
var changes := 0

func _ready() -> void:
	process_mode = PROCESS_MODE_PAUSABLE
	process_physics_priority = 50
	# The inherited production inspector shares the construction panel's
	# top-right corner. Give selection its own column in this candidate.
	var panel := production.get_node("InfoPanel") as Control
	panel.set_anchors_preset(Control.PRESET_TOP_LEFT)
	panel.grow_horizontal = Control.GROW_DIRECTION_END
	panel.position = Vector2(20,20)
	panel.size.x = 490
	production.info_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	watch._label.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	watch._label.offset_left = 20
	watch._label.offset_right = 610
	watch._label.offset_top = -224
	watch._label.offset_bottom = -162
	watch._label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	watch._label.hide()
	_refresh()

func _input(event: InputEvent) -> void:
	if OS.is_debug_build() and event is InputEventKey and event.pressed and not event.echo \
			and (event.keycode == KEY_F3 or event.physical_keycode == KEY_F3):
		details.visible = not details.visible
		watch._label.visible = details.visible
		watch._refresh = 0.0
		_debug_left = 0.0
		get_viewport().set_input_as_handled()

func _line(label: Label, message: String, color: Color) -> void:
	if label.text != message:
		label.text = message
		changes += 1
	if label.modulate != color:
		label.modulate = color

func _local() -> void:
	if not watch.is_physics_processing() or not watch._tracking:
		_line(nearby, "Local  /  Awareness unavailable", CAUTION)
	elif watch.inside(WATCH._xz(watch.commander.global_position)):
		_line(nearby, "Local  /  Inside hostile territory", DANGER)
	elif watch.sight == "Confirmed":
		_line(nearby, "Local  /  Detected by a hostile", DANGER)
	elif watch.sight == "Visible":
		_line(nearby, "Local  /  In sight — break contact", CAUTION)
	elif watch.sight == "Obstructed":
		_line(nearby, "Local  /  Hostile nearby · in cover", CAUTION)
	elif watch._observer_alive() and watch.commander.global_position.distance_squared_to(
			watch.observer.global_position) <= pow(watch.radius + 1.0, 2):
		_line(nearby, "Local  /  Hostile nearby", CAUTION)
	else:
		_line(nearby, "Local  /  No nearby contact", Color("cad9e4"))

func _active() -> void:
	var enemy := response.released
	if response.unavailable or response.release_count == 0:
		_line(phase, "Organized response unavailable", CAUTION)
	elif not is_instance_valid(enemy) or enemy.is_queued_for_deletion() or not enemy.is_inside_tree():
		_line(phase, "Organized contact lost", CAUTION)
	elif not enemy.get_node("HealthComponent").is_alive():
		_line(phase, "Organized attacker defeated", CALM)
	elif enemy.get_node("MeleeComponent").attack_status in ["Hit","Cooldown"]:
		_line(phase, "Under attack · defend structures", DANGER)
	elif enemy.get_node("MovementComponent").movement_status == "Approaching":
		_line(phase, "Organized attack approaching", DANGER)
	else:
		_line(phase, "Organized hostile deployed", CAUTION)

func _refresh() -> void:
	var selected := is_instance_valid(production.selected_building)
	if production.visible != selected:
		production.visible = selected
	var state := owner_state.snapshot()
	_local()
	var seconds := -1
	match state.phase:
		OWNER.Phase.WAITING:
			_line(phase, "Organized activity low", CALM)
		OWNER.Phase.PREPARING:
			seconds = maxi(0, ceili(state.deadline - state.time))
			_line(phase, "Organized response in", DANGER if seconds <= 15 else CAUTION)
		OWNER.Phase.ACTIVE:
			_active()
	if seconds != _last_seconds:
		_last_seconds = seconds
		_line(remaining, "%02d:%02d" % [floori(seconds / 60.0), seconds % 60] if seconds >= 0 else "",
				DANGER if seconds <= 15 else CAUTION)
	if details.visible and _debug_left <= 0:
		_debug_left = 0.1
		details.text = response.status_text() + "\nIngots %d   ·   Machines %d   ·   Deliveries %d" % [
			state.ingots, state.current, state.deliveries]

func _physics_process(delta: float) -> void:
	_debug_left -= delta
	_refresh()
