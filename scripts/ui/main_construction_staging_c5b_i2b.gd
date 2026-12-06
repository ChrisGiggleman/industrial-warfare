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
	if not _bound or not _owner_ok(owner) or _owner_ref.get_ref() != owner or not _live(site) or _site_ref.get_ref() != site or site.get_parent() != get_parent() or site.job != job or _job != job or _generation != generation or generation == null or site.target_definition != _definition or _item != item or _amount != amount:
		return false
	var receiver := marker()
	var buffer := inventory()
	if not _live(receiver) or not _live(buffer) or receiver.get_parent() != self or buffer.get_parent() != self or get_node_or_null("DeliveryReceiver") != receiver or get_node_or_null("StagedInventory") != buffer or get_child_count() != 2:
		return false
	if not transform.is_equal_approx(Transform3D.IDENTITY) or not receiver.global_transform.is_equal_approx(Transform3D(Basis.IDENTITY, _target)) or not _target.is_equal_approx(site.global_position + Vector3.UP * 2.0):
		return false
	return buffer.max_capacity == amount and not buffer.enable_isolated_drone_claims and not buffer.enable_isolated_drone_return_claims and buffer._drone_stock_claims.is_empty() and buffer._drone_return_claims.is_empty() and buffer.get_total_amount() == _received and buffer.get_amount(item) == _received and buffer.get_mutation_revision() == _revision and _received >= 0 and _received <= amount

func receive_original(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, item: ItemDefinition, amount: int) -> int:
	if not matches_original(owner, site, job, generation, item, _amount) or amount <= 0 or amount != _amount - _received or inventory().get_available_space() < amount:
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
