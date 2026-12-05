extends Node3D

const SCOPE := preload("res://scenes/core/isolated_power_extension_c5p_b3.tscn")
const POLE_SCENE := preload("res://scenes/buildings/prototype_power_pole.tscn")
const HUB_SCENE := preload("res://scenes/buildings/prototype_main_hub.tscn")
const POLE := preload("res://data/buildings/prototype_power_pole.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
const INGOT := preload("res://data/items/test_ingot.tres")

func _ready() -> void:
	call_deferred("_checks")

func _fixture(enable: bool = true) -> Dictionary:
	var scope := SCOPE.instantiate() as Node3D
	add_child(scope)
	var hub := scope.get_node("MainHub") as PrototypePowerStructure
	var network := scope.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	var owner: Node = scope.get_node("ExtensionOwner")
	var policy := scope.get_node("ExtensionPolicy") as BoundedPowerExtensionPolicyC5PB3A
	assert(network.register_node(hub.get_power_node()))
	assert(not policy.enable_bounded_power_extensions)
	if enable:
		policy.enable_bounded_power_extensions = true
		assert(policy.configure(owner, hub, network))
	return {"scope": scope, "hub": hub, "network": network, "owner": owner, "policy": policy}

func _sync_physics() -> void:
	await get_tree().physics_frame
	await get_tree().process_frame
	await get_tree().physics_frame
	await get_tree().process_frame

func _at(x: float, z: float = 0.0, turns: int = 0) -> Transform3D:
	return Transform3D(Basis(Vector3.UP, float(turns) * PI / 2.0), Vector3(x, 0.0, z))

func _preview(x: Dictionary, placement: Transform3D, definition: BuildingDefinition = POLE) -> Dictionary:
	return x.policy.preview(x.owner, definition, placement)

func _pole(x: Dictionary, pos: Vector3, registered: bool = true) -> PrototypePowerStructure:
	var pole := POLE_SCENE.instantiate() as PrototypePowerStructure
	x.scope.add_child(pole)
	pole.global_position = pos
	if registered:
		assert(x.network.register_node(pole.get_power_node()))
	return pole

func _site(x: Dictionary, definition: BuildingDefinition, placement: Transform3D) -> ConstructionSite:
	var site := ConstructionSite.new()
	assert(site.setup_with_definition_job(definition))
	x.scope.add_child(site)
	site.global_transform = placement
	site.set_process(false)
	return site

func _checks() -> void:
	print("START C5P-B3-A bounded power extension placement: 12 labeled sections")
	var x: Dictionary = _fixture(false)
	await _sync_physics()
	assert(not x.policy.configure(x.owner, x.hub, x.network))
	assert(not _preview(x, _at(6.0)).allowed)
	x.policy.enable_bounded_power_extensions = true
	assert(not x.policy.configure(x.scope, x.hub, x.network))
	assert(x.policy.configure(x.owner, x.hub, x.network))
	assert(not x.policy.configure(x.owner, x.hub, x.network))
	x.policy.enable_bounded_power_extensions = false
	assert(x.policy.is_latched() and _preview(x, _at(6.0)).allowed)
	assert(not x.policy.preview(x.scope, POLE, _at(6.0)).allowed)
	print("PASS A: default off, exact owner, one-time configuration and immutable opt-in")

	assert(not _preview(x, _at(6.0), PRESS).allowed)
	var copied := POLE.duplicate() as BuildingDefinition
	assert(not _preview(x, _at(6.0), copied).allowed)
	assert(ConstructionMaterialBill.get_costs(POLE) == {INGOT: 2})
	assert(POLE.construction_seconds == 6.0 and POLE.footprint_tiles == Vector2i.ONE)
	var ordinary: ConstructionSite = _site(x, PRESS, _at(20.5, 0.5))
	assert(ordinary.job.authorize())
	assert(ordinary.job.get_wait_reasons().has(&"power"))
	ordinary.job.advance(1.0)
	assert(ordinary.job.get_progress() == 0.0)
	ordinary.free()
	print("PASS B: canonical pole only; ordinary production retains the power gate and exact pole bill")

	assert(_preview(x, _at(3.0)).allowed)
	assert(_preview(x, _at(6.0)).allowed)
	var outside: ConstructionSite = _site(x, POLE, _at(6.0))
	assert(not x.network.covers_site(outside))
	outside.free()
	await _sync_physics()
	var boundary: Dictionary = _preview(x, _at(8.0))
	assert(boundary.allowed and is_equal_approx(float(boundary.distance), 8.0) and is_equal_approx(float(boundary.limit), 8.0))
	assert(not _preview(x, _at(9.0)).allowed)
	x.hub.get_power_node().link_range = 6.0
	assert(_preview(x, _at(6.0)).allowed and not _preview(x, _at(7.0)).allowed)
	x.hub.get_power_node().link_range = 10.0
	assert(_preview(x, _at(8.0)).allowed and not _preview(x, _at(9.0)).allowed)
	x.hub.get_power_node().link_range = 8.0
	print("PASS C: outside coverage, exact link boundary and mutual endpoint minimum")

	for turns: int in range(4):
		assert(_preview(x, _at(6.0, 0.0, turns)).allowed)
	assert(_preview(x, _at(6.25)).reason == &"off_grid")
	assert(not _preview(x, Transform3D(Basis.IDENTITY, Vector3(INF, 0.0, 0.0))).allowed)
	assert(not _preview(x, Transform3D(Basis(Vector3.UP, 0.5), Vector3(6.0, 0.0, 0.0))).allowed)
	assert(not _preview(x, Transform3D(Basis.IDENTITY.scaled(Vector3(2.0, 1.0, 1.0)), Vector3(6.0, 0.0, 0.0))).allowed)
	assert(not _preview(x, Transform3D(Basis.IDENTITY, Vector3(6.0, 1.0, 0.0))).allowed)
	var planned: ConstructionSite = _site(x, POLE, _at(6.0))
	assert(_preview(x, _at(6.0)).reason == &"occupied_site")
	planned.free()
	await _sync_physics()
	print("PASS D: finite ground grid, quarter rotations and same-frame blueprint overlap")

	var obstacle := StaticBody3D.new()
	obstacle.collision_layer = 4
	var collision := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3.ONE
	collision.shape = box
	collision.position = Vector3.UP * 0.5
	obstacle.add_child(collision)
	x.scope.add_child(obstacle)
	obstacle.global_position = Vector3(6.0, 0.0, 0.0)
	await _sync_physics()
	assert(_preview(x, _at(6.0)).reason == &"occupied_body")
	assert(_preview(x, _at(7.0)).allowed)
	obstacle.free()
	await _sync_physics()
	assert(_preview(x, _at(6.0)).allowed)
	print("PASS E: real layer-three placement blocker and adjacent clear footprint")

	var relay: PrototypePowerStructure = _pole(x, Vector3(8.0, 0.0, 0.0))
	await _sync_physics()
	assert(not _preview(x, _at(16.0)).allowed)
	assert(not x.network.is_energized(relay.get_power_node()))
	assert(x.network.link_nodes(x.hub.get_power_node(), relay.get_power_node()))
	assert(_preview(x, _at(16.0)).anchor == relay)
	assert(not _preview(x, _at(17.0)).allowed)
	var nearest: Dictionary = _preview(x, _at(6.0))
	assert(nearest.anchor == relay)
	var tie: Dictionary = _preview(x, _at(4.0))
	var expected: PrototypePowerStructure = x.hub if x.hub.get_power_node().get_instance_id() < relay.get_power_node().get_instance_id() else relay
	assert(tie.anchor == expected)
	assert(x.network.unlink_nodes(x.hub.get_power_node(), relay.get_power_node()))
	assert(x.network.link_nodes(relay.get_power_node(), x.hub.get_power_node()))
	assert(_preview(x, _at(4.0)).anchor == expected)
	print("PASS F: explicit rooted relay path, sequential range and stable nearest-anchor selection")

	var child_count: int = x.scope.get_child_count()
	var nodes: int = x.network._nodes.size()
	var edges: int = x.network._edges.size()
	assert(x.hub.set_generator_enabled(false))
	assert(x.network.get_energized_nodes().is_empty())
	assert(_preview(x, _at(16.0)).anchor == relay)
	x.hub.set_service_enabled(false)
	relay.set_service_enabled(false)
	assert(x.network.get_operational_component(x.hub.get_power_node()).is_empty())
	assert(_preview(x, _at(16.0)).allowed)
	assert(x.network.get_energized_nodes().is_empty())
	assert(x.scope.get_child_count() == child_count and x.network._nodes.size() == nodes and x.network._edges.size() == edges)
	assert(not relay.get_power_node().is_source and relay.available_nameplate_generation() == 0)
	x.hub.set_service_enabled(true)
	relay.set_service_enabled(true)
	assert(x.hub.set_generator_enabled(true))
	print("PASS G: generator and service blackout physical proof without fabricated energy or topology")

	assert(x.network.unlink_nodes(x.hub.get_power_node(), relay.get_power_node()))
	assert(not _preview(x, _at(16.0)).allowed)
	var unfinished: ConstructionSite = _site(x, POLE, _at(8.0, 8.0))
	assert(unfinished.get_node_or_null("ConstructionPowerNetworkNode") == null)
	assert(not _preview(x, _at(8.0, 16.0)).allowed)
	unfinished.free()
	var fake := ConstructionPowerNetworkNode.new()
	x.scope.add_child(fake)
	fake.global_position = Vector3(0.0, 0.0, 8.0)
	fake.link_range = 8.0
	fake.operational = true
	assert(x.network.register_node(fake))
	assert(x.network.link_nodes(x.hub.get_power_node(), fake))
	assert(not _preview(x, _at(0.0, 16.0)).allowed)
	assert(x.network.unlink_nodes(x.hub.get_power_node(), fake))
	fake.free()
	var foreign := HUB_SCENE.instantiate() as PrototypePowerStructure
	x.scope.add_child(foreign)
	foreign.global_position = Vector3(0.0, 0.0, 8.0)
	assert(x.network.register_node(foreign.get_power_node()))
	assert(x.network.link_nodes(x.hub.get_power_node(), foreign.get_power_node()))
	await _sync_physics()
	assert(not _preview(x, _at(0.0, 16.0)).allowed)
	foreign.free()
	print("PASS H: disconnected island, unfinished blueprint, synthetic node and foreign hub denied")

	assert(x.network.link_nodes(x.hub.get_power_node(), relay.get_power_node()))
	var placement: Transform3D = _at(16.0)
	assert(x.policy.admit(x.owner, PRESS, placement) == null)
	assert(x.policy.admit(x.scope, POLE, placement) == null)
	var ticket: RefCounted = x.policy.admit(x.owner, POLE, placement)
	assert(ticket != null and x.policy.revalidate(x.owner, ticket, POLE, placement))
	assert(x.policy.admit(x.owner, POLE, _at(15.0)) == null)
	assert(not x.policy.revalidate(x.owner, RefCounted.new(), POLE, placement))
	assert(not x.policy.revalidate(x.scope, ticket, POLE, placement))
	assert(not x.policy.revalidate(x.owner, ticket, copied, placement))
	assert(not x.policy.revalidate(x.owner, ticket, POLE, _at(15.0)))
	print("PASS I: exact single placement pin, token, owner, definition and transform")

	assert(x.network.unlink_nodes(x.hub.get_power_node(), relay.get_power_node()))
	assert(not x.policy.revalidate(x.owner, ticket, POLE, placement))
	assert(x.network.link_nodes(x.hub.get_power_node(), relay.get_power_node()))
	assert(x.policy.revalidate(x.owner, ticket, POLE, placement))
	x.network._nodes.append(weakref(relay.get_power_node()))
	assert(not x.policy.revalidate(x.owner, ticket, POLE, placement))
	x.network._nodes.pop_back()
	relay.global_position = Vector3(9.0, 0.0, 0.0)
	assert(not x.policy.revalidate(x.owner, ticket, POLE, placement))
	assert(not _preview(x, placement).allowed)
	relay.global_position = Vector3(8.0, 0.0, 0.0)
	await _sync_physics()
	assert(x.policy.revalidate(x.owner, ticket, POLE, placement))
	var new_site: ConstructionSite = _site(x, POLE, placement)
	assert(not x.policy.revalidate(x.owner, ticket, POLE, placement))
	new_site.free()
	await _sync_physics()
	assert(x.policy.revalidate(x.owner, ticket, POLE, placement))
	var health: BuildingHealthComponent = relay.get_health()
	assert(health.take_damage(health.current_health) > 0)
	assert(not x.policy.revalidate(x.owner, ticket, POLE, placement))
	print("PASS J: pinned anchor and footprint rechecked; disconnect, duplicate registration, move and destruction fail closed")
	x.scope.free()
	await _sync_physics()

	x = _fixture()
	await _sync_physics()
	placement = _at(6.0)
	ticket = x.policy.admit(x.owner, POLE, placement)
	assert(ticket != null)
	var original_hub: PrototypePowerStructure = x.hub
	var original_node: ConstructionPowerNetworkNode = original_hub.get_power_node()
	original_hub.name = "OriginalHub"
	var replacement := HUB_SCENE.instantiate() as PrototypePowerStructure
	replacement.name = "MainHub"
	x.scope.add_child(replacement)
	assert(x.network.register_node(replacement.get_power_node()))
	assert(not x.policy.revalidate(x.owner, ticket, POLE, placement))
	replacement.free()
	original_hub.name = "MainHub"
	await _sync_physics()
	assert(x.policy.revalidate(x.owner, ticket, POLE, placement))
	original_node.link_range = 5.0
	assert(not x.policy.revalidate(x.owner, ticket, POLE, placement))
	original_node.link_range = 8.0
	var hub_health: BuildingHealthComponent = original_hub.get_health()
	assert(hub_health.take_damage(hub_health.current_health) > 0)
	assert(not x.policy.revalidate(x.owner, ticket, POLE, placement))
	assert(not _preview(x, placement).allowed)
	print("PASS K: replacement hub, changed range and destroyed root cannot authorize bootstrap")
	x.scope.free()
	await _sync_physics()

	var wrong_scope := Node3D.new()
	add_child(wrong_scope)
	var wrong_policy := BoundedPowerExtensionPolicyC5PB3A.new()
	wrong_policy.name = "ExtensionPolicy"
	wrong_scope.add_child(wrong_policy)
	wrong_policy.enable_bounded_power_extensions = true
	assert(not wrong_policy.configure(wrong_scope, null, null))
	wrong_scope.free()
	var main := (load("res://scenes/core/main.tscn") as PackedScene).instantiate()
	assert(main.get_node_or_null("ExtensionPolicy") == null)
	main.free()
	print("PASS L: foreign scope and Main remain outside extension authorization")
	print("C5P-B3-A PLACEMENT PASSED: 12/12 labeled sections")
