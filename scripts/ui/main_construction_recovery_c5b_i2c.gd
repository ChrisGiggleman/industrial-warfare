extends Node
class_name MainConstructionRecoveryC5BI2C

# Explicit opt-in fixture action boundary. No autonomous driver.
const ROOT := "res://scenes/core/playable_main_ordinary_construction_c5b_i2b.tscn"
const FIXTURE := "res://tests/main_ordinary_construction_recovery_c5b_i2c_test.tscn"
const FIXTURE_SCRIPT := "res://tests/main_ordinary_construction_recovery_c5b_i2c_test.gd"
@export var enable_recovery_verification: bool = false
var _enabled_at_start: bool = false
var _busy: bool = false
var _request_open: bool = false
var _owner: WeakRef
var _caller: WeakRef
var _site: WeakRef
var _action: StringName = &""
var _delta: float = 0.0

func _ready() -> void:
	_enabled_at_start = enable_recovery_verification
	set_process(false)
	set_physics_process(false)

func _live(node: Variant) -> bool:
	return is_instance_valid(node) and node is Node and node.is_inside_tree() and not node.is_queued_for_deletion()

func exact_context(owner: Node, caller: Node) -> bool:
	if _live(owner) and owner is MainOrdinaryConstructionAuthorityC5BI2B and bool(owner.get("enable_interactive_construction")):
		var world := get_parent()
		return _enabled_at_start and enable_recovery_verification and _live(self) and not is_processing() and not is_physics_processing() and _live(caller) and _live(world) and world.get_node_or_null("RecoveryVerification") == self and world.get_node_or_null("OrdinaryConstructionAuthority") == owner and world.get_node_or_null("InteractiveConstructionDriver") == caller and bool(owner.call("_i2c_b_context")) and bool(owner.call("_i2c_context"))
	if not _enabled_at_start or not enable_recovery_verification or not _live(self) or is_processing() or is_physics_processing() or not _live(owner) or not _live(caller) or caller != get_tree().current_scene:
		return false
	var root := get_parent()
	var fixture_script := caller.get_script() as Script
	var owner_script := owner.get_script() as Script
	return _live(root) and root.scene_file_path == ROOT and root.get_parent() == caller and root.get_node_or_null("OrdinaryConstructionAuthority") == owner and root.get_node_or_null("RecoveryVerification") == self and caller.scene_file_path == FIXTURE and fixture_script != null and fixture_script.resource_path == FIXTURE_SCRIPT and owner_script != null and owner_script.resource_path == "res://scripts/ui/main_ordinary_construction_authority_c5b_i2b.gd" and bool(owner.call("_i2c_context"))

func request(owner: Node, caller: Node, site: ConstructionSite, action: StringName, delta: float = 0.0) -> bool:
	if _busy or not exact_context(owner, caller) or (site == null and action not in [&"cancel_confirm", &"rearm"]) or (site != null and (not _live(site) or site.get_parent() != get_parent())):
		return false
	_busy = true
	_request_open = true
	_owner = weakref(owner)
	_caller = weakref(caller)
	_site = weakref(site) if site != null else null
	_action = action
	_delta = delta
	var method := "i2c_rearm_for_verification" if action == &"rearm" else ("i2c_cancel_action_for_verification" if String(action).begins_with("cancel_") else "i2c_power_action_for_verification")
	var ok := bool(owner.call(method, self, caller, site, action, delta)) and not _request_open
	_request_open = false
	_busy = false
	_owner = null
	_caller = null
	_site = null
	_action = &""
	_delta = 0.0
	return ok

func take_request(owner: Node, caller: Node, site: ConstructionSite, action: StringName, delta: float) -> bool:
	if not _busy or not _request_open or not exact_context(owner, caller) or _owner.get_ref() != owner or _caller.get_ref() != caller or (_site.get_ref() if _site != null else null) != site or action != _action or delta != _delta:
		return false
	_request_open = false
	return true
