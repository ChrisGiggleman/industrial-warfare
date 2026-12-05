extends Node
class_name PowerExtensionSlotSchedulerC5PB3B

# One finite physical infrastructure slot. No electrical allocation, no
# synthetic ready flags, no legacy Press scheduler or coordinator changes.
var _owner: WeakRef
var _job: ConstructionJob
var _builder: WeakRef
var _active: bool = false
var _grant_in_progress: bool = false

func grant(owner: Node, job: GuardedPowerExtensionJobC5PB3B, builder: Node3D) -> bool:
	if _active or _grant_in_progress or _job != null or not is_instance_valid(owner) or not owner is PowerExtensionOwnerC5PB3B or not owner.slot_admission_permitted(self, job, builder):
		return false
	_owner = weakref(owner)
	_job = job
	_builder = weakref(builder)
	_active = true
	_grant_in_progress = true
	var granted: bool = job.grant_extension_slot(owner, self)
	_grant_in_progress = false
	if not granted:
		revoke()
	return granted

func matches(owner: Node, job: ConstructionJob, builder: Node3D) -> bool:
	return _active and _owner != null and _owner.get_ref() == owner and _job == job and _builder != null and _builder.get_ref() == builder

func active_count() -> int:
	return 1 if _active and _job != null and _job.state == ConstructionJob.State.CONSTRUCTING else 0

func revoke() -> void:
	_active = false
	if _job != null:
		_job.set_availability(false, false, false)

func reset_mission(owner: Node, ticket: RefCounted, old_job: ConstructionJob) -> bool:
	if not is_instance_valid(owner) or not owner is PowerExtensionOwnerC5PB3B or _active or _grant_in_progress or not owner.sequential_reset_permitted(self, ticket, old_job):
		return false
	if _job != null and (_job != old_job or _owner == null or _owner.get_ref() != owner):
		return false
	_owner = null
	_job = null
	_builder = null
	return true
