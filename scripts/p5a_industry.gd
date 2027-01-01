extends Node

const WORLD := "res://scenes/core/main_gameplay_p5a.tscn"
const SMELT := preload("res://data/recipes/test_smelting.tres")
const PRESS := preload("res://data/recipes/prototype_ammunition_press.tres")
@onready var authority: MainOrdinaryConstructionAuthorityC5BI2B = $"../OrdinaryConstructionAuthority"
@onready var allocator: PrototypeConstructionPowerAllocator = $"../PowerAllocator"
@onready var hub: PrototypePowerStructure = $"../MainHub"
@onready var craft = $"../HubCraft"
@onready var label: Label = $"../Commander/Display/Grid"
var budget := {}
var _active: Node
var _revision: Array
var _stepped := false
var _committing := false

func _valid(node: Node) -> bool:
	return is_instance_valid(node) and node.is_inside_tree() and not node.is_queued_for_deletion()

func _bound() -> bool:
	return get_parent().scene_file_path in [WORLD, "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] and get_parent().get_node_or_null("Industry") == self \
		and _valid(authority) and authority.u1b_context() and not authority._quarantined \
		and _valid(hub) and hub == authority._c2_hub() and _valid(allocator) and allocator == authority._a_allocator() \
		and _valid(craft) and craft == get_parent().get_node_or_null("HubCraft") and craft.allocator == allocator

func _machine(building: Node3D) -> Node:
	if not _valid(building) or building.get_parent() != get_parent() or authority._i2c_c_committed_identity(building).is_empty():
		return null
	var health := building.get_node_or_null("BuildingHealthComponent") as BuildingHealthComponent
	var out := building.get_node_or_null("OutputPort") as ItemPortComponent
	if not _valid(health) or not health.is_intact() or not _valid(out) or out.direction != ItemPortComponent.PortDirection.OUTPUT or not _valid(out.inventory):
		return null
	var path := building.scene_file_path
	if path == "res://scenes/buildings/test_extractor.tscn":
		var mine := building.get_node_or_null("ExtractorComponent") as ExtractorComponent
		if _valid(mine) and mine.inventory_component == out.inventory and out.inventory == building.get_node_or_null("InventoryComponent"):
			return mine
		return null
	if path not in [authority.C2_PRESS_SCENE, "res://scenes/buildings/test_smelter.tscn"]:
		return null
	var mill := building.get_node_or_null("ProducerComponent") as ProducerComponent
	var port := building.get_node_or_null("InputPort") as ItemPortComponent
	if not _valid(mill) or not _valid(port) or not _valid(port.inventory) or port.direction != ItemPortComponent.PortDirection.INPUT:
		return null
	if port.producer_component != mill or out.producer_component != mill or mill.recipe != (PRESS if path == authority.C2_PRESS_SCENE else SMELT):
		return null
	if port.inventory != mill.input_inventory or port.inventory != building.get_node_or_null("InputInventory") \
		or out.inventory != mill.output_inventory or out.inventory != building.get_node_or_null("OutputInventory"):
		return null
	return mill

func _blocked(machine: Node) -> String:
	if machine is ExtractorComponent:
		var deposit: ResourceNodeRuntime = machine.resource_node
		if not _valid(deposit) or not _valid(machine.extraction_area) or deposit.definition == null or deposit.definition.resource_item == null:
			return "No deposit"
		if not deposit.definition.infinite_resource and deposit.remaining_amount <= 0:
			return "Depleted"
		if machine.inventory_component.is_full():
			return "Output blocked"
		for body in machine.extraction_area.get_overlapping_bodies():
			if machine._find_resource_node(body) == deposit:
				return ""
		return "No deposit"
	if not machine.has_required_inputs():
		return "Waiting for inputs"
	for entry in machine.recipe.inputs:
		if machine.input_inventory.get_unreserved_amount(entry.item) < entry.amount:
			return "Waiting for inputs"
	return "" if machine.can_store_recipe_outputs() else "Output blocked"

func _covered(machine: Node) -> bool:
	var size := Vector2i(1, 2) if machine is ExtractorComponent else Vector2i(2, 2)
	return allocator.industrial_coverage(hub.get_power_node(), machine.get_parent(), size)

func _snapshot(machine: Node) -> Array:
	if machine is ExtractorComponent:
		return [machine.resource_node, machine.inventory_component, machine.inventory_component.get_mutation_revision()]
	return [machine.recipe, machine.input_inventory, machine.input_inventory.get_mutation_revision(),
		machine.output_inventory, machine.output_inventory.get_mutation_revision()]

# Synchronous one-shot check. No grant survives the callback, even on
# reentrant signals during inventory mutation or a successful stored yield.
func authorize(machine: Node, completion: bool) -> bool:
	if machine != _active or _committing or _stepped != completion or not Engine.is_in_physics_frame():
		return false
	if completion and (not _bound() or _machine(machine.get_parent()) != machine):
		return false
	if budget.frame != Engine.get_physics_frames() or budget.world != get_parent().get_instance_id() \
		or budget.source != hub.get_power_node().get_instance_id() or (not hub.available_nameplate_generation() and not get_parent().has_node("Distribution")) \
		or machine.get_instance_id() not in budget.grants or not _valid(machine.get_parent()) \
		or not _covered(machine) or not _blocked(machine).is_empty() or _revision != _snapshot(machine):
		return false
	_stepped = true
	_committing = completion
	return true

func _physics_process(delta: float) -> void:
	var frame := Engine.get_physics_frames()
	if not Engine.is_in_physics_frame() or budget.get("frame", -1) == frame or not _bound() or craft._last_frame != frame:
		return
	var distribution := get_parent().get_node_or_null("Distribution")
	if distribution != null:
		distribution.refresh()
	var machines := {}
	var revisions := {}
	var reasons := {}
	var ready: Array[int] = []
	var online := hub.available_nameplate_generation() > 0
	var uncovered := 0
	for building in get_parent().get_children():
		if not building is Node3D or not building.is_in_group("player_built"):
			continue
		if building.scene_file_path != authority.C2_PRESS_SCENE and not authority.P3.machine_path(building.scene_file_path):
			continue
		var machine := _machine(building)
		if machine == null:
			continue
		var id := machine.get_instance_id()
		machines[id] = machine
		if distribution != null:
			online = _covered(machine)
		var reason := _blocked(machine)
		if reason.is_empty():
			if not online:
				reason = "Unpowered"
			elif not _covered(machine):
				reason = "Outside coverage"
				uncovered += 2
			if not online or reason.is_empty():
				ready.append(id)
				revisions[id] = _snapshot(machine)
		elif machine is ExtractorComponent:
			machine._stop_extraction(reason)
		else:
			machine._stop_production(reason)
		reasons[id] = reason
	var next := allocator.industrial_budget(hub.get_power_node(), craft.tick_grant, ready, delta)
	if next.is_empty():
		return
	budget = next
	var lines := PackedStringArray()
	for id in machines:
		var machine: Node = machines[id]
		if not _valid(machine) or not _valid(machine.get_parent()) or not machine.get_parent().get_node("BuildingHealthComponent").is_intact():
			continue
		var reason: String = reasons[id]
		if id in budget.grants:
			_active = machine
			_revision = revisions[id]
			_stepped = false
			_committing = false
			machine.powered_step(self, delta)
			_active = null
			reason = "Running" if _stepped else "Rechecking"
		elif reason.is_empty():
			reason = "Waiting for power"
		if machine is ExtractorComponent:
			machine.extraction_status = reason
			lines.append("Extractor  %.2f / 1 s   %s" % [machine.extraction_timer, reason])
		else:
			machine.production_status = reason
			lines.append("%s  %.2f / 2 s   %s" % ["Press" if machine.recipe == PRESS else "Smelter", machine.production_progress, reason])
	var unmet: int = uncovered + budget.waiting + int(craft.batch != null and not craft.tick_grant)
	if not online and not allocator._requests.is_empty():
		unmet += 7
	label.text = "Grid %d   Build %d   Craft %d   Industry %d   Free %d   Unmet %d\n%s" % [
		budget.supply, budget.build, budget.craft, budget.grants.size() * 2, budget.free, unmet, "\n".join(lines)]
	if budget.get("gates",0) > 0:
		label.text = label.text.replace("   Free", "   Gates %d   Free" % budget.gates)
