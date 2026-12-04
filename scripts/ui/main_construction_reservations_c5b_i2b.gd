extends Node
class_name MainConstructionReservationsC5BI2B

# I2B1-B only. Inventory claims are real, never consumed here.
# No movement, allocation, staging, escrow, or independent process driver.
@export var enable_reservation_verification: bool = false
const INGOT := preload("res://data/items/test_ingot.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const OWNER_SCRIPT := "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd"
const DOCK_POSITION := Vector3(0, 2, 0)
var _attempted: bool = false
var _seeded: bool = false
var _owner_ref: WeakRef
var _hub_ref: WeakRef
var _stock_ref: WeakRef
var _dock_ref: WeakRef
var _expected_stock: int = 0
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
	if definition != PRESS or definition.construction_materials.size() != 1:
		return {}
	var line := definition.construction_materials[0]
	if not is_instance_valid(line) or line.item != INGOT or line.amount <= 0 or line.amount > 40:
		return {}
	return {"line": line, "item": line.item, "amount": line.amount}

func pristine_services(owner: Node, hub: PrototypePowerStructure, stock: InventoryComponent, dock: PrototypeDroneStorageDock) -> bool:
	return _owner_valid(owner) and _live(hub) and _live(stock) and _live(dock) and hub.get_parent() == get_parent() and hub == get_parent().get_node_or_null("MainHub") and stock.get_parent() == hub and stock == hub.get_node_or_null("InventoryComponent") and dock.get_parent() == hub and dock == hub.get_node_or_null("ReservationPickupDock") and dock.transform.is_equal_approx(Transform3D(Basis.IDENTITY, DOCK_POSITION)) and dock.enable_isolated_dock and dock.allow_pickup and not dock.allow_returns and dock.minimum_retained == 0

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
	_expected_stock = 15
	_expected_revision = 1
	_seeded = true
	return valid_ledger()

func stock() -> InventoryComponent:
	return _stock_ref.get_ref() as InventoryComponent if _stock_ref != null else null

func valid_ledger() -> bool:
	if not _seeded or _owner_ref == null or _hub_ref == null or _stock_ref == null or _dock_ref == null:
		return false
	var owner := _owner_ref.get_ref() as Node
	var hub := _hub_ref.get_ref() as PrototypePowerStructure
	var inventory := stock()
	var dock := _dock_ref.get_ref() as PrototypeDroneStorageDock
	if not pristine_services(owner, hub, inventory, dock) or not hub.has_meta(&"iw_prototype_starter_stock_seeded") or inventory.max_capacity != 40 or not inventory.enable_isolated_drone_claims or inventory.enable_isolated_drone_return_claims or not inventory._drone_return_claims.is_empty():
		return false
	if _expected_stock != 15 - _withdrawn - _picked_amount or inventory.get_total_amount() != _expected_stock or inventory.get_amount(INGOT) != _expected_stock or inventory.get_mutation_revision() != _expected_revision:
		return false
	if _picked_amount != 0:
		if not bool(owner.call("_c_context")) or _picked_receipt.is_empty() or _picked_receipt.amount != _picked_amount or _picked_receipt.item != INGOT or _picked_receipt.stock_token == null or _picked_receipt.source_revision != _expected_revision or _claim_token != null:
			return false
	elif not _picked_receipt.is_empty():
		return false
	if _claim_token == null:
		return inventory._drone_stock_claims.is_empty() and _claim_amount == 0 and _claim_job == null and _claim_generation == null and _claim_site == null and _claim_item == null
	return inventory._drone_stock_claims.size() == 1 and inventory.has_drone_stock_claim(_claim_token, _claim_item, _claim_amount) and _claim_item == INGOT and _claim_amount > 0 and _expected_stock >= _claim_amount and _claim_site != null and _claim_job != null and _claim_generation != null

func has_claim() -> bool:
	return _claim_token != null

func matches_claim(site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	return valid_ledger() and _claim_token != null and _live(site) and _claim_site.get_ref() == site and site.job == job and _claim_job == job and _claim_generation == generation and generation != null and _claim_item == item and _claim_amount == amount

func reserve_original(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	if not valid_ledger() or _picked_amount != 0 or _owner_ref.get_ref() != owner or _claim_token != null or not _live(site) or site.get_parent() != get_parent() or site.job != job or job == null or job.state != ConstructionJob.State.PLANNED or not job.i2b_guard_matches(owner, generation):
		return false
	var bill := read_bill(site.target_definition)
	var dock := _dock_ref.get_ref() as PrototypeDroneStorageDock
	if bill.is_empty() or bill.item != item or bill.amount != amount or not dock.available or stock().get_unreserved_amount(item) < amount + dock.minimum_retained:
		return false
	if not _take(owner, &"reserve"):
		return false
	var token := RefCounted.new()
	if not stock().reserve_drone_stock(token, item, amount, dock.minimum_retained):
		return false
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
	if not stock().release_drone_stock(_claim_token):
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
	return {"ledger_valid": valid_ledger(), "seeded": _seeded, "withdrawn": _withdrawn, "expected_stock": _expected_stock, "expected_revision": _expected_revision, "physical": inventory.get_total_amount() if _live(inventory) else -1, "reserved": inventory.get_reserved_amount(INGOT) if _live(inventory) else -1, "unreserved": inventory.get_unreserved_amount(INGOT) if _live(inventory) else -1, "revision": inventory.get_mutation_revision() if _live(inventory) else -1, "owned_claim": _claim_amount, "picked": _picked_amount}

# C-only exact original claim debit. Keep provenance after consumption.
func consume_original_c(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	if not _owner_valid(owner) or not bool(owner.call("_c_context")) or _picked_amount != 0 or not matches_claim(site, job, generation, item, amount) or job.state != ConstructionJob.State.QUEUED or not job.i2b_guard_matches(owner, generation):
		return false
	if not _take(owner, &"pickup"):
		return false
	if not stock().consume_drone_stock_claim(_claim_token, item, amount):
		return false
	_picked_receipt = {"site": weakref(site), "job": job, "generation": generation, "item": item, "amount": amount, "source": _stock_ref, "dock": _dock_ref, "stock_token": _claim_token, "source_revision": _expected_revision + 1}
	_picked_amount = amount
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
