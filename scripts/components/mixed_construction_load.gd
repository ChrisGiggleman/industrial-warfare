extends RefCounted

# One additional load in the ordinary mission. No process loop, stock
# balance or dispatch queue. The existing final load remains the ingots.
const FIXTURES := ["res://tests/p3_bills.tscn", "res://tests/p3_cancel.tscn", "res://tests/p3_recovery.tscn"]
const MARKER := preload("res://tests/p3_receipt.tscn")
const ORE := preload("res://data/items/test_ore.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const Flight := PrototypeConstructionWorkerDrone.FlightState
const RECIPES := {
	preload("res://data/buildings/test_extractor.tres"): [&"test_extractor", Vector2i(1, 2), 12.0, 3],
	preload("res://data/buildings/test_smelter.tres"): [&"test_smelter", Vector2i(2, 2), 16.0, 4],
	preload("res://data/buildings/prototype_defensive_turret.tres"): [&"prototype_defensive_turret", Vector2i.ONE, 15.0, 6],
}

const EXTRACTOR := preload("res://data/buildings/test_extractor.tres")
const SMELTER := preload("res://data/buildings/test_smelter.tres")

static func machine_path(path: String) -> bool:
	return path in ["res://scenes/buildings/test_extractor.tscn", "res://scenes/buildings/test_smelter.tscn"]

static func spec(definition: BuildingDefinition, live := false) -> Dictionary:
	var turret := live and definition == preload("res://data/buildings/regional_turret.tres")
	if not turret and not RECIPES.has(definition):
		return {}
	var recipe: Array = [&"regional_turret", Vector2i.ONE, 15.0, 6] if turret else RECIPES[definition]
	if definition.building_id != recipe[0] or definition.footprint_tiles != recipe[1] or definition.construction_seconds != recipe[2]:
		return {}
	if definition.building_scene == null or definition.building_scene.resource_path != "res://scenes/buildings/%s.tscn" % recipe[0]:
		return {}
	var costs := {}
	var lines := {}
	for line in definition.construction_materials:
		if line == null or line.item == null or costs.has(line.item) or line.amount <= 0:
			return {}
		costs[line.item] = line.amount
		lines[line.item] = line
	if costs != {ORE: 2, INGOT: recipe[3]}:
		return {}
	costs.make_read_only()
	var result := {"definition": definition, "building_id": recipe[0], "footprint": recipe[1],
		"scene": definition.building_scene if live else MARKER, "scene_path": definition.building_scene.resource_path if live else MARKER.resource_path, "duration": recipe[2], "demand": 7,
		"materials": costs, "ore_line": lines[ORE], "line": lines[INGOT], "item": INGOT, "amount": costs[INGOT]}
	result.make_read_only()
	return result

static func marker_valid(node: Node3D, definition: BuildingDefinition, allow_dead: bool) -> bool:
	if not is_instance_valid(node) or node.scene_file_path != MARKER.resource_path:
		return false
	var runtime := node.get_node_or_null("BuildingRuntime") as BuildingRuntime
	var health := node.get_node_or_null("BuildingHealthComponent") as BuildingHealthComponent
	return runtime != null and runtime.building_definition == definition and health != null and (allow_dead or health.is_intact()) and node.has_node("BuildingBody/CollisionShape3D")

class SiteBuffer extends InventoryComponent:
	var writing := false

	func add_item(item: ItemDefinition, amount: int) -> int:
		return super.add_item(item, amount) if writing else 0

	func remove_item(item: ItemDefinition, amount: int) -> bool:
		return writing and super.remove_item(item, amount)

var phase: StringName
var _source: InventoryComponent
var _claim := RefCounted.new()
var _owner: Node
var _site: ConstructionSite
var _job: ConstructionJob
var _generation: RefCounted
var _worker: PrototypeConstructionWorkerDrone
var _home: Vector3
var _pickup: Vector3
var _target: Vector3
var _expected: Transform3D
var _stage: SiteBuffer
var _revision := 0
var _frame := -1
var _receipt := {}

func reserve(helper: Node, authority: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, bill: Dictionary) -> bool:
	if _owner != null or not (authority.p3_fixture() or authority.p4_machine(site.target_definition) or authority.is_gun(site.target_definition)) or authority._guard_token != generation or helper.mixed != null:
		return false
	if not authority._b_busy or helper != authority._b_helper() or site != authority._original_site() or job != authority._job or bill != authority._b_bill:
		return false
	_owner = authority
	_site = site
	_job = job
	_generation = generation
	_worker = authority._c_worker()
	_source = helper.stock()
	if not _worker._i2b_c_owner_valid(authority._c_controller()) or _worker.cargo_amount() != 0 or _worker.get_flight_state() != Flight.IDLE:
		return false
	_home = _worker.global_position
	_expected = _worker.global_transform
	_pickup = helper._dock_ref.get_ref().global_position
	_target = site.global_position + Vector3.UP * 2.0
	helper._issuing_claim = _claim
	var ok := _source.reserve_drone_stock(_claim, ORE, bill.materials[ORE])
	helper._issuing_claim = null
	if not ok:
		return false
	phase = &"claimed"
	return true

func adopt(helper: Node, authority: Node, site: ConstructionSite, generation: RefCounted, lot: Dictionary) -> bool:
	if not authority._c_busy or not helper.freight.matches(site, generation) or lot.amount != 2 or lot.location != site.global_position + Vector3.UP * 2.0:
		return false
	_owner = authority
	_site = site
	_job = site.job
	_generation = generation
	_worker = authority._c_worker()
	_source = helper.stock()
	_claim = lot.token
	_home = _worker.global_position
	_expected = _worker.global_transform
	_pickup = helper._dock_ref.get_ref().global_position
	_target = lot.location
	_stage = SiteBuffer.new()
	_stage.set_meta(&"i2b_a_protected_inventory_id", _stage.get_instance_id())
	_stage.max_capacity = 2
	_site.add_child(_stage)
	_stage.writing = true
	var received := _stage.add_item(ORE, 2)
	_stage.writing = false
	_revision = 1
	phase = &"ready"
	return received == 2

func away() -> int:
	return 0 if phase in [&"claimed", &"empty", &"returned", &"committed"] else 2

func valid(helper: Node) -> bool:
	if helper.mixed != self or helper.stock() != _source or helper._owner_ref.get_ref() != _owner:
		return false
	if _source.has_drone_stock_claim(_claim, ORE, 2) != (phase == &"claimed"):
		return false
	if phase in [&"returned", &"committed"]:
		return true
	if not is_instance_valid(_site) or _site.job != _job or _owner._job != _job or _owner._guard_token != _generation or not _owner._b_bill_matches(_site):
		return false
	if not is_instance_valid(_worker) or _worker != _owner._c_worker() or not _worker._i2b_c_owner_valid(_owner._c_controller()):
		return false
	if _revision > 0 and (not is_instance_valid(_stage) or _stage.is_queued_for_deletion() or _stage.max_capacity != 2 or not _stage._drone_stock_claims.is_empty() or not _stage._drone_return_claims.is_empty() or _stage.get_parent() != _site or _stage.get_mutation_revision() != _revision or _stage.get_total_amount() != _stage.get_amount(ORE)):
		return false
	var staged := 2 if phase in [&"staged", &"ready"] else 0
	if staged != (_stage.get_amount(ORE) if _revision > 0 else 0):
		return false
	if phase in [&"cargo", &"refunding"]:
		return _worker.cargo_item() == ORE and _worker.cargo_amount() == 2 and _worker._cargo_job == _job and _worker._cargo_site.get_ref() == _site
	return (_worker.cargo_item() != ORE or helper.freight.flying(_worker)) and (phase != &"sealed" or not _receipt.is_empty())

func needs_trip(authority: Node, cancel: bool) -> bool:
	if authority._c_launched:
		return authority._i2c_cancel_phase == &"home" and phase != &"returned"
	if cancel:
		return phase != &"returned" and (phase != &"claimed" or _worker.global_position != _home or _worker.get_flight_state() != Flight.IDLE)
	return phase in [&"claimed", &"cargo", &"staged"]

func _fly(point: Vector3, state: PrototypeConstructionWorkerDrone.FlightState, distance: float) -> bool:
	if _frame != Engine.get_physics_frames() or not _owner._i2c_b_driver()._busy:
		return false
	_worker._state = state
	_worker.global_position = _worker.global_position.move_toward(point, distance)
	_expected = _worker.global_transform
	return _worker.global_position.distance_to(point) <= 0.00001

func _cargo(loaded: bool) -> void:
	if _frame != Engine.get_physics_frames() or not _owner._i2c_b_driver()._busy:
		return
	_worker._cargo_amount = 2 if loaded else 0
	_worker._cargo_item = ORE if loaded else null
	_worker._cargo_job = _job if loaded else null
	_worker._cargo_site = weakref(_site) if loaded else null
	_worker._cargo_definition = _site.target_definition if loaded else null

func step(authority: Node, helper: Node, logistics: Node, cancel: bool, delta: float) -> bool:
	if authority != _owner or authority._c_controller() != logistics or not Engine.is_in_physics_frame() or not authority._i2c_b_driver()._busy:
		return false
	if not is_finite(delta) or delta <= 0 or delta > logistics.MAX_DELTA or _frame == Engine.get_physics_frames() or not helper.valid_ledger():
		return false
	if not needs_trip(authority, cancel) or not _worker.global_transform.is_equal_approx(_expected) or not authority._b_geometry(_site):
		return false
	var dock: Node3D = helper._dock_ref.get_ref()
	if not dock.global_position.is_equal_approx(_pickup) or not _site.global_position.is_equal_approx(_target - Vector3.UP * 2.0):
		return false
	_frame = Engine.get_physics_frames()
	var distance: float = logistics.SPEED * delta
	var recovery: bool = cancel or authority._c_launched
	if recovery and phase in [&"ready", &"staged", &"sealed"]:
		if not _fly(_target, Flight.STAGED_TO_SITE, distance):
			return true
		if phase == &"sealed":
			var settlement: Dictionary = authority._a_escrow()._i2c_settlement
			if settlement.is_empty() or not is_same(settlement.sealed.ore, _receipt):
				return false
		else:
			if not _unstage():
				return false
			_revision += 1
		_cargo(true)
		phase = &"refunding"
	elif recovery and phase in [&"cargo", &"refunding"]:
		if not dock.available or not _fly(_pickup, Flight.RECOVERY_OUTBOUND, distance):
			return true
		var token := RefCounted.new()
		helper._issuing_claim = token
		var reserved := _source.reserve_drone_return_space(token, ORE, 2)
		var credited := reserved and _source.consume_drone_return_claim(token, ORE, 2)
		helper._issuing_claim = null
		if not credited:
			return false
		helper._expected_revision += 1
		helper._ore_transactions += 1
		_cargo(false)
		phase = &"empty"
	elif recovery or phase == &"staged":
		if not _fly(_home, Flight.RETURNING, distance):
			return true
		_worker._state = Flight.DOCKED if authority._c_launched else Flight.IDLE
		if phase != &"claimed":
			phase = &"returned" if recovery else &"ready"
	elif phase == &"claimed":
		if not dock.available or not _fly(_pickup, Flight.PICKUP_OUTBOUND, distance):
			return true
		helper._issuing_claim = _claim
		var debited := _source.consume_drone_stock_claim(_claim, ORE, 2)
		helper._issuing_claim = null
		if not debited:
			return false
		helper._expected_revision += 1
		helper._ore_transactions += 1
		_cargo(true)
		phase = &"cargo"
	elif phase == &"cargo":
		if not _fly(_target, Flight.DELIVERY_OUTBOUND, distance):
			return true
		_stage = SiteBuffer.new()
		_stage.set_meta(&"i2b_a_protected_inventory_id", _stage.get_instance_id())
		_stage.max_capacity = 2
		_site.add_child(_stage)
		_stage.writing = true
		var received := _stage.add_item(ORE, 2)
		_stage.writing = false
		if received != 2:
			return false
		_revision += 1
		_cargo(false)
		phase = &"staged"
	else:
		return false
	return helper.valid_ledger()

func _unstage() -> bool:
	if not _owner._a_escrow()._busy and (_frame != Engine.get_physics_frames() or not _owner._i2c_b_driver()._busy):
		return false
	_stage.writing = true
	var ok := _stage.remove_item(ORE, 2)
	_stage.writing = false
	return ok

func seal(helper: Node, token: RefCounted) -> Dictionary:
	if phase != &"ready" or not valid(helper) or not _owner._a_escrow()._busy or token != _owner._a_escrow()._token or not _unstage():
		return {}
	_revision += 1
	phase = &"sealed"
	_receipt = {"job": _job, "generation": _generation, "source": _source, "token": token, "item": ORE, "amount": 2}
	_receipt.make_read_only()
	return _receipt

func commit(helper: Node, receipt: Dictionary) -> bool:
	if phase != &"sealed" or helper.mixed != self or not is_same(_receipt, receipt) or not _job.is_complete() or not _owner._c2_busy:
		return false
	helper.committed_ore += 2
	phase = &"committed"
	return true

func close(helper: Node) -> bool:
	if helper.mixed != self:
		return false
	if phase == &"claimed":
		if not _owner._b_busy or _worker.global_position != _home or _worker.get_flight_state() != Flight.IDLE:
			return false
		helper._issuing_claim = _claim
		var released := _source.release_drone_stock(_claim)
		helper._issuing_claim = null
		return released
	return phase in [&"committed", &"returned"]
