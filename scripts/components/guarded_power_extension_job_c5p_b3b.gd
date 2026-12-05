extends ConstructionJob
class_name GuardedPowerExtensionJobC5PB3B

# Distinct opt-in subclass; ordinary jobs and the B2c Press are unchanged.
# B3-B2: one-shot scheduler grant and exact-owner advancement; ordinary entry points stay closed.
var _extension_owner: WeakRef

func configure(_duration: float, _power: bool = true, _materials: bool = true, _workers: bool = true) -> bool:
	return false

func configure_extension(controller: Node) -> bool:
	if _extension_owner != null or not is_instance_valid(controller) or not controller is PowerExtensionOwnerC5PB3B or not controller.job_configure_permitted(self):
		return false
	if not super.configure(6.0, false, true, true):
		return false
	_extension_owner = weakref(controller)
	return true

func authorize() -> bool:
	return false

func authorize_extension(controller: Node) -> bool:
	if _extension_owner == null or _extension_owner.get_ref() != controller or not is_instance_valid(controller) or not controller.job_authorize_permitted(self):
		return false
	return super.authorize()

func set_availability(power_available: bool, materials_available: bool, workers_available: bool) -> bool:
	if power_available or materials_available or workers_available:
		return false
	return super.set_availability(false, false, false)

func advance(_delta: float) -> void:
	pass

func set_work_multiplier(_multiplier: float) -> bool:
	return false

func grant_extension_slot(controller: Node, scheduler: Node) -> bool:
	if _extension_owner == null or _extension_owner.get_ref() != controller or state != State.QUEUED or not is_instance_valid(controller) or not controller is PowerExtensionOwnerC5PB3B or not controller.take_extension_slot(self, scheduler):
		return false
	# A real slot and a real sealed bill, not a synthetic power allocation.
	return super.set_availability(false, true, true) and state == State.CONSTRUCTING

func advance_extension(controller: Node, delta: float) -> bool:
	if _extension_owner == null or _extension_owner.get_ref() != controller or state != State.CONSTRUCTING or not is_finite(delta) or delta <= 0.0 or delta > 1.0 or not is_instance_valid(controller) or not controller is PowerExtensionOwnerC5PB3B or not controller.take_extension_work(self, delta):
		return false
	_lifecycle.advance(delta)
	return true
