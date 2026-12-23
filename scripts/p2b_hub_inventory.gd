extends InventoryComponent

# Only the P2B Hub has this policy. Keep construction claim identities
# distinct from the single attended claim and use the same item dictionary.
const ORE := preload("res://data/items/test_ore.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
@onready var ledger: MainConstructionReservationsC5BI2B = $"../../ReservationVerification"
@onready var service: Node = $"../../HubCraft"
var _batch: RefCounted

func add_item(item: ItemDefinition, amount: int) -> int:
	if item == INGOT and amount == 15 and _mutation_revision == 0 and ledger._attempted and not ledger._seeded:
		return super.add_item(item, amount)
	if item == INGOT and ledger._writing_ingots:
		return super.add_item(item, amount)
	if item == ORE and ledger._writing_ore:
		return super.add_item(item, amount)
	return 0

func remove_item(_item: ItemDefinition, _amount: int) -> bool:
	# Construction debits only via the original token-based claim API.
	return false

func reserve_drone_stock(token: RefCounted, item: ItemDefinition, amount: int, minimum_retained: int = 0) -> bool:
	return token == ledger._issuing_claim and item in [INGOT, ORE] and super.reserve_drone_stock(token, item, amount, minimum_retained)

func reserve_drone_return_space(token: RefCounted, item: ItemDefinition, amount: int) -> bool:
	return token == ledger._issuing_claim and item in [INGOT, ORE] and super.reserve_drone_return_space(token, item, amount)

# Possession of an old or observed claim alone cannot move stock.
func consume_drone_stock_claim(token: RefCounted, item: ItemDefinition, amount: int) -> bool:
	return token == ledger._issuing_claim and super.consume_drone_stock_claim(token, item, amount)

func consume_drone_return_claim(token: RefCounted, item: ItemDefinition, amount: int) -> bool:
	return token == ledger._issuing_claim and super.consume_drone_return_claim(token, item, amount)

func release_drone_stock(token: RefCounted) -> bool:
	return token == ledger._issuing_claim and super.release_drone_stock(token)

func release_drone_return_space(token: RefCounted) -> bool:
	return token == ledger._issuing_claim and super.release_drone_return_space(token)

func get_reserved_amount(item: ItemDefinition) -> int:
	return super.get_reserved_amount(item) + (2 if item == ORE and _batch != null else 0)

func begin_batch(token: RefCounted, revision: int) -> bool:
	if _batch != null or token == null or not service.starting(token) or revision != _mutation_revision:
		return false
	if not ledger.valid_ledger() or get_unreserved_amount(ORE) < 2:
		return false
	_batch = token
	return true

func release_batch(token: RefCounted) -> void:
	if token == _batch:
		_batch = null

func exchange_batch(token: RefCounted, revision: int) -> bool:
	if token == null or token != _batch or token != ledger._finishing or revision != _mutation_revision:
		return false
	var remaining := get_amount(ORE) - 2
	if remaining < super.get_reserved_amount(ORE) or get_total_amount() - 2 + 1 + get_reserved_return_space() > max_capacity:
		return false
	if remaining == 0:
		items.erase(ORE)
	else:
		items[ORE] = remaining
	items[INGOT] = get_amount(INGOT) + 1
	_batch = null
	_mutation_revision += 1
	return true
