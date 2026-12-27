extends Node

const DURATION := 6.0
const DEMAND := 1
@onready var actor: CharacterBody3D = $"../Commander"
@onready var hub: PrototypePowerStructure = $"../MainHub"
@onready var stock: InventoryComponent = $"../MainHub/InventoryComponent"
@onready var ledger: MainConstructionReservationsC5BI2B = $"../ReservationVerification"
@onready var allocator: PrototypeConstructionPowerAllocator = $"../PowerAllocator"
@onready var authority: MainOrdinaryConstructionAuthorityC5BI2B = $"../OrdinaryConstructionAuthority"
@onready var label: Label = $"../Commander/Display/Craft"

var batch: RefCounted
var elapsed := 0.0
var grant := 0
var tick_grant := 0
var _request := -1
var _down := false
var _last_frame := -1
var _notice := ""
var _notice_time := 0.0

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.physical_keycode == KEY_C and not event.pressed:
		_down = false

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	if event.physical_keycode == KEY_V and (batch != null or _request >= 0):
		_cancel("Cancelled • ore released")
	elif event.physical_keycode == KEY_C and actor.available():
		if not _down and batch == null and _request < 0:
			_request = stock.get_mutation_revision()
		_down = true
	else:
		return
	get_viewport().set_input_as_handled()

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		_down = false
		if batch != null or _request >= 0:
			_cancel("Focus lost • batch cancelled")

func _exit_tree() -> void:
	if is_instance_valid(stock) and batch != null:
		stock.release_batch(batch)

func _attended() -> bool:
	return is_instance_valid(actor) and actor.is_inside_tree() and not actor.is_queued_for_deletion() \
		and is_instance_valid(hub) and hub.is_inside_tree() and not hub.is_queued_for_deletion() \
		and hub.get_health().is_intact() and hub.service_enabled and actor.nearby(actor.hub)

func _valid() -> bool:
	return is_instance_valid(stock) and ledger.stock() == stock and authority.u1b_context() \
		and not authority._quarantined and ledger.valid_ledger()

func starting(token: RefCounted) -> bool:
	return token == batch and _request >= 0 and actor.available() and _attended() and _valid()

func _power() -> int:
	# The sole secondary consumer takes only the residual after the
	# allocator has served construction, as in Hub charging.
	if not is_instance_valid(allocator) or allocator.spare_generation_for(hub.get_power_node()) < DEMAND:
		return 0
	return DEMAND

func ready_to_commit(token: RefCounted) -> bool:
	return batch == token and token != null and elapsed >= DURATION and grant == DEMAND \
		and _attended() and _valid() and _power() == DEMAND \
		and (get_parent().scene_file_path not in ["res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] or (_last_frame == Engine.get_physics_frames() and tick_grant == DEMAND))

func _cancel(reason: String) -> void:
	if batch != null and is_instance_valid(stock):
		stock.release_batch(batch)
	batch = null
	_request = -1
	elapsed = 0.0
	grant = 0
	_notice = reason
	_notice_time = 2.5

func _begin() -> void:
	if not _attended() or not actor.available():
		_cancel("Stand beside a clear Hub face")
	elif not _valid() or stock.get_mutation_revision() != _request:
		_cancel("Hub changed • retry with C")
	elif stock.get_unreserved_amount(ledger.ORE) < 2:
		var full := "Hub full • spend ingots to free space" if ledger.ore_space() == 0 else "Deposit ore with G"
		_cancel("Need 2 free Hub ore • " + full)
	else:
		batch = RefCounted.new()
		if not stock.begin_batch(batch, _request):
			_cancel("Reservation unavailable")
		_request = -1

func _physics_process(delta: float) -> void:
	var frame := Engine.get_physics_frames()
	if frame == _last_frame:
		return
	_last_frame = frame
	tick_grant = 0
	_notice_time -= delta
	if _request >= 0:
		_begin()
	if batch != null:
		if not _attended():
			_cancel("Out of reach • batch cancelled")
		elif not _valid() or stock._batch != batch or stock.get_reserved_amount(ledger.ORE) < 2:
			_cancel("Hub changed • batch cancelled")
		else:
			grant = _power()
			tick_grant = grant
			if grant == DEMAND:
				elapsed += delta
				if elapsed + 1e-9 >= DURATION:
					elapsed = DURATION
					if ledger.finish_batch(self, batch, stock.get_mutation_revision()):
						_cancel("Complete • 2 ore → 1 ingot")
					else:
						_cancel("Hub changed • batch cancelled")
	_display()

func _display() -> void:
	if not is_instance_valid(stock) or not is_instance_valid(label):
		return
	if batch != null:
		var state := "Stay nearby" if grant else "Paused • turn generator ON or restore spare power"
		label.text = "2 ore reserved  •  %.1f / 6 s  •  Power %d/1  •  V cancel\n%s" % [elapsed, grant, state]
	elif _notice_time > 0:
		label.text = _notice
	elif _attended():
		label.text = "C  Craft 2 ore → 1 ingot  •  6 s  •  1 power\n%d unreserved Hub ore" % stock.get_unreserved_amount(ledger.ORE)
	else:
		label.text = ""
