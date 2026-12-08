extends Node3D
class_name MainConstructionStagingC5BI2B

# Independent I2B1-C receiver. No transfer-from-source, conveyor, escrow,
# worker or reset API. World-owned so loss of a site does not free its stock.
@export var enable_physical_logistics_verification: bool = false
var _owner_ref: WeakRef
var _site_ref: WeakRef
var _job: ConstructionJob
var _generation: RefCounted
var _definition: BuildingDefinition
var _item: ItemDefinition
var _amount: int = 0
var _marker_ref: WeakRef
var _buffer_ref: WeakRef
var _target: Vector3
var _received: int = 0
var _revision: int = 0
var _bound: bool = false
# Historical delivery remains intact; escrow has independent custody evidence.
var _a_debited: int = 0
var _a_seal_token: RefCounted
var _a_debit_receipt: Dictionary = {}
var _a_rollback_receipt: Dictionary = {}

func _ready() -> void:
	set_process(false)
	set_physics_process(false)

func _live(n: Variant) -> bool:
	return is_instance_valid(n) and n is Node and n.is_inside_tree() and not n.is_queued_for_deletion()

func _owner_ok(owner: Node) -> bool:
	if not enable_physical_logistics_verification or not _live(self) or not _live(owner) or not _live(get_parent()) or get_parent().get_node_or_null("PhysicalLogisticsVerification") != owner or get_parent().get_node_or_null("PhysicalStagingVerification") != self or owner.get_parent() != get_parent() or is_processing() or is_physics_processing():
		return false
	var script := owner.get_script() as Script
	return script != null and script.resource_path == "res://scripts/ui/main_construction_logistics_c5b_i2b.gd" and bool(owner.call("exact_context"))

func pristine(owner: Node) -> bool:
	return _owner_ok(owner) and not _bound and get_child_count() == 0 and transform.is_equal_approx(Transform3D.IDENTITY)

func marker() -> Marker3D:
	return _marker_ref.get_ref() as Marker3D if _marker_ref != null else null

func inventory() -> InventoryComponent:
	return _buffer_ref.get_ref() as InventoryComponent if _buffer_ref != null else null

func bind_original(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	if not pristine(owner) or not _live(site) or site.get_parent() != get_parent() or job == null or site.job != job or job.state != ConstructionJob.State.QUEUED or generation == null or not is_instance_valid(item) or amount <= 0 or amount > 40:
		return false
	if not bool(owner.call("i2b_take_staging_permit", self, &"bind", item, amount)):
		return false
	_target = site.global_position + Vector3.UP * 2.0
	if not _target.is_finite():
		return false
	var receiver := Marker3D.new()
	receiver.name = "DeliveryReceiver"
	add_child(receiver)
	receiver.global_position = _target
	var buffer := InventoryComponent.new()
	buffer.name = "StagedInventory"
	buffer.max_capacity = amount
	add_child(buffer)
	_owner_ref = weakref(owner)
	_site_ref = weakref(site)
	_job = job
	_generation = generation
	_definition = site.target_definition
	_item = item
	_amount = amount
	_marker_ref = weakref(receiver)
	_buffer_ref = weakref(buffer)
	_bound = true
	if job.i2b_a_guarded():
		# Bind protection to this actual inventory identity, not its name.
		# Owner loss or reparenting does not reopen generic escrow admission.
		buffer.set_meta(&"i2b_a_protected_inventory_id", buffer.get_instance_id())
	return matches_original(owner, site, job, generation, item, amount)

func matches_original(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> bool:
	return _a_debited == 0 and _custody_matches(owner, site, job, generation, item, amount, _received)

func _custody_matches(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int, expected: int) -> bool:
	if not _bound or not _owner_ok(owner) or _owner_ref.get_ref() != owner or not _live(site) or _site_ref.get_ref() != site or site.get_parent() != get_parent() or site.job != job or _job != job or _generation != generation or generation == null or site.target_definition != _definition or _item != item or _amount != amount:
		return false
	var receiver := marker()
	var buffer := inventory()
	if not _live(receiver) or not _live(buffer) or receiver.get_parent() != self or buffer.get_parent() != self or get_node_or_null("DeliveryReceiver") != receiver or get_node_or_null("StagedInventory") != buffer or get_child_count() != 2:
		return false
	if not transform.is_equal_approx(Transform3D.IDENTITY) or not receiver.global_transform.is_equal_approx(Transform3D(Basis.IDENTITY, _target)) or not _target.is_equal_approx(site.global_position + Vector3.UP * 2.0):
		return false
	return buffer.max_capacity == amount and not buffer.enable_isolated_drone_claims and not buffer.enable_isolated_drone_return_claims and buffer._drone_stock_claims.is_empty() and buffer._drone_return_claims.is_empty() and buffer.get_total_amount() == expected and buffer.get_amount(item) == expected and buffer.get_mutation_revision() == _revision and _received >= 0 and _received <= amount

func receive_original(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> int:
	if _a_seal_token != null or not matches_original(owner, site, job, generation, item, _amount) or amount <= 0 or amount != _amount - _received or inventory().get_available_space() < amount:
		return 0
	if not bool(owner.call("i2b_take_staging_permit", self, &"unload", item, amount)):
		return 0
	# Actual synchronous credit. Return exactly what was accepted to the
	# worker, which debits only that amount; no callbacks or await.
	var accepted := inventory().add_item(item, amount)
	_received += accepted
	if accepted > 0:
		_revision += 1
	return accepted

static func i2b_a_protected_source(source: InventoryComponent) -> bool:
	return is_instance_valid(source) and source.has_meta(&"i2b_a_protected_inventory_id") and source.get_meta(&"i2b_a_protected_inventory_id") == source.get_instance_id()

func physical_amount() -> int:
	var buffer := inventory()
	return buffer.get_total_amount() if _live(buffer) else (-1 if _bound else 0)

func snapshot() -> Dictionary:
	var buffer := inventory()
	return {"bound": _bound, "physical": physical_amount(), "capacity": buffer.max_capacity if _live(buffer) else 0, "revision": buffer.get_mutation_revision() if _live(buffer) else -1, "received": _received}

# These mutation entrypoints stay closed until the exact authority supplies
# one-shot permits. Never synthesize quantities from a readiness flag.
func _a_authority_valid(authority: Node, token: RefCounted) -> bool:
	if not _bound or token == null or not _live(authority) or not _live(get_parent()) or get_parent().get_node_or_null("OrdinaryConstructionAuthority") != authority or authority.get_parent() != get_parent():
		return false
	var script := authority.get_script() as Script
	return script != null and script.resource_path == "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd" and authority.has_method("_a_context") and bool(authority.call("_a_context")) and _job != null and _job.i2b_a_guarded() and _job.i2b_guard_matches(authority, _generation)

func i2b_a_debit_for_seal(authority: Node, token: RefCounted) -> Dictionary:
	if not _a_authority_valid(authority, token) or _a_seal_token != null or _received != _amount or _amount <= 0:
		return {}
	var site := _site_ref.get_ref() as ConstructionSite
	var owner := _owner_ref.get_ref() as Node
	var buffer := inventory()
	if not matches_original(owner, site, _job, _generation, _item, _amount) or not i2b_a_protected_source(buffer) or _job.state != ConstructionJob.State.QUEUED:
		return {}
	if not authority.has_method("i2b_a_take_stage_permit") or not bool(authority.call("i2b_a_take_stage_permit", self, token, &"debit")):
		return {}
	var before := buffer.get_mutation_revision()
	if not buffer.remove_item(_item, _amount):
		return {}
	# Record an actual successful debit before any subsequent validation.
	# A revision discrepancy is retained as evidence, never silently repaired.
	_a_debited = _amount
	_a_seal_token = token
	_revision = before + 1
	_a_debit_receipt = {"token": token, "site_id": site.get_instance_id(), "job": _job, "generation": _generation, "definition": _definition, "item": _item, "amount": _amount, "buffer_id": buffer.get_instance_id(), "before_revision": before, "after_revision": buffer.get_mutation_revision()}
	_a_debit_receipt.make_read_only()
	return _a_debit_receipt

func i2b_a_matches_sealed(authority: Node, token: RefCounted) -> bool:
	if not _a_authority_valid(authority, token) or token != _a_seal_token or _a_debited != _amount or _received != _amount or _a_debit_receipt.is_empty() or not _a_debit_receipt.is_read_only() or not _a_rollback_receipt.is_empty():
		return false
	var buffer := inventory()
	return i2b_a_protected_source(buffer) and _a_debit_receipt.buffer_id == buffer.get_instance_id() and _a_debit_receipt.after_revision == _revision and _custody_matches(_owner_ref.get_ref() as Node, _site_ref.get_ref() as ConstructionSite, _job, _generation, _item, _amount, 0)

func i2b_a_rollback_debit(authority: Node, token: RefCounted) -> bool:
	# No retries, substitution, revision resets or compensation after publish.
	# Only the still-open original authority transaction may arm this permit.
	if not i2b_a_matches_sealed(authority, token):
		return false
	var buffer := inventory()
	if buffer.get_available_space() != _amount or not authority.has_method("i2b_a_take_stage_permit") or not bool(authority.call("i2b_a_take_stage_permit", self, token, &"rollback")):
		return false
	var before := buffer.get_mutation_revision()
	var credited := buffer.add_item(_item, _a_debited)
	_a_debited -= credited
	_revision = before + (1 if credited > 0 else 0)
	_a_rollback_receipt = {"token": token, "debit": _a_debit_receipt, "credited": credited, "outstanding": _a_debited, "before_revision": before, "after_revision": buffer.get_mutation_revision()}
	_a_rollback_receipt.make_read_only()
	return credited == _amount and _a_debited == 0 and matches_original(_owner_ref.get_ref() as Node, _site_ref.get_ref() as ConstructionSite, _job, _generation, _item, _amount)


func i2c_cancel_credit(authority: Node, recovery_token: RefCounted, seal_token: RefCounted) -> bool:
	if not i2b_a_matches_sealed(authority, seal_token) or not bool(authority.call("i2c_take_cancel_permit", self, recovery_token, &"stage_credit")):
		return false
	var buffer := inventory()
	var credited := buffer.add_item(_item, _amount)
	_revision += 1 if credited > 0 else 0
	_a_debited -= credited
	return credited == _amount and _a_debited == 0 and buffer.get_total_amount() == _amount and buffer.get_mutation_revision() == _revision

func i2c_cancel_pickup(authority: Node, token: RefCounted, site: ConstructionSite, job: ConstructionJob, generation: RefCounted) -> bool:
	if not _a_authority_valid(authority, token) or not _custody_matches(_owner_ref.get_ref() as Node, site, job, generation, _item, _amount, _amount) or _a_debited != 0 or not bool(authority.call("i2c_take_cancel_permit", self, token, &"stage_pickup")):
		return false
	if not inventory().remove_item(_item, _amount):
		return false
	_revision += 1
	_received = 0
	return true

func i2c_rearm(authority: Node, generation: RefCounted, receipt: Dictionary) -> bool:
	if not _bound or _generation != generation or _job != receipt.job or not _live(marker()) or not _live(inventory()) or physical_amount() != 0 or not inventory()._drone_stock_claims.is_empty() or not inventory()._drone_return_claims.is_empty() or inventory().get_mutation_revision() != _revision or not bool(authority.call("i2c_take_rearm", self, generation, receipt, &"staging")):
		return false
	# Empty, retired physical stage only; retain its original receipt in history.
	marker().free()
	inventory().free()
	_owner_ref = null
	_site_ref = null
	_job = null
	_generation = null
	_definition = null
	_item = null
	_amount = 0
	_marker_ref = null
	_buffer_ref = null
	_received = 0
	_revision = 0
	_bound = false
	_a_debited = 0
	_a_seal_token = null
	_a_debit_receipt = {}
	_a_rollback_receipt = {}
	return get_child_count() == 0
