extends RefCounted

# Owned by the world's reservation service. Only the ordinary driver clocks
# motion. A lot is either a Hub claim, drone cargo or a world-space deposit.
const Flight := PrototypeConstructionWorkerDrone.FlightState
const ORE := preload("res://data/items/test_ore.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
var records: Dictionary = {}
var mission: Dictionary = {}
var transactions := 0
var assigned: Dictionary = {}
var waiting := ""
var _frame := -1
var _expected: Transform3D
var _state: int
var _drone: PrototypeConstructionWorkerDrone
var _dock: Node3D
var _source: InventoryComponent
var _home: Vector3
var _pickup: Vector3
var _owner: Node

func away(item: ItemDefinition) -> int:
	var total := 0
	for record: Dictionary in records.values():
		var lot: Dictionary = record.lots.get(item, {})
		if lot.get("state") in ["cargo", "stage"]:
			total += int(lot.amount)
	return total

func claims() -> int:
	var n := 0
	for record: Dictionary in records.values():
		for lot: Dictionary in record.lots.values():
			if lot.state == "claim":
				n += 1
	return n

func flying(worker: Node) -> bool:
	if mission.is_empty() or worker != _drone or not is_instance_valid(_drone) or not _drone.global_transform.is_equal_approx(_expected) or _drone.get_flight_state() != _state:
		return false
	var lot: Dictionary = mission.lot
	var loaded: bool = lot.state == "cargo"
	return _drone._i2b_c_owner_valid(_owner._c_controller()) and is_same(records.get(mission.key), mission.record) and is_same(mission.record.lots.get(lot.item), lot) and _drone.cargo_amount() == (lot.amount if loaded else 0) and _drone.cargo_item() == (lot.item if loaded else null) and not _drone.grants_worker_readiness()

func valid(helper: Node) -> bool:
	if records.is_empty():
		return mission.is_empty() and assigned.is_empty()
	if not is_instance_valid(_owner) or _owner._b_helper() != helper or _owner._c_worker() != _drone or helper.stock() != _source or helper._dock_ref.get_ref() != _dock or not _dock.global_position.is_equal_approx(_pickup):
		return false
	if not mission.is_empty() and not flying(_drone):
		return false
	for key: RefCounted in records:
		var r: Dictionary = records[key]
		if key != r.identity.key or not r.identity.is_read_only() or r.lots.size() != r.identity.bill.size():
			return false
		for item: ItemDefinition in r.lots:
			var lot: Dictionary = r.lots[item]
			if lot.item != item or lot.amount != r.identity.bill.get(item) or _source.has_drone_stock_claim(lot.token, item, lot.amount) != (lot.state == "claim"):
				return false
			match lot.state:
				"cargo":
					if not is_same(mission.get("lot"), lot):
						return false
				"stage":
					if lot.arrival == null or lot.location != r.identity.target:
						return false
				"closed":
					if not r.cancelled:
						return false
				"claim":
					if r.cancelled:
						return false
				_: return false
	return true

func reserve(helper: Node, plan: Dictionary) -> bool:
	var a: Node = helper.get_parent().get_node("OrdinaryConstructionAuthority")
	var queue: Node = helper.get_parent().get_node("ConstructionPlans")
	if helper.get_parent().scene_file_path != a.P5C_WORLD or a._quarantined or not a._i2c_b_context() or not a._i2c_b_driver()._context() or plan.get("key") == null or plan.get("order", 0) <= 0 or helper != a._b_helper() or not plan.authorized or not queue.pending.has(plan) or not is_instance_valid(plan.marker) or plan.marker.get_parent() != queue or not queue._covered(plan.rect) or not helper.valid_ledger():
		return false
	if not a._c2_hub().available_nameplate_generation() or not a._plan_geometry(plan.pose, null, plan.definition):
		return false
	var bill: Dictionary = helper.read_bill(plan.definition)
	if bill.is_empty() or not helper.can_fund(bill) or records.has(plan.key):
		return false
	if records.is_empty():
		_owner = a
		_drone = a._c_worker()
		_source = helper.stock()
		_dock = helper._dock_ref.get_ref()
		_pickup = _dock.global_position
		_home = a.HUB_POSITION + a.LOGISTICS_OFFSET
	if not _dock.available or _source.get_unreserved_amount(INGOT) < bill.amount + _dock.minimum_retained:
		return false
	var costs: Dictionary = bill.get("materials", {INGOT: bill.amount}).duplicate()
	costs.make_read_only()
	var identity := {"key": plan.key, "order": plan.order, "id": plan.id, "marker": weakref(plan.marker),
		"definition": plan.definition, "route": plan.route, "pose": plan.pose, "bill": costs, "target": plan.pose.origin + Vector3.UP * 2.0}
	identity.make_read_only()
	var r := {"identity": identity, "lots": {}, "cancelled": false}
	for item in [ORE, INGOT]:
		if not costs.has(item):
			continue
		var token := RefCounted.new()
		helper._issuing_claim = token
		var ok := _source.reserve_drone_stock(token, item, costs[item], _dock.minimum_retained)
		helper._issuing_claim = null
		if not ok:
			if not _release(helper, r):
				a._quarantined = true
			return false
		r.lots[item] = {"item": item, "amount": costs[item], "token": token, "state": "claim", "arrival": null}
	records[plan.key] = r
	return true

func _release(helper: Node, r: Dictionary) -> bool:
	for lot: Dictionary in r.lots.values():
		if lot.state == "claim":
			helper._issuing_claim = lot.token
			var ok := _source.release_drone_stock(lot.token)
			helper._issuing_claim = null
			if not ok:
				return false
			lot.state = "closed"
	return true

func _retire(key: RefCounted) -> void:
	if mission.get("key") == key or not records.has(key):
		return
	for lot: Dictionary in records[key].lots.values():
		if lot.state != "closed":
			return
	records.erase(key)

func cancel(helper: Node, key: RefCounted) -> bool:
	if not records.has(key) or records[key].cancelled or assigned.get("key") == key or not valid(helper):
		return false
	var r: Dictionary = records[key]
	if not _release(helper, r):
		_owner._quarantined = true
		return false
	r.cancelled = true
	if mission.get("key") == key:
		mission.token = RefCounted.new()
		mission.phase = "refund" if mission.lot.state == "cargo" else "home"
	_retire(key)
	return true

func ready(key: RefCounted) -> bool:
	if not records.has(key) or records[key].cancelled:
		return false
	for lot: Dictionary in records[key].lots.values():
		if lot.state != "stage":
			return false
	return true

func bind(plan: Dictionary, site: ConstructionSite, generation: RefCounted) -> bool:
	if not ready(plan.key) or not assigned.is_empty() or not mission.is_empty() or site != _owner._original_site() or generation != _owner._guard_token:
		return false
	var i: Dictionary = records[plan.key].identity
	if i.pose != site.global_transform or i.definition != site.target_definition or i.marker.get_ref() != plan.marker or i.order != plan.order:
		return false
	assigned = {"key": plan.key, "generation": generation, "job": site.job, "site": weakref(site)}
	return true

func matches(site: ConstructionSite, generation: RefCounted) -> bool:
	return not assigned.is_empty() and ready(assigned.key) and assigned.generation == generation and assigned.site.get_ref() == site and site.job == assigned.job and site.global_transform == records[assigned.key].identity.pose and site.target_definition == records[assigned.key].identity.definition

# Never preempt a valid flight. Oldest recovery wins the next departure,
# then the oldest eligible unpaid lot. A mixed order makes two trips.
func _choose(queue: Node) -> void:
	var best := {}
	for key: RefCounted in records:
		var r: Dictionary = records[key]
		if not r.cancelled and (not queue._covered(queue._bounds(r.identity.definition, r.identity.pose)) or not _dock.available):
			continue
		for lot: Dictionary in r.lots.values():
			if lot.state != ("stage" if r.cancelled else "claim"):
				continue
			if best.is_empty() or (r.cancelled and not best.record.cancelled) or (r.cancelled == best.record.cancelled and r.identity.order < best.record.identity.order):
				best = {"token": RefCounted.new(), "key": key, "record": r, "lot": lot, "phase": "recover" if r.cancelled else "collect"}
			break
	if not best.is_empty():
		mission = best
		_expected = _drone.global_transform
		_state = _drone.get_flight_state()

func _move(target: Vector3, state: int, distance: float) -> bool:
	_state = state
	_drone._state = state
	_drone.global_position = _expected.origin.move_toward(target, distance)
	_expected = _drone.global_transform
	return _expected.origin.distance_to(target) <= 0.00001

func _load(lot: Dictionary) -> void:
	lot.state = "cargo"
	_drone._cargo_item = lot.item
	_drone._cargo_amount = lot.amount

func _unload(lot: Dictionary, destination: String) -> void:
	lot.state = destination
	_drone._cargo_item = null
	_drone._cargo_amount = 0
	mission.phase = "home"

func step(helper: Node, driver: Node, delta: float, dispatch: bool) -> bool:
	if records.is_empty():
		return true
	if driver != _owner._i2c_b_driver() or not driver._busy or _owner._quarantined or not Engine.is_in_physics_frame() or _frame == Engine.get_physics_frames() or delta != driver.QUANTUM or not valid(helper):
		return false
	_frame = Engine.get_physics_frames()
	var queue: Node = helper.get_parent().get_node("ConstructionPlans")
	for key: RefCounted in records.keys():
		var r: Dictionary = records[key]
		if r.cancelled or assigned.get("key") == key:
			continue
		var marker: Node = r.identity.marker.get_ref()
		if not is_instance_valid(marker) or marker.is_queued_for_deletion() or marker.get_parent() != queue or not marker.global_position.is_equal_approx(r.identity.pose.origin + Vector3.UP * 0.08):
			if not cancel(helper, key):
				return false
	if not _owner._c2_hub().available_nameplate_generation():
		return true
	if mission.is_empty():
		if not dispatch or not assigned.is_empty() or not _drone.global_position.is_equal_approx(_home) or _drone.cargo_amount() != 0 or _drone.get_flight_state() not in [Flight.DOCKED, Flight.IDLE]:
			return true
		_choose(queue)
		if mission.is_empty():
			return true
	var distance: float = _owner._c_controller().SPEED * delta
	var target: Vector3 = mission.record.identity.target
	var lot: Dictionary = mission.lot
	if mission.phase in ["collect", "deliver"] and not queue._covered(queue._bounds(mission.record.identity.definition, mission.record.identity.pose)):
		return cancel(helper, mission.key)
	waiting = ""
	match mission.phase:
		"collect":
			if _dock.available and _move(_pickup, Flight.PICKUP_OUTBOUND, distance):
				helper._issuing_claim = lot.token
				var taken := _source.consume_drone_stock_claim(lot.token, lot.item, lot.amount)
				helper._issuing_claim = null
				if not taken:
					return false
				transactions += 1
				helper._expected_revision += 1
				lot.revision = helper._expected_revision
				_load(lot)
				mission.phase = "deliver"
		"deliver":
			if _move(target, Flight.DELIVERY_OUTBOUND, distance):
				# Evaluate this destination's saved belt route, independent
				# of what the player is currently previewing.
				queue.dispatch = mission.record.identity
				var clear: bool = _owner._plan_geometry(mission.record.identity.pose, null, mission.record.identity.definition)
				queue.dispatch = {}
				if not clear:
					return cancel(helper, mission.key)
				lot.location = target
				lot.arrival = mission.token
				_unload(lot, "stage")
		"recover":
			if _move(target, Flight.STAGED_TO_SITE, distance):
				_load(lot)
				mission.phase = "refund"
		"refund":
			if _move(_pickup, Flight.RECOVERY_OUTBOUND, distance):
				if not _dock.available or _source.get_available_space() < lot.amount:
					waiting = "Recovery waiting for Hub space or dock"
					return true
				helper._issuing_claim = mission.token
				var ok := _source.reserve_drone_return_space(mission.token, lot.item, lot.amount) and _source.consume_drone_return_claim(mission.token, lot.item, lot.amount)
				helper._issuing_claim = null
				if not ok:
					return false
				transactions += 1
				helper._expected_revision += 1
				_unload(lot, "closed")
		"home":
			if _move(_home, Flight.RETURNING, distance):
				_drone._state = Flight.DOCKED if _owner._c_launched else Flight.IDLE
				var key: RefCounted = mission.key
				mission = {}
				_retire(key)
		_: return false
	return helper.valid_ledger()
