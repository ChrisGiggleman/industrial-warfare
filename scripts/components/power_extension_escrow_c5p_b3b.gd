extends Node
class_name PowerExtensionEscrowC5PB3B

# Separate exact-site ledger. No implicit refund on a site signal or exit.
# B3-C will add guarded terminal recovery. Loss of identity retains custody.
const INGOT := preload("res://data/items/test_ingot.tres")
var _owner: WeakRef
var _site: WeakRef
var _job: ConstructionJob
var _buffer: WeakRef
var _receipt: RefCounted
var _held: int = 0
var _committed: bool = false
var _recovered: bool = false

func seal(owner: Node, site: ConstructionSite, buffer: InventoryComponent) -> RefCounted:
	if _receipt != null or not is_instance_valid(owner) or not owner is PowerExtensionOwnerC5PB3B or not owner.take_escrow_seal(self, site, buffer):
		return null
	if not buffer.remove_item(INGOT, 2):
		return null
	_owner = weakref(owner)
	_site = weakref(site)
	_job = site.job
	_buffer = weakref(buffer)
	_receipt = RefCounted.new()
	_held = 2
	return _receipt

func held_amount() -> int:
	return _held

func matches(owner: Node, receipt: RefCounted, site: ConstructionSite, job: ConstructionJob, buffer: InventoryComponent) -> bool:
	return _receipt != null and receipt == _receipt and _held == 2 and not _committed and _owner.get_ref() == owner and _site.get_ref() == site and _job == job and _buffer.get_ref() == buffer

func commit(owner: Node, receipt: RefCounted, built: Node3D) -> bool:
	if _receipt == null or receipt != _receipt or _held != 2 or _committed or not is_instance_valid(owner) or _owner.get_ref() != owner or not owner is PowerExtensionOwnerC5PB3B or not owner.take_escrow_commit(self, receipt, built):
		return false
	_held = 0
	_committed = true
	return true

func committed_amount() -> int:
	return 2 if _committed else 0

# Exact original sealed bill, even after the original site has been freed.
func matches_cancelled(owner: Node, receipt: RefCounted, job: ConstructionJob, buffer: InventoryComponent) -> bool:
	return _receipt != null and receipt == _receipt and _held == 2 and not _committed and not _recovered and _owner.get_ref() == owner and _job == job and job.state == ConstructionJob.State.CANCELLED and _buffer.get_ref() == buffer

# No inventory credit here: the original physically arrived logistics drone
# takes the entire bill in the same synchronous controller transaction.
func collect_cancelled(owner: Node, receipt: RefCounted, job: ConstructionJob, buffer: InventoryComponent) -> bool:
	if not matches_cancelled(owner, receipt, job, buffer) or not is_instance_valid(owner) or not owner is PowerExtensionOwnerC5PB3B or not owner.take_cancelled_escrow(self, receipt, job, buffer):
		return false
	_held = 0
	_recovered = true
	return true

func recovered_amount() -> int:
	return 2 if _recovered else 0

# A settled mission can retire its receipt, never an outstanding bill.
func reset_mission(owner: Node, ticket: RefCounted, old_job: ConstructionJob) -> bool:
	if not is_instance_valid(owner) or not owner is PowerExtensionOwnerC5PB3B or _held != 0 or not owner.sequential_reset_permitted(self, ticket, old_job):
		return false
	if _receipt != null and (_owner.get_ref() != owner or _job != old_job or not (_committed or _recovered)):
		return false
	_owner = null
	_site = null
	_job = null
	_buffer = null
	_receipt = null
	_committed = false
	_recovered = false
	return true
