extends Node
class_name MainConstructionReservationsC5BI2B

# I2B1-B only. Inventory claims are real, never consumed here.
# No movement, allocation, staging, escrow, or independent process driver.
@export var enable_reservation_verification: bool = false
const INGOT := preload("res://data/items/test_ingot.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const U1A_STORAGE := preload("res://data/buildings/test_storage.tres")
const OWNER_SCRIPT := "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd"
const DOCK_POSITION := Vector3(0, 2, 0)
var _attempted: bool = false
var _seeded: bool = false
var _owner_ref: WeakRef
var _hub_ref: WeakRef
var _stock_ref: WeakRef
var _dock_ref: WeakRef
var _expected_stock: int = 0
var _i2c_base_stock: int = 15
var _expected_revision: int = 0
var _withdrawn: int = 0
var _claim_token: RefCounted
var _claim_site: WeakRef
var _claim_job: ConstructionJob
var _claim_generation: RefCounted
var _claim_item: ItemDefinition
var _claim_amount: int = 0
var _picked_amount: int = 0
var _picked_receipt: Dictionary = {}

func _ready() -> void:
	set_process(false)
	set_physics_process(false)

func _live(value: Variant) -> bool:
	return is_instance_valid(value) and value is Node and value.is_inside_tree() and not value.is_queued_for_deletion()

func _owner_valid(owner: Node) -> bool:
	if not enable_reservation_verification or not _live(self) or not _live(owner) or not _live(get_parent()) or owner.get_parent() != get_parent() or get_parent().get_node_or_null("OrdinaryConstructionAuthority") != owner or get_parent().get_node_or_null("ReservationVerification") != self:
		return false
	var script := owner.get_script() as Script
	return script != null and script.resource_path == OWNER_SCRIPT and bool(owner.call("_reservation_context")) and not is_processing() and not is_physics_processing()

func _take(owner: Node, action: StringName) -> bool:
	return _owner_valid(owner) and bool(owner.call("i2b_take_reservation_permit", self, action))

func read_bill(definition: BuildingDefinition) -> Dictionary:
	var owner := get_parent().get_node_or_null("OrdinaryConstructionAuthority") if is_instance_valid(get_parent()) else null
	if _owner_valid(owner) and bool(owner.call("u1a_context")) and (definition == U1A_STORAGE or bool(owner.call("u1b_context"))):
		return owner.call("u1a_read_bill", definition)
	if definition != PRESS or definition.construction_materials.size() != 1:
		return {}
	var line := definition.construction_materials[0]
	if not is_instance_valid(line) or line.item != INGOT or line.amount <= 0 or line.amount > 40:
		return {}
	return {"line": line, "item": line.item, "amount": line.amount}

func pristine_services(owner: Node, hub: PrototypePowerStructure, stock: InventoryComponent, dock: PrototypeDroneStorageDock) -> bool:
	return _owner_valid(owner) and _live(hub) and _live(stock) and _live(dock) and hub.get_parent() == get_parent() and hub == get_parent().get_node_or_null("MainHub") and stock.get_parent() == hub and stock == hub.get_node_or_null("InventoryComponent") and dock.get_parent() == hub and dock == hub.get_node_or_null("ReservationPickupDock") and dock.transform.is_equal_approx(Transform3D(Basis.IDENTITY, DOCK_POSITION)) and dock.enable_isolated_dock and dock.allow_pickup and dock.allow_returns == bool(owner.call("_d_context")) and dock.minimum_retained == 0

func bind_and_seed(owner: Node, hub: PrototypePowerStructure, stock: InventoryComponent, dock: PrototypeDroneStorageDock) -> bool:
	if _attempted or not pristine_services(owner, hub, stock, dock) or not dock.available or stock.max_capacity != 40 or stock.get_total_amount() != 0 or stock.get_mutation_revision() != 0 or stock.enable_isolated_drone_claims or stock.enable_isolated_drone_return_claims or not stock._drone_stock_claims.is_empty() or not stock._drone_return_claims.is_empty() or hub.has_meta(&"iw_prototype_starter_stock_seeded"):
		return false
	if not _take(owner, &"seed"):
		return false
	_attempted = true
	_owner_ref = weakref(owner)
	_hub_ref = weakref(hub)
	_stock_ref = weakref(stock)
	_dock_ref = weakref(dock)
	var starter := PrototypeMainHubStarterStock.new()
	var ok := starter.seed_fresh_hub(hub, {INGOT: 15})
	starter.free()
	if not ok:
		return false
	stock.enable_isolated_drone_claims = true
	stock.enable_isolated_drone_return_claims = bool(owner.call("_d_context"))
	_expected_stock = 15
	_expected_revision = 1
	_seeded = true
	return valid_ledger()

func stock() -> InventoryComponent:
	return _stock_ref.get_ref() as InventoryComponent if _stock_ref != null else null

# Keep historical ingot snapshots stable
# across authorized ore receipts while checking the real revision below.
const ORE := preload("res://data/items/test_ore.tres")
var _received_ore := 0
var _ore_transactions := 0
# Cumulative receipts stay intact for commander conservation. Every
# completed batch accounts for two consumed ore and one additional ingot.
var crafted := 0
const MixedLoad := preload("res://scripts/components/mixed_construction_load.gd")
var mixed: MixedLoad
var committed_ore := 0
var freight := preload("res://scripts/components/construction_freight.gd").new()

func can_fund(bill: Dictionary) -> bool:
	var costs: Dictionary = bill.get("materials", {bill.item: bill.amount})
	for material in costs:
		if stock().get_unreserved_amount(material) < int(costs[material]):
			return false
	return true

func mixed_ready() -> bool:
	return mixed != null and mixed.phase == &"ready" and mixed.valid(self)

func _close_mixed() -> bool:
	if mixed == null:
		return true
	if not mixed.close(self):
		return false
	mixed = null
	return true
var _writing_ore := false
var _writing_ingots := false
var received_ingots := 0
var _ingot_transactions := 0
var _issuing_claim: RefCounted
var _finishing: RefCounted

func hub_ore() -> int:
	return _received_ore - freight.away(ORE) - 2 * crafted - committed_ore - (mixed.away() if mixed != null else 0)

func finish_batch(service: Node, token: RefCounted, revision: int) -> bool:
	if get_parent().scene_file_path not in ["res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] or not _live(service) or service != get_parent().get_node_or_null("HubCraft"):
		return false
	if token == null or _finishing != null or revision != _expected_revision or not valid_ledger() or not service.ready_to_commit(token):
		return false
	# Synchronous exchange. No signals, notifications or awaits within this boundary.
	_finishing = token
	var ok: bool = stock().call("exchange_batch", token, revision)
	_finishing = null
	if ok:
		crafted += 1
		_expected_revision += 1
		_expected_stock += 1
		_i2c_base_stock += 1
	return ok

func construction_revision() -> int:
	return stock().get_mutation_revision() - _ore_transactions - _ingot_transactions - crafted - freight.transactions

func construction_stock() -> int:
	# Historical balance spans Hub plus uncommitted independent ingots.
	# Only inventory.get_unreserved_amount is spendable.
	return stock().get_total_amount() - hub_ore() + freight.away(INGOT)

func ore_space() -> int:
	# Cover a possible cancellation from pickup until retirement, even
	# before the drone has converted that liability into an actual claim.
	var liability := maxi(0, _picked_amount - _d_returned - stock().get_reserved_return_space())
	return maxi(0, stock().get_available_space() - liability - freight.away(ORE) - freight.away(INGOT) - (mixed.away() if mixed != null else 0))

func receive_ingots(actor: Node, revision: int) -> int:
	if get_parent().scene_file_path not in ["res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] or not _live(actor) or actor != get_parent().get_node_or_null("Commander"):
		return 0
	if revision != _expected_revision or not valid_ledger() or not actor.ingot_cargo or not actor.can_unload():
		return 0
	# Both items use the same free capacity after return liabilities.
	var amount := mini(actor.carried, ore_space())
	if amount <= 0:
		return 0
	_writing_ingots = true
	var accepted := stock().add_item(INGOT, amount)
	_writing_ingots = false
	if accepted > 0:
		actor.carried -= accepted
		actor.ingot_cargo = actor.carried > 0
		received_ingots += accepted
		_ingot_transactions += 1
		_expected_stock += accepted
		_i2c_base_stock += accepted
		_expected_revision += 1
	return accepted

func receive_ore(actor: Node, revision: int) -> int:
	if get_parent().scene_file_path not in ["res://scenes/core/main_gameplay_p2a.tscn", "res://scenes/core/main_gameplay_p2b.tscn", "res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] or not _live(actor) or actor != get_parent().get_node_or_null("Commander"):
		return 0
	if get_parent().scene_file_path in ["res://scenes/core/main_gameplay_p4.tscn", "res://scenes/core/main_gameplay_p5a.tscn", "res://scenes/core/main_gameplay_p5a1.tscn", "res://scenes/core/main_gameplay_p5b.tscn", "res://scenes/core/main_gameplay_p5c.tscn"] and actor.ingot_cargo:
		return 0
	if revision != _expected_revision or not valid_ledger() or not actor.can_unload():
		return 0
	var amount := mini(actor.carried, ore_space())
	if amount <= 0:
		return 0
	# InventoryComponent.add_item is synchronous and emits no signals.
	_writing_ore = true
	var accepted := stock().add_item(ORE, amount)
	_writing_ore = false
	if accepted > 0:
		actor.carried -= accepted
		_received_ore += accepted
		_ore_transactions += 1
		_expected_revision += 1
	return accepted

func valid_ledger() -> bool:
	if not _seeded or _owner_ref == null or _hub_ref == null or _stock_ref == null or _dock_ref == null:
		return false
	var owner := _owner_ref.get_ref() as Node
	var hub := _hub_ref.get_ref() as PrototypePowerStructure
	var inventory := stock()
	var dock := _dock_ref.get_ref() as PrototypeDroneStorageDock
	if not pristine_services(owner, hub, inventory, dock) or not hub.has_meta(&"iw_prototype_starter_stock_seeded") or inventory.max_capacity != 40 or not inventory.enable_isolated_drone_claims or inventory.enable_isolated_drone_return_claims != bool(owner.call("_d_context")) or not _d_claim_valid(inventory):
		return false
	if not freight.valid(self):
		return false
	var physical := _expected_stock - freight.away(INGOT)
	if _expected_stock != _i2c_base_stock - _withdrawn - _picked_amount + _d_returned + _d_aux_balance or inventory.get_amount(ORE) != hub_ore() or inventory.get_total_amount() != physical + hub_ore() or inventory.get_amount(INGOT) != physical or inventory.get_mutation_revision() != _expected_revision:
		return false
	if _picked_amount != 0:
		if not bool(owner.call("_c_context")) or _picked_receipt.is_empty() or _picked_receipt.amount != _picked_amount or _picked_receipt.item != INGOT or _picked_receipt.stock_token == null or _picked_receipt.source_revision != (_d_pickup_revision if bool(owner.call("_d_context")) else _expected_revision) or _claim_token != null:
			return false
	elif not _picked_receipt.is_empty():
		return false
	if mixed != null and not mixed.valid(self):
		return false
	var extra := freight.claims() + (1 if mixed != null and mixed.phase == &"claimed" else 0)
	if _claim_token == null:
		return inventory._drone_stock_claims.size() == extra and _claim_amount == 0 and _claim_job == null and _claim_generation == null and _claim_site == null and _claim_item == null
	if _claim_token == freight.assigned.get("key"):
		return inventory._drone_stock_claims.size() == extra and freight.matches(_claim_site.get_ref(), _claim_generation) and _claim_job == freight.assigned.job and _claim_item == INGOT and _claim_amount == freight.records[_claim_token].lots[INGOT].amount
	return inventory._drone_stock_claims.size() == 1 + extra and inventory.has_drone_stock_claim(_claim_token, _claim_item, _claim_amount) and _claim_item == INGOT and _claim_amount > 0 and _expected_stock >= _claim_amount and _claim_site != null and _claim_job != null and _claim_generation != null

func has_claim() -> bool:
	return _claim_token != null

func matches_claim(site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	return valid_ledger() and _claim_token != null and _live(site) and _claim_site.get_ref() == site and site.job == job and _claim_job == job and _claim_generation == generation and generation != null and _claim_item == item and _claim_amount == amount

func reserve_original(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	if not valid_ledger() or _picked_amount != 0 or _owner_ref.get_ref() != owner or _claim_token != null or not _live(site) or site.get_parent() != get_parent() or site.job != job or job == null or job.state != ConstructionJob.State.PLANNED or not job.i2b_guard_matches(owner, generation):
		return false
	var bill := read_bill(site.target_definition)
	var dock := _dock_ref.get_ref() as PrototypeDroneStorageDock
	if freight.matches(site, generation):
		if bill != owner._b_bill or not dock.available or not _take(owner, &"reserve"):
			return false
		_claim_token = freight.assigned.key
		_claim_site = weakref(site)
		_claim_job = job
		_claim_generation = generation
		_claim_item = item
		_claim_amount = amount
		return matches_claim(site, job, generation, item, amount)
	if bill.is_empty() or not can_fund(bill) or bill.item != item or bill.amount != amount or not dock.available or stock().get_unreserved_amount(item) < amount + dock.minimum_retained:
		return false
	if not _take(owner, &"reserve"):
		return false
	var token := RefCounted.new()
	_issuing_claim = token
	var reserved := stock().reserve_drone_stock(token, item, amount, dock.minimum_retained)
	_issuing_claim = null
	if not reserved:
		return false
	if bill.has("materials"):
		var load_record := MixedLoad.new()
		if not load_record.reserve(self, owner, site, job, generation, bill):
			_issuing_claim = token
			stock().release_drone_stock(token)
			_issuing_claim = null
			return false
		mixed = load_record
	_claim_token = token
	_claim_site = weakref(site)
	_claim_job = job
	_claim_generation = generation
	_claim_item = item
	_claim_amount = amount
	return matches_claim(site, job, generation, item, amount)

func release_original(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	# Release is intentionally independent of power and dock availability.
	if not matches_claim(site, job, generation, item, amount) or _owner_ref.get_ref() != owner or job.state not in [ConstructionJob.State.PLANNED, ConstructionJob.State.QUEUED] or not job.i2b_guard_matches(owner, generation):
		return false
	if not _take(owner, &"release"):
		return false
	if mixed != null and not owner._c_launched and not _close_mixed():
		return false
	var released := false
	if _claim_token == freight.assigned.get("key"):
		freight.assigned = {}
		released = freight.cancel(self, _claim_token)
	else:
		_issuing_claim = _claim_token
		released = stock().release_drone_stock(_claim_token)
		_issuing_claim = null
	if not released:
		return false
	_claim_token = null
	_claim_site = null
	_claim_job = null
	_claim_generation = null
	_claim_item = null
	_claim_amount = 0
	return valid_ledger()

func withdraw_fixture_stock(owner: Node, amount: int) -> bool:
	# Test-only, explicitly accounted ordinary withdrawal, not construction
	# consumption. No additions/reseed or synthetic inventory writes.
	if not valid_ledger() or _owner_ref.get_ref() != owner or amount <= 0 or amount > stock().get_unreserved_amount(INGOT) or not _take(owner, &"withdraw"):
		return false
	if not stock().remove_item(INGOT, amount):
		return false
	_withdrawn += amount
	_expected_stock -= amount
	_expected_revision += 1
	return valid_ledger()

func snapshot() -> Dictionary:
	var inventory := stock()
	var result := {"ledger_valid": valid_ledger(), "seeded": _seeded, "withdrawn": _withdrawn, "expected_stock": _expected_stock, "expected_revision": _expected_revision, "physical": inventory.get_total_amount() if _live(inventory) else -1, "reserved": inventory.get_reserved_amount(INGOT) if _live(inventory) else -1, "unreserved": inventory.get_unreserved_amount(INGOT) if _live(inventory) else -1, "revision": inventory.get_mutation_revision() if _live(inventory) else -1, "owned_claim": _claim_amount, "picked": _picked_amount}
	if _owner_ref != null and _live(_owner_ref.get_ref()) and bool(_owner_ref.get_ref().call("_d_context")):
		result["return_reserved"] = inventory.get_reserved_return_space() if _live(inventory) else -1
		result["returned"] = _d_returned
		result["aux_balance"] = _d_aux_balance
	return result

# C-only exact original claim debit. Keep provenance after consumption.
# Transfer only at the exact paid location. Preserve the actual pickup
# revision and mission witnesses. No second Hub debit or new flight.
func adopt(controller: Node, site: ConstructionSite, generation: RefCounted) -> bool:
	var owner: Node = _owner_ref.get_ref()
	if not owner._c_busy or controller != owner._c_controller() or controller._active != &"launch" or not freight.matches(site, generation) or not matches_claim(site, site.job, generation, INGOT, _claim_amount):
		return false
	var record: Dictionary = freight.records[freight.assigned.key]
	var lot: Dictionary = record.lots[INGOT]
	if controller.staging().receive_original(controller, site, site.job, generation, INGOT, lot.amount) != lot.amount:
		return false
	if record.lots.has(ORE):
		mixed = MixedLoad.new()
		if not mixed.adopt(self, owner, site, generation, record.lots[ORE]):
			return false
	_picked_amount = lot.amount
	_d_pickup_revision = lot.revision
	_picked_receipt = {"site": weakref(site), "job": site.job, "generation": generation, "item": INGOT, "amount": lot.amount,
		"source": _stock_ref, "dock": _dock_ref, "stock_token": lot.token, "source_revision": lot.revision,
		"flight_token": controller._flight_token, "arrival": lot.arrival, "identity": record.identity}
	_picked_receipt.make_read_only()
	_expected_stock -= lot.amount
	freight.records.erase(_claim_token)
	freight.assigned = {}
	_claim_token = null
	_claim_site = null
	_claim_job = null
	_claim_generation = null
	_claim_item = null
	_claim_amount = 0
	return valid_ledger()

func consume_original_c(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	if not _owner_valid(owner) or not bool(owner.call("_c_context")) or _picked_amount != 0 or not matches_claim(site, job, generation, item, amount) or job.state != ConstructionJob.State.QUEUED or not job.i2b_guard_matches(owner, generation):
		return false
	var d_lease: RefCounted = null
	if bool(owner.call("_d_context")):
		var controller := owner.call("_c_controller") as Node
		if not _live(controller):
			return false
		d_lease = controller.get("_flight_token") as RefCounted
		if d_lease == null:
			return false
	if not _take(owner, &"pickup"):
		return false
	_issuing_claim = _claim_token
	var transferred := stock().consume_drone_stock_claim(_claim_token, item, amount)
	_issuing_claim = null
	if not transferred:
		return false
	_picked_receipt = {"site": weakref(site), "job": job, "generation": generation, "item": item, "amount": amount, "source": _stock_ref, "dock": _dock_ref, "stock_token": _claim_token, "source_revision": _expected_revision + 1}
	_picked_amount = amount
	if bool(owner.call("_d_context")):
		_d_pickup_revision = _expected_revision + 1
		_picked_receipt["flight_token"] = d_lease
		_picked_receipt.make_read_only()
	_expected_stock -= amount
	_expected_revision += 1
	_claim_token = null
	_claim_site = null
	_claim_job = null
	_claim_generation = null
	_claim_item = null
	_claim_amount = 0
	# True means actual debit happened, even if a subsequent ledger proof
	# fails. Caller must preserve real cargo and quarantine on bad proof.
	return true

func matches_picked(site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	if not valid_ledger() or _picked_receipt.is_empty() or _picked_amount != amount or amount <= 0 or not _live(site):
		return false
	return _picked_receipt.site.get_ref() == site and site.job == job and _picked_receipt.job == job and _picked_receipt.generation == generation and generation != null and _picked_receipt.item == item and _picked_receipt.amount == amount and _picked_receipt.source.get_ref() == stock() and _picked_receipt.dock.get_ref() == _dock_ref.get_ref()

var _d_released_return_tokens: Array[RefCounted] = []
var _d_return_token: RefCounted
var _d_returned: int = 0
var _d_pickup_revision: int = 0
var _d_return_receipt: Dictionary = {}
var _d_aux_balance: int = 0
var _d_aux_added: bool = false
var _d_aux_removed: bool = false

func _d_claim_valid(inventory: InventoryComponent) -> bool:
	if not inventory.enable_isolated_drone_return_claims and (_d_return_token != null or _d_returned != 0 or _d_aux_balance != 0 or not _d_return_receipt.is_empty() or not _d_released_return_tokens.is_empty()):
		return false
	if _d_return_token == null:
		return inventory._drone_return_claims.is_empty()
	return inventory._drone_return_claims.size() == 1 and inventory.has_drone_return_claim(_d_return_token, INGOT, _picked_amount) and _d_returned == 0 and _d_return_token not in _d_released_return_tokens

func d_reserve(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	if not _owner_valid(owner) or not bool(owner.call("_d_context")) or not matches_picked(site, job, generation, item, amount) or _d_return_token != null or _d_returned != 0 or not _take(owner, &"d_reserve"):
		return false
	var token := RefCounted.new()
	_issuing_claim = token
	var reserved := stock().reserve_drone_return_space(token, item, amount)
	_issuing_claim = null
	if not reserved:
		return false
	_d_return_token = token
	return true

func d_deposit(owner: Node, item: ItemDefinition, amount: int) -> bool:
	if not _owner_valid(owner) or not bool(owner.call("_d_context")) or not valid_ledger() or _d_return_token == null or _d_returned != 0 or item != INGOT or amount != _picked_amount or not _picked_receipt.has("flight_token") or _picked_receipt.flight_token == null or not _take(owner, &"d_deposit"):
		return false
	_issuing_claim = _d_return_token
	var transferred := stock().consume_drone_return_claim(_d_return_token, item, amount)
	_issuing_claim = null
	if not transferred:
		return false
	_d_return_receipt = {"flight_token": _picked_receipt.flight_token, "pickup_token": _picked_receipt.stock_token, "return_token": _d_return_token, "job": _picked_receipt.job, "generation": _picked_receipt.generation, "source": _stock_ref, "dock": _dock_ref, "item": item, "amount": amount, "credit_revision": construction_revision()}
	_d_return_receipt.make_read_only()
	_d_return_token = null
	_d_returned = amount
	_expected_stock += amount
	_expected_revision += 1
	# True reports actual credit even if the outer proof subsequently fails.
	return true

func d_aux(owner: Node, action: StringName) -> bool:
	if _owner_valid(owner) and bool(owner.call("u1a_capacity_fixture_active")):
		return _u1a_capacity_aux(owner, action)
	if not _owner_valid(owner) or not bool(owner.call("_d_context")) or not valid_ledger() or _d_return_token != null or _d_returned != 0 or _picked_amount != 5 or not _take(owner, action):
		return false
	if action == &"d_aux_add" and not _d_aux_added and _expected_stock == 10:
		var accepted := stock().add_item(INGOT, 26)
		_d_aux_balance += accepted
		_expected_stock += accepted
		if accepted > 0:
			_expected_revision += 1
		_d_aux_added = true
		return accepted == 26
	if action == &"d_aux_remove" and _d_aux_added and not _d_aux_removed and _expected_stock == 36:
		if not stock().remove_item(INGOT, 1):
			return false
		_d_aux_balance -= 1
		_expected_stock -= 1
		_expected_revision += 1
		_d_aux_removed = true
		return true
	return false

# Exact fixture only. After a real pickup from 15, adding 26 leaves
# one fewer free slot than required. Removing one permits exact return.
# Existing Press fixture remains unchanged. All physical mutations tracked.
func _u1a_capacity_aux(owner: Node, action: StringName) -> bool:
	if not _owner_valid(owner) or not bool(owner.call("u1a_capacity_fixture_active")) or not bool(owner.call("_d_context")) or not valid_ledger() or _d_return_token != null or _d_returned != 0 or _picked_amount != int(owner.call("u1a_active_amount")) or _i2c_base_stock != 15:
		return false
	if action == &"d_aux_add" and not _d_aux_added and _d_aux_balance == 0 and _expected_stock == 15 - _picked_amount and _take(owner, action):
		var accepted := stock().add_item(INGOT, 26)
		_d_aux_balance += accepted
		_expected_stock += accepted
		if accepted > 0:
			_expected_revision += 1
		_d_aux_added = true
		return accepted == 26
	if action == &"d_aux_remove" and _d_aux_added and not _d_aux_removed and _d_aux_balance == 26 and _expected_stock == 41 - _picked_amount and _take(owner, action):
		if not stock().remove_item(INGOT, 1):
			return false
		_d_aux_balance -= 1
		_expected_stock -= 1
		_expected_revision += 1
		_d_aux_removed = true
		return true
	return false

func d_release_return(owner: Node, item: ItemDefinition, amount: int) -> bool:
	if not _owner_valid(owner) or not bool(owner.call("_d_context")) or not valid_ledger() or _d_return_token == null or _d_returned != 0 or item != INGOT or amount != _picked_amount or not _take(owner, &"d_release"):
		return false
	_issuing_claim = _d_return_token
	var released := stock().has_drone_return_claim(_d_return_token, item, amount) and stock().release_drone_return_space(_d_return_token)
	_issuing_claim = null
	if not released:
		return false
	_d_released_return_tokens.append(_d_return_token)
	_d_return_token = null
	return true

# Rearm is an exact authority transaction, never a stock reseed.
func i2c_rearm(owner: Node, generation: RefCounted, receipt: Dictionary) -> bool:
	if not valid_ledger() or has_claim() or _d_return_token != null or _withdrawn != 0 or stock()._drone_stock_claims.size() != freight.claims() or not stock()._drone_return_claims.is_empty() or receipt.stock != _expected_stock or receipt.revision != _expected_revision or not bool(owner.call("i2c_take_rearm", self, generation, receipt, &"reservations")):
		return false
	if not _close_mixed():
		return false
	_i2c_base_stock = _expected_stock
	_picked_amount = 0
	_picked_receipt = {}
	_d_pickup_revision = 0
	_d_returned = 0
	_d_return_receipt = {}
	_d_aux_balance = 0
	_d_aux_added = false
	_d_aux_removed = false
	return valid_ledger()
