extends "res://scripts/ui/main_ordinary_construction_interaction_c5b_i2b.gd"

# Preserve the proven preview, geometry, catalog and alternate-route guards.
const INTERACTIVE_ROOT := "res://scenes/core/playable_main_ordinary_construction_c5b_i2c.tscn"
const DRIVER_PATH := "res://scripts/ui/main_ordinary_construction_driver_c5b_i2c.gd"

var _interactive_scope_latched: bool = false
var _interactive_startup: bool = false

func _ready() -> void:
	_interactive_startup = true
	var owner := get_parent().get_node_or_null("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	_interactive_scope_latched = is_instance_valid(owner) and owner._i2c_b_authored(true)
	super._ready()
	_interactive_startup = false

func _i2_scope() -> bool:
	if not _interactive_scope_latched:
		return false
	var root := get_parent()
	if not is_instance_valid(root) or root.scene_file_path != INTERACTIVE_ROOT or root.get_node_or_null("WorldInteraction") != self:
		return false
	var driver := root.get_node_or_null("InteractiveConstructionDriver")
	var script := driver.get_script() as Script if is_instance_valid(driver) else null
	var owner := root.get_node_or_null("OrdinaryConstructionAuthority") as MainOrdinaryConstructionAuthorityC5BI2B
	return script != null and script.resource_path == DRIVER_PATH and is_instance_valid(owner) and (owner._i2c_b_authored(true) if _interactive_startup else owner._i2c_b_context())

func _interactive_driver() -> Node:
	return get_parent().get_node_or_null("InteractiveConstructionDriver") if _i2_scope() else null

func _authorize_blueprint_site(site: ConstructionSite) -> bool:
	var driver := _interactive_driver()
	var ok := is_instance_valid(driver) and bool(driver.call("request_intent", self, site, &"authorize"))
	_i2_result(&"authorization_requested" if ok else &"authorization_denied")
	return ok

func _authorize_all_blueprint_sites() -> int:
	var owner := _i2_owner()
	return 1 if is_instance_valid(owner) and _authorize_blueprint_site(owner._original_site()) else 0

func _authorize_selected_blueprint_sites() -> int:
	return 0

func _cancel_blueprint_site(site: ConstructionSite) -> bool:
	var driver := _interactive_driver()
	var ok := is_instance_valid(driver) and bool(driver.call("request_intent", self, site, &"cancel"))
	_i2_result(&"cancel_requested" if ok else &"cancel_denied")
	return ok
