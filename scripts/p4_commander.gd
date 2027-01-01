extends "res://scripts/p2a_commander.gd"

# One physical stack. The inherited manual harvest owns _issued.
const INGOT := preload("res://data/items/test_ingot.tres")
const LOAD := preload("res://scripts/components/mixed_construction_load.gd")
@onready var authority: MainOrdinaryConstructionAuthorityC5BI2B = $"../OrdinaryConstructionAuthority"
var ingot_cargo := false
var collected_ore := 0
var collected_ingots := 0
var _down := false
var _request: Dictionary = {}
var _waiting: ExtractorComponent

func _cargo_valid() -> bool:
	var life := get_node_or_null("../Survival")
	var used: int = life.repair.spent + life.recovery.dropped_ingots if life != null else 0
	var lost: int = life.recovery.dropped_ore if life != null else 0
	return carried >= 0 and carried <= capacity and capacity == 8 \
		and collected_ingots == ledger.received_ingots + used + (carried if ingot_cargo else 0) \
		and collected_ore + _issued == ledger._received_ore + lost + (0 if ingot_cargo else carried)

func can_unload() -> bool:
	return available() and nearby(hub) and carried > 0 and _cargo_valid() \
		and _pending == ledger.stock().get_mutation_revision()

func unload() -> void:
	if _pending < 0 or not ingot_cargo:
		super.unload()
		return
	var moved := ledger.receive_ingots(self, _pending)
	_pending = -1
	if moved:
		_message("Deposited %d ingots" % moved)
	elif not nearby(hub):
		_message("Move closer to a clear Hub face")
	else:
		_message("Hub full or space protected" if ledger.ore_space() == 0 else "Hub changed • retry G")

func harvest(delta: float) -> void:
	if ingot_cargo:
		if _held:
			_message("Deposit ingots before harvesting")
		_held = false
	super.harvest(delta)

func _clear_request() -> void:
	if is_instance_valid(_waiting) and _waiting.output_stored.is_connected(_on_yield):
		_waiting.output_stored.disconnect(_on_yield)
	_waiting = null
	_request = {}

func _reset_input() -> void:
	super._reset_input()
	_down = false
	_clear_request()

func _input(event: InputEvent) -> void:
	super._input(event)
	if event is InputEventKey and event.physical_keycode == KEY_U and not event.pressed:
		_down = false
		_clear_request()

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or event.physical_keycode != KEY_U:
		super._unhandled_input(event)
		return
	if event.pressed and not event.echo and not _down and available():
		_down = true
		get_viewport().set_input_as_handled()
		_request_output(_nearest(), event.shift_pressed)

# Only committed, living machines in this world can expose their actual
# output inventory. No generic scan through a building's child inventories.
func _output(machine: Node3D) -> InventoryComponent:
	if not is_instance_valid(machine) or machine.is_queued_for_deletion() or machine.get_parent() != get_parent() or not machine.is_inside_tree():
		return null
	if not LOAD.machine_path(machine.scene_file_path) or authority._quarantined or authority._i2c_c_committed_identity(machine).is_empty():
		return null
	if not machine.get_node("BuildingHealthComponent").is_intact() or not nearby(machine.get_node("BuildingBody")):
		return null
	var port := machine.get_node_or_null("OutputPort") as ItemPortComponent
	if port == null or port.is_queued_for_deletion() or port.direction != ItemPortComponent.PortDirection.OUTPUT:
		return null
	var mine := machine.has_node("ExtractorComponent")
	var inventory := machine.get_node_or_null("InventoryComponent" if mine else "OutputInventory") as InventoryComponent
	if inventory == null or inventory.is_queued_for_deletion() or inventory != port.inventory:
		return null
	if mine:
		if machine.get_node("ExtractorComponent").inventory_component != inventory:
			return null
	else:
		var producer := machine.get_node("ProducerComponent") as ProducerComponent
		if producer == null or producer.output_inventory != inventory or producer.input_inventory == inventory:
			return null
	return inventory

func _nearest() -> Node3D:
	var best: Node3D
	var distance := INF
	for node in get_parent().get_children():
		if node is Node3D and LOAD.machine_path(node.scene_file_path):
			var d := global_position.distance_squared_to(node.global_position)
			if d < distance and _output(node) != null:
				distance = d
				best = node
	return best

func _request_output(machine: Node3D, single: bool) -> void:
	if not _down or not _request.is_empty() or not available() or not _cargo_valid():
		return
	var inventory := _output(machine)
	if inventory == null:
		_message("Stand beside a completed machine")
		return
	var extractor := machine.get_node_or_null("ExtractorComponent") as ExtractorComponent
	var item := ORE if extractor != null else INGOT
	if carried >= capacity or (carried > 0 and ingot_cargo != (item == INGOT)):
		_message("Deposit cargo first")
		return
	_held = false
	progress = 0.0
	_request = {"machine": machine, "source": inventory, "revision": inventory.get_mutation_revision(),
		"item": item, "limit": 1 if single else capacity, "carried": carried}
	_request.make_read_only()
	if inventory.get_unreserved_amount(item) > 0:
		_collect(_request)
	elif extractor != null and inventory.get_total_amount() == 0:
		# While physically attending an empty output, the next successful
		# yield can be collected before the belt's next loading attempt.
		_waiting = extractor
		_waiting.output_stored.connect(_on_yield)
		_message("Keep U held for the next ore")
	else:
		_clear_request()
		_message("No available output")

func _on_yield() -> void:
	if is_instance_valid(_waiting) and _waiting.inventory_component == _request.get("source"):
		_collect(_request, true)

func _collect(ticket: Dictionary, yielded := false) -> int:
	if ticket.is_empty() or not is_same(ticket, _request):
		return 0
	_clear_request()
	if not _down or not available() or not _cargo_valid() or carried != ticket.carried or not is_instance_valid(ticket.machine):
		return 0
	var inventory := _output(ticket.machine)
	if inventory == null or inventory != ticket.source or inventory.get_mutation_revision() != ticket.revision + int(yielded):
		_message("Output changed • retry U")
		return 0
	var item: ItemDefinition = ticket.item
	if carried > 0 and ingot_cargo != (item == INGOT):
		return 0
	var amount := mini(ticket.limit, mini(capacity - carried, inventory.get_unreserved_amount(item)))
	if amount <= 0 or not ticket.machine.get_node("OutputPort").can_provide_item(item, amount):
		return 0
	# Synchronous source debit and cargo credit. No await or second owner.
	if not inventory.remove_item(item, amount):
		return 0
	ingot_cargo = item == INGOT
	if ingot_cargo:
		collected_ingots += amount
	else:
		collected_ore += amount
	carried += amount
	_message("Collected %d %s" % [amount, "ingots" if ingot_cargo else "ore"])
	return amount

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if not _request.is_empty() and (not is_instance_valid(_waiting) or _output(_waiting.get_parent()) == null or _held):
		_clear_request()
	var label := $Display/Readout as Label
	label.text = label.text.replace("open for ore", "open for cargo")
	if ingot_cargo:
		label.text = label.text.replace("ORE  ", "INGOTS  ").replace("Deposit ore", "Deposit ingots").replace("Hold F to harvest", "Deposit ingots first")
	if available() and not _held and _seconds <= 0.0:
		var machine := _nearest()
		if machine != null:
			var item := ORE if machine.has_node("ExtractorComponent") else INGOT
			var qty := _output(machine).get_unreserved_amount(item)
			label.text += "\nU collect • Shift+U one • %d %s ready" % [qty, "ore" if item == ORE else "ingots"]
