extends Node
class_name MainConstructionEscrowC5BI2B2A

# Independent world-owned material custody. No refund, commit or reset API.
# A journal records actual debit liability before sealed publication.
@export var enable_escrow_verification: bool = false
var _enabled_at_start: bool = false
var _owner_ref: WeakRef
var _site_ref: WeakRef
var _job: ConstructionJob
var _generation: RefCounted
var _token: RefCounted
var _stage_ref: WeakRef
var _logistics_ref: WeakRef
var _journal: Dictionary = {}
var _sealed: Dictionary = {}
var _committed: Dictionary = {}
var _i2c_settlement: Dictionary = {}
var _fault: StringName = &""
var _busy: bool = false

func _ready() -> void:
	_enabled_at_start = enable_escrow_verification
	set_process(false)
	set_physics_process(false)

func _live(value: Variant) -> bool:
	return is_instance_valid(value) and value is Node and value.is_inside_tree() and not value.is_queued_for_deletion()

func exact_context() -> bool:
	if not _enabled_at_start or not enable_escrow_verification or not _live(self) or not _live(get_parent()) or get_parent().get_node_or_null("EscrowVerification") != self or is_processing() or is_physics_processing():
		return false
	var owner := get_parent().get_node_or_null("OrdinaryConstructionAuthority")
	if not _live(owner):
		return false
	var script := owner.get_script() as Script
	return script != null and script.resource_path == "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd" and owner.has_method("_a_context") and bool(owner.call("_a_context"))

func pristine() -> bool:
	return exact_context() and _token == null and _journal.is_empty() and _sealed.is_empty() and _fault == &"" and not _busy

func bind_original(owner: Node, site: ConstructionSite, job: ConstructionJob, generation: RefCounted, token: RefCounted) -> bool:
	if not pristine() or not _live(owner) or owner != get_parent().get_node_or_null("OrdinaryConstructionAuthority") or not _live(site) or site.get_parent() != get_parent() or site.job != job or job == null or not job.i2b_a_guarded() or job.state != ConstructionJob.State.QUEUED or generation == null or token == null or not job.i2b_guard_matches(owner, generation):
		return false
	var logistics := get_parent().get_node_or_null("PhysicalLogisticsVerification") as MainConstructionLogisticsC5BI2B
	var stage := get_parent().get_node_or_null("PhysicalStagingVerification") as MainConstructionStagingC5BI2B
	if not _live(logistics) or not _live(stage) or not logistics.i2b_a_delivered_parked_proof(owner) or logistics.staging() != stage:
		return false
	if not owner.has_method("i2b_a_take_escrow_permit") or not bool(owner.call("i2b_a_take_escrow_permit", self, token, &"bind")):
		return false
	_owner_ref = weakref(owner)
	_site_ref = weakref(site)
	_job = job
	_generation = generation
	_token = token
	_stage_ref = weakref(stage)
	_logistics_ref = weakref(logistics)
	if job._i2c_guard_latched:
		job.job_cancelled.connect(_i2c_observe_cancelled.bind(job, generation))
		job.job_completed.connect(_i2c_observe_job_completed.bind(job, generation))
		site.building_completed.connect(_i2c_observe_completed.bind(job, generation))
		site.tree_exiting.connect(_i2c_observe_site_exiting.bind(job, generation))
	else:
		job.job_cancelled.connect(_observe_cancelled)
		job.job_completed.connect(_observe_job_completed)
		site.building_completed.connect(_observe_completed)
		site.tree_exiting.connect(_observe_site_exiting)
	return true

func _bound_context(owner: Node, token: RefCounted, sealed_read: bool = false) -> bool:
	if not exact_context() or _owner_ref == null or _owner_ref.get_ref() != owner or token == null or token != _token or _job == null or _site_ref == null:
		return false
	var site := _site_ref.get_ref() as ConstructionSite
	var phase_ok := _job.state == ConstructionJob.State.QUEUED
	if sealed_read and _job.i2b2_b_guarded() and _job.state in [ConstructionJob.State.CONSTRUCTING, ConstructionJob.State.PAUSED]:
		phase_ok = owner.has_method("_i2b2_b_job_phase_matches") and bool(owner.call("_i2b2_b_job_phase_matches", site, _job))
	return _live(site) and site.job == _job and phase_ok and _job.i2b_guard_matches(owner, _generation) and _live(_stage_ref.get_ref()) and _live(_logistics_ref.get_ref())

func seal_original(owner: Node, token: RefCounted, rollback_trial: bool = false) -> bool:
	if not _bound_context(owner, token) or _busy or _fault != &"" or not _journal.is_empty() or not _sealed.is_empty():
		return false
	var logistics := _logistics_ref.get_ref() as MainConstructionLogisticsC5BI2B
	var stage := _stage_ref.get_ref() as MainConstructionStagingC5BI2B
	if not logistics.i2b_a_delivered_parked_proof(owner) or not owner.has_method("i2b_a_take_escrow_permit") or not bool(owner.call("i2b_a_take_escrow_permit", self, token, &"seal_rollback_trial" if rollback_trial else &"seal")):
		return false
	var helper := logistics._d_helper()
	var pickup := helper._picked_receipt
	if pickup.is_empty() or not pickup.is_read_only():
		return false
	_busy = true
	var site := _site_ref.get_ref() as ConstructionSite
	_journal = {"token": token, "site_id": site.get_instance_id(), "job": _job, "generation": _generation, "pickup": pickup, "item": stage._item, "amount": stage._amount, "stage_revision": stage.inventory().get_mutation_revision(), "liability": 0}
	_journal.make_read_only()
	var debit := stage.i2b_a_debit_for_seal(owner, token)
	if debit.is_empty():
		_fault = &"debit_denied"
		_busy = false
		return false
	# Preserve actual debit even if a later check fails. A fresh immutable
	# journal replaces the provisional record; the original pickup is unchanged.
	_journal = {"token": token, "site_id": site.get_instance_id(), "job": _job, "generation": _generation, "pickup": pickup, "debit": debit, "liability": stage._a_debited}
	_journal.make_read_only()
	if not stage.i2b_a_matches_sealed(owner, token):
		_fault = &"unproved_debit"
		_busy = false
		return false
	if rollback_trial:
		var restored := stage.i2b_a_rollback_debit(owner, token)
		_journal = {"token": token, "site_id": site.get_instance_id(), "job": _job, "generation": _generation, "pickup": pickup, "debit": debit, "rollback": stage._a_rollback_receipt, "liability": stage._a_debited}
		_journal.make_read_only()
		_fault = &"rolled_back" if restored else &"rollback_unproved"
		_busy = false
		return false
	_sealed = {"token": token, "escrow_id": get_instance_id(), "site_id": site.get_instance_id(), "job": _job, "generation": _generation, "item": debit.item, "amount": debit.amount, "pickup": pickup, "debit": debit}
	if helper.mixed != null:
		var extra := helper.mixed.seal(helper, token)
		if extra.is_empty():
			_fault = &"mixed_seal_unproved"
			_busy = false
			return false
		_sealed["ore"] = extra
	_sealed.make_read_only()
	if not logistics.i2b_a_accept_handoff(owner, token, _sealed):
		_fault = &"handoff_unproved"
		_busy = false
		return false
	_busy = false
	return matches_sealed(owner, token)

func matches_sealed(owner: Node, token: RefCounted) -> bool:
	if not _bound_context(owner, token, true) or _busy or _fault != &"" or not _committed.is_empty() or not _i2c_settlement.is_empty() or _sealed.is_empty() or not _sealed.is_read_only():
		return false
	var stage := _stage_ref.get_ref() as MainConstructionStagingC5BI2B
	var logistics := _logistics_ref.get_ref() as MainConstructionLogisticsC5BI2B
	return stage.i2b_a_matches_sealed(owner, token) and logistics.i2b_a_handoff_matches(owner, token, _sealed)

func snapshot() -> Dictionary:
	# Receipts and their nested dictionaries were individually made read-only.
	return {"bound": _token != null, "journal": _journal, "sealed": _sealed, "sealed_amount": int(_sealed.get("amount", 0)) if _committed.is_empty() and _i2c_settlement.is_empty() else 0, "settlement": _i2c_settlement, "committed": _committed, "committed_amount": int(_committed.get("amount", 0)), "pending_liability": int(_journal.get("liability", 0)) if _sealed.is_empty() else 0, "fault": _fault}

func _record_lifecycle_fault(reason: StringName) -> void:
	# Preserve the first unexpected lifecycle event. No refund/commit/reset.
	if _fault == &"":
		_fault = reason
	var owner := _owner_ref.get_ref() as Node if _owner_ref != null else null
	if _live(owner) and owner.has_method("_a_observe_escrow_fault"):
		owner.call("_a_observe_escrow_fault", self, _token, _fault)

func _observe_cancelled() -> void:
	var owner := _owner_ref.get_ref() as Node if _owner_ref != null else null
	if not _i2c_settlement.is_empty() and _live(owner) and bool(owner.call("i2c_cancel_escrow_event", self, _token, &"cancelled")):
		return
	_record_lifecycle_fault(&"unexpected_cancellation")

func _observe_completed(building: Node3D) -> void:
	if not _i2b2_c_expected(&"building", building):
		_record_lifecycle_fault(&"unexpected_completion")

func _observe_site_exiting() -> void:
	var owner := _owner_ref.get_ref() as Node if _owner_ref != null else null
	if not _i2c_settlement.is_empty() and _live(owner) and bool(owner.call("i2c_cancel_escrow_event", self, _token, &"site_exit")):
		return
	if not _i2b2_c_expected(&"site_exit", null):
		_record_lifecycle_fault(&"unexpected_site_exit")

func _observe_job_completed() -> void:
	if not _i2b2_c_expected(&"job", null):
		_record_lifecycle_fault(&"unexpected_completion")


func _i2b2_c_expected(event: StringName, building: Node3D) -> bool:
	var owner := _owner_ref.get_ref() as Node if _owner_ref != null else null
	return _live(owner) and _job != null and _job.i2b2_c_guarded() and _fault == &"" and bool(owner.call("i2b2_c_accept_escrow_event", self, _token, event, building))

func commit_original(owner: Node, token: RefCounted, site: ConstructionSite, building: Node3D) -> bool:
	if not exact_context() or _busy or _fault != &"" or not _committed.is_empty() or _sealed.is_empty() or not _sealed.is_read_only() or _owner_ref == null or _owner_ref.get_ref() != owner or token == null or token != _token or _site_ref == null or _site_ref.get_ref() != site or not _live(site) or not _live(building) or site._completed_building != building or site.job != _job or _job == null or not _job.i2b2_c_guarded() or not _job.i2b_guard_matches(owner, _generation) or not _job.is_complete():
		return false
	var stage := _stage_ref.get_ref() as MainConstructionStagingC5BI2B
	var logistics := _logistics_ref.get_ref() as MainConstructionLogisticsC5BI2B
	if not _live(stage) or not _live(logistics) or not stage.i2b_a_matches_sealed(owner, token) or not logistics.i2b_a_handoff_matches(owner, token, _sealed):
		return false
	if not bool(owner.call("i2b2_c_take_escrow_commit", self, token, site, building)):
		return false
	if _sealed.has("ore") and not logistics._d_helper().mixed.commit(logistics._d_helper(), _sealed.ore):
		return false
	_committed = {"sealed": _sealed, "token": token, "site_id": site.get_instance_id(), "job": _job, "generation": _generation, "building_id": building.get_instance_id(), "transform": building.global_transform, "item": _sealed.item, "amount": _sealed.amount}
	_committed.make_read_only()
	return true

func matches_committed(owner: Node, token: RefCounted, receipt: Dictionary) -> bool:
	return exact_context() and _fault == &"" and not _busy and _owner_ref != null and _owner_ref.get_ref() == owner and token != null and token == _token and not _committed.is_empty() and _committed.is_read_only() and receipt.is_read_only() and receipt == _committed and _sealed.is_read_only() and _committed.sealed == _sealed and _committed.job == _job and _committed.generation == _generation and _committed.amount == int(owner.call("u1a_active_amount")) and _job != null and _job.is_complete()


func i2c_settle_cancel(owner: Node, recovery_token: RefCounted, seal_token: RefCounted) -> bool:
	if not _i2c_settlement.is_empty() or not matches_sealed(owner, seal_token) or not bool(owner.call("i2c_take_cancel_permit", self, recovery_token, &"settle")):
		return false
	var stage := _stage_ref.get_ref() as MainConstructionStagingC5BI2B
	if not bool(owner.call("i2c_arm_stage_credit", self, recovery_token)):
		return false
	if not stage.i2c_cancel_credit(owner, recovery_token, seal_token):
		return false
	_i2c_settlement = {"sealed": _sealed, "recovery_token": recovery_token, "amount": _sealed.amount, "buffer_revision": stage.inventory().get_mutation_revision()}
	_i2c_settlement.make_read_only()
	return true

func i2c_rearm(owner: Node, generation: RefCounted, receipt: Dictionary) -> bool:
	if not exact_context() or _busy or _fault != &"" or (_token != null and (_generation != generation or _job != receipt.job or (_committed.is_empty() and _i2c_settlement.is_empty()))) or not bool(owner.call("i2c_take_rearm", self, generation, receipt, &"escrow")):
		return false
	if _job != null:
		var cancel_cb := _i2c_observe_cancelled.bind(_job, _generation)
		var complete_cb := _i2c_observe_job_completed.bind(_job, _generation)
		if _job.job_cancelled.is_connected(cancel_cb):
			_job.job_cancelled.disconnect(cancel_cb)
		if _job.job_completed.is_connected(complete_cb):
			_job.job_completed.disconnect(complete_cb)
		if _job.job_cancelled.is_connected(_observe_cancelled):
			_job.job_cancelled.disconnect(_observe_cancelled)
		if _job.job_completed.is_connected(_observe_job_completed):
			_job.job_completed.disconnect(_observe_job_completed)
	_owner_ref = null
	_site_ref = null
	_job = null
	_generation = null
	_token = null
	_stage_ref = null
	_logistics_ref = null
	_journal = {}
	_sealed = {}
	_committed = {}
	_i2c_settlement = {}
	return pristine()

func _i2c_observe_cancelled(job: ConstructionJob, generation: RefCounted) -> void:
	if job == _job and generation == _generation:
		_observe_cancelled()

func _i2c_observe_job_completed(job: ConstructionJob, generation: RefCounted) -> void:
	if job == _job and generation == _generation:
		_observe_job_completed()

func _i2c_observe_completed(building: Node3D, job: ConstructionJob, generation: RefCounted) -> void:
	if job == _job and generation == _generation:
		_observe_completed(building)

func _i2c_observe_site_exiting(job: ConstructionJob, generation: RefCounted) -> void:
	if job == _job and generation == _generation:
		_observe_site_exiting()
