extends Node
class_name BoundedPowerExtensionPolicyC5PB3A

# B3-A: physical placement authorization only. No job, allocation, inventory,
# worker, network mutation, or new power source. Never installed in Main.
const SCOPE := "res://scenes/core/isolated_power_extension_c5p_b3.tscn"
const HUB_SCENE := preload("res://scenes/buildings/prototype_main_hub.tscn")
const POLE_SCENE := preload("res://scenes/buildings/prototype_power_pole.tscn")
const POLE := preload("res://data/buildings/prototype_power_pole.tres")
const INGOT := preload("res://data/items/test_ingot.tres")
const LINK_EPSILON: float = 0.0001
const PLACEMENT_INSET: float = 0.02
const BLOCKER_MASK: int = 4

@export var enable_bounded_power_extensions: bool = false
var _latched: bool = false
var _owner: WeakRef
var _scope: WeakRef
var _network: WeakRef
var _hub: WeakRef
var _hub_node: WeakRef
var _hub_health: WeakRef
var _scope_transform: Transform3D
var _hub_transform: Transform3D
var _hub_node_transform: Transform3D
var _candidate_range: float = 0.0
var _candidate_offset: Vector3 = Vector3.ZERO
var _ticket: RefCounted
var _pin: Dictionary = {}
var _owned_site: WeakRef
var _owned_job: ConstructionJob
var _owned_body: WeakRef
var _owned_collision: WeakRef
var _sequential_latched: bool = false
var _completed_relays: Dictionary = {}

func _live(value: Variant) -> bool:
	return is_instance_valid(value) and value is Node and value.is_inside_tree() and not value.is_queued_for_deletion()

func _exact_scope(scope: Node3D) -> bool:
	return _live(self) and _live(scope) and scope.scene_file_path == SCOPE and get_parent() == scope and scope.get_node_or_null("ExtensionPolicy") == self

func _canonical(definition: BuildingDefinition) -> bool:
	return is_instance_valid(definition) and definition == POLE and definition.building_scene == POLE_SCENE and definition.building_id == &"prototype_power_pole" and definition.footprint_tiles == Vector2i.ONE and definition.construction_seconds == 6.0 and ConstructionMaterialBill.get_costs(definition) == {INGOT: 2}

func _registered_once(network: ConstructionPowerCoverageNetwork, node: ConstructionPowerNetworkNode) -> bool:
	if not _live(network) or not _live(node):
		return false
	var count: int = 0
	for entry: WeakRef in network._nodes:
		if entry.get_ref() == node:
			count += 1
	return count == 1

# Only completed scene instances directly in the isolated scope qualify.
# A raw network node, preview, nested prototype, or foreign hub cannot anchor.
# Electrical service/online flags are deliberately NOT physical proof.
func _physical_node(scope: Node3D, hub: PrototypePowerStructure, network: ConstructionPowerCoverageNetwork, node: ConstructionPowerNetworkNode) -> bool:
	if not _registered_once(network, node):
		return false
	var structure := node.get_parent() as PrototypePowerStructure
	if not _live(structure) or structure.get_parent() != scope or structure.is_in_group("construction_preview") or structure.get_power_node() != node or not structure.global_transform.is_finite() or not node.global_transform.is_finite():
		return false
	if not is_finite(node.link_range) or node.link_range <= 0.0 or not is_finite(node.coverage_radius) or node.coverage_radius <= 0.0:
		return false
	var health: BuildingHealthComponent = structure.get_health()
	if not _live(health) or health.get_parent() != structure or not health.is_intact():
		return false
	if structure == hub:
		return structure.scene_file_path == HUB_SCENE.resource_path and structure.rated_generation > 0
	return structure.scene_file_path == POLE_SCENE.resource_path and structure.rated_generation == 0 and (not _sequential_latched or _relay_provenance_valid(structure, node))

func configure(owner: Node, hub: PrototypePowerStructure, network: ConstructionPowerCoverageNetwork) -> bool:
	if _latched or not enable_bounded_power_extensions:
		return false
	var scope := get_parent() as Node3D
	if not _exact_scope(scope) or not _live(owner) or owner != scope.get_node_or_null("ExtensionOwner") or owner.get_parent() != scope or not _live(hub) or hub != scope.get_node_or_null("MainHub") or hub.get_parent() != scope or not _live(network) or network != scope.get_node_or_null("PowerNetwork") or network.get_parent() != scope:
		return false
	if not scope.global_transform.is_finite() or not _canonical(POLE) or not _physical_node(scope, hub, network, hub.get_power_node()):
		return false
	# Read the actual canonical endpoint configuration without entering the
	# prototype into the world, registering a node or running its _ready.
	var prototype := POLE_SCENE.instantiate() as PrototypePowerStructure
	if prototype == null:
		return false
	var candidate: ConstructionPowerNetworkNode = prototype.get_power_node()
	var valid: bool = is_instance_valid(candidate) and is_finite(candidate.link_range) and candidate.link_range > 0.0 and candidate.position.is_finite() and prototype.rated_generation == 0
	if valid:
		_candidate_range = candidate.link_range
		_candidate_offset = candidate.position
	prototype.free()
	if not valid:
		return false
	_owner = weakref(owner)
	_scope = weakref(scope)
	_network = weakref(network)
	_hub = weakref(hub)
	_hub_node = weakref(hub.get_power_node())
	_hub_health = weakref(hub.get_health())
	_scope_transform = scope.global_transform
	_hub_transform = hub.global_transform
	_hub_node_transform = hub.get_power_node().global_transform
	_latched = true
	return true

func is_latched() -> bool:
	return _latched

func _root_valid(owner: Node) -> bool:
	if not _latched or not _live(owner) or _owner.get_ref() != owner:
		return false
	var scope := _scope.get_ref() as Node3D
	var hub := _hub.get_ref() as PrototypePowerStructure
	var network := _network.get_ref() as ConstructionPowerCoverageNetwork
	var node := _hub_node.get_ref() as ConstructionPowerNetworkNode
	if not _exact_scope(scope) or owner != scope.get_node_or_null("ExtensionOwner") or owner.get_parent() != scope or not scope.global_transform.is_equal_approx(_scope_transform) or not _live(hub) or hub != scope.get_node_or_null("MainHub") or not _live(network) or network != scope.get_node_or_null("PowerNetwork") or network.get_parent() != scope:
		return false
	return _physical_node(scope, hub, network, node) and hub.get_power_node() == node and hub.get_health() == _hub_health.get_ref() and hub.global_transform.is_equal_approx(_hub_transform) and node.global_transform.is_equal_approx(_hub_node_transform)

func _distance(a: Vector3, b: Vector3) -> float:
	return Vector2(a.x - b.x, a.z - b.z).length()

func _edge_once(network: ConstructionPowerCoverageNetwork, a: ConstructionPowerNetworkNode, b: ConstructionPowerNetworkNode) -> bool:
	var count: int = 0
	for edge: Dictionary in network._edges:
		var left: Variant = edge["a"].get_ref()
		var right: Variant = edge["b"].get_ref()
		if (left == a and right == b) or (left == b and right == a):
			count += 1
	return count == 1

# Independent physical root traversal, never a replacement for the existing
# energized or operational component queries. No inferred links from overlap.
func _rooted_nodes(owner: Node) -> Array[ConstructionPowerNetworkNode]:
	var result: Array[ConstructionPowerNetworkNode] = []
	if not _root_valid(owner):
		return result
	var scope := _scope.get_ref() as Node3D
	var hub := _hub.get_ref() as PrototypePowerStructure
	var network := _network.get_ref() as ConstructionPowerCoverageNetwork
	var root := _hub_node.get_ref() as ConstructionPowerNetworkNode
	var pending: Array[ConstructionPowerNetworkNode] = [root]
	while not pending.is_empty():
		var current: ConstructionPowerNetworkNode = pending.pop_front()
		if result.has(current) or not _physical_node(scope, hub, network, current):
			continue
		result.append(current)
		for edge: Dictionary in network._edges:
			var left := edge["a"].get_ref() as ConstructionPowerNetworkNode
			var right := edge["b"].get_ref() as ConstructionPowerNetworkNode
			var next: ConstructionPowerNetworkNode = null
			if left == current:
				next = right
			elif right == current:
				next = left
			if next == null or next == current or result.has(next) or pending.has(next) or not _physical_node(scope, hub, network, next):
				continue
			if _sequential_latched and not _approved_relay_edge(current, next):
				continue
			if not _edge_once(network, current, next):
				continue
			if _distance(current.global_position, next.global_position) <= minf(current.link_range, next.link_range) + LINK_EPSILON:
				pending.append(next)
	return result

func _turns(placement: Transform3D) -> int:
	if not placement.is_finite():
		return -1
	for turns: int in range(4):
		if placement.basis.is_equal_approx(Basis(Vector3.UP, float(turns) * PI / 2.0)):
			return turns
	return -1

# Mirrors WorldInteraction._blueprint_placement_clear's existing grid,
# reserved-footprint and layer-3 physics blocker checks. No caller-supplied
# "clear" boolean. B3-A creates no site, so no self-exclusion is allowed.
func _placement_reason(scope: Node3D, definition: BuildingDefinition, placement: Transform3D, own_site: ConstructionSite = null, completed_body: StaticBody3D = null) -> StringName:
	var turns: int = _turns(placement)
	if turns < 0 or absf(placement.origin.y - scope.global_position.y) > PLACEMENT_INSET:
		return &"invalid_geometry"
	var footprint: Vector2i = FactoryGrid.rotated_footprint(definition.footprint_tiles, turns)
	var origin: Vector3 = FactoryGrid.snap_building_origin(placement.origin, footprint)
	if _distance(origin, placement.origin) > PLACEMENT_INSET:
		return &"off_grid"
	for candidate: Node in get_tree().get_nodes_in_group("construction_sites"):
		var site := candidate as ConstructionSite
		if not _live(site) or not scope.is_ancestor_of(site) or site == own_site:
			continue
		var other_turns: int = _turns(site.global_transform)
		if other_turns < 0 or site.footprint.x <= 0 or site.footprint.y <= 0:
			return &"invalid_occupied_geometry"
		var other: Vector2i = FactoryGrid.rotated_footprint(site.footprint, other_turns)
		if absf(site.global_position.x - placement.origin.x) < float(other.x + footprint.x) * 0.5 - PLACEMENT_INSET and absf(site.global_position.z - placement.origin.z) < float(other.y + footprint.y) * 0.5 - PLACEMENT_INSET:
			return &"occupied_site"
	var world: World3D = scope.get_world_3d()
	if world == null or world.direct_space_state == null:
		return &"physics_unavailable"
	var shape := BoxShape3D.new()
	shape.size = Vector3(float(footprint.x) - 0.04, 0.56, float(footprint.y) - 0.04)
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = shape
	query.transform = Transform3D(Basis.IDENTITY, placement.origin + Vector3.UP * 0.3)
	query.collision_mask = BLOCKER_MASK
	if own_site != null:
		var reserved_body := _owned_body.get_ref() as StaticBody3D
		var excluded: Array[RID] = [reserved_body.get_rid()]
		query.exclude = excluded
	elif completed_body != null:
		var completed_exclusion: Array[RID] = [completed_body.get_rid()]
		query.exclude = completed_exclusion
	if not world.direct_space_state.intersect_shape(query, 1).is_empty():
		return &"occupied_body"
	return &"clear"

func _rejected(reason: StringName) -> Dictionary:
	return {"allowed": false, "reason": reason, "anchor": null}

func _anchor_reaches(node: ConstructionPowerNetworkNode, placement: Transform3D) -> bool:
	return _distance(node.global_position, placement * _candidate_offset) <= minf(node.link_range, _candidate_range) + LINK_EPSILON

# Preview is read-only and confers no job or work permission. Stable
# tie-break by the existing instance identity, independent of edge order.
func preview(owner: Node, definition: BuildingDefinition, placement: Transform3D) -> Dictionary:
	if not _root_valid(owner):
		return _rejected(&"invalid_authority")
	if not _canonical(definition):
		return _rejected(&"ineligible_definition")
	var reason: StringName = _placement_reason(_scope.get_ref() as Node3D, definition, placement)
	if reason != &"clear":
		return _rejected(reason)
	var best: ConstructionPowerNetworkNode = null
	var best_distance: float = INF
	for node: ConstructionPowerNetworkNode in _rooted_nodes(owner):
		if not _anchor_reaches(node, placement):
			continue
		var distance: float = _distance(node.global_position, placement * _candidate_offset)
		if best == null or distance < best_distance - LINK_EPSILON or (absf(distance - best_distance) <= LINK_EPSILON and node.get_instance_id() < best.get_instance_id()):
			best = node
			best_distance = distance
	if best == null:
		return _rejected(&"no_rooted_anchor")
	return {"allowed": true, "reason": &"eligible_extension", "anchor": best.get_parent(), "node": best, "distance": best_distance, "limit": minf(best.link_range, _candidate_range)}

# Single placement admission only; no blueprint creation, job configuration,
# or reusable exemption. Later B3 stages must explicitly consume this proof.
func admit(owner: Node, definition: BuildingDefinition, placement: Transform3D) -> RefCounted:
	if _sequential_latched and (not _live(owner) or not owner is PowerExtensionOwnerC5PB3B or not owner.sequential_admission_permitted(self, definition, placement)):
		return null
	if _ticket != null:
		return null
	var observation: Dictionary = preview(owner, definition, placement)
	if not bool(observation["allowed"]):
		return null
	var anchor: PrototypePowerStructure = observation["anchor"]
	var node: ConstructionPowerNetworkNode = observation["node"]
	_ticket = RefCounted.new()
	_pin = {"definition": definition, "placement": placement, "anchor": weakref(anchor), "node": weakref(node), "health": weakref(anchor.get_health()), "anchor_transform": anchor.global_transform, "node_transform": node.global_transform}
	return _ticket

func revalidate(owner: Node, ticket: RefCounted, definition: BuildingDefinition, placement: Transform3D) -> bool:
	if _owned_site != null:
		return false
	return _anchor_valid(owner, ticket, definition, placement) and _placement_reason(_scope.get_ref() as Node3D, definition, placement) == &"clear"

func _anchor_valid(owner: Node, ticket: RefCounted, definition: BuildingDefinition, placement: Transform3D) -> bool:
	if ticket == null or ticket != _ticket or _pin.is_empty() or not _root_valid(owner) or not _canonical(definition) or definition != _pin["definition"] or not placement.is_finite() or placement != _pin["placement"]:
		return false
	var anchor := _pin["anchor"].get_ref() as PrototypePowerStructure
	var node := _pin["node"].get_ref() as ConstructionPowerNetworkNode
	if not _live(anchor) or not _live(node) or anchor.get_power_node() != node or anchor.get_health() != _pin["health"].get_ref() or not anchor.global_transform.is_equal_approx(_pin["anchor_transform"]) or not node.global_transform.is_equal_approx(_pin["node_transform"]):
		return false
	return _rooted_nodes(owner).has(node) and _anchor_reaches(node, placement)

# B3-B1 consumes the placement proof into one exact owned, guarded site.
# Only its original ReservedFootprint RID is excluded, never another site/body.
func bind_owned_site(owner: Node, ticket: RefCounted, site: ConstructionSite) -> bool:
	if _owned_site != null or not _live(owner) or not owner is PowerExtensionOwnerC5PB3B or not owner.placement_bind_permitted(self, ticket, site):
		return false
	if not _live(site) or site.get_parent() != _scope.get_ref() or site.job == null or not site.job is GuardedPowerExtensionJobC5PB3B or site.job.state != ConstructionJob.State.PLANNED or site.is_processing() or not _anchor_valid(owner, ticket, site.target_definition, site.global_transform):
		return false
	var body := site.get_node_or_null("ReservedFootprint") as StaticBody3D
	if not _live(body) or not _live(site._collision) or site._collision.get_parent() != body:
		return false
	_owned_site = weakref(site)
	_owned_job = site.job
	_owned_body = weakref(body)
	_owned_collision = weakref(site._collision)
	return revalidate_owned_site(owner, ticket, site)

func revalidate_owned_site(owner: Node, ticket: RefCounted, site: ConstructionSite) -> bool:
	if _owned_site == null or not _live(site) or _owned_site.get_ref() != site or site.job != _owned_job or site.get_parent() != _scope.get_ref() or site.is_processing() or site.footprint != Vector2i.ONE or site.construction_duration != 6.0:
		return false
	var body := _owned_body.get_ref() as StaticBody3D
	var collision := _owned_collision.get_ref() as CollisionShape3D
	if not _live(body) or body != site.get_node_or_null("ReservedFootprint") or not _live(collision) or collision != site._collision or collision.get_parent() != body or collision.disabled or body.collision_layer != 6 or not collision.shape is BoxShape3D:
		return false
	var box := collision.shape as BoxShape3D
	if box.size != Vector3(1.0, 0.6, 1.0) or body.transform != Transform3D.IDENTITY or collision.position != Vector3(0, 0.3, 0) or collision.basis != Basis.IDENTITY:
		return false
	return _anchor_valid(owner, ticket, site.target_definition, site.global_transform) and _placement_reason(_scope.get_ref() as Node3D, site.target_definition, site.global_transform, site) == &"clear"

# Completion recheck excludes only the exact original real pole body after
# the reserved blueprint has left the tree; no arbitrary caller exemption.
func revalidate_completed_pole(owner: Node, ticket: RefCounted, pole: PrototypePowerStructure, body: StaticBody3D) -> bool:
	if not _live(owner) or not owner is PowerExtensionOwnerC5PB3B or not owner.completion_geometry_permitted(self, ticket, pole, body):
		return false
	if _owned_site == null or _owned_site.get_ref() != null or not _anchor_valid(owner, ticket, POLE, pole.global_transform):
		return false
	return _placement_reason(_scope.get_ref() as Node3D, POLE, pole.global_transform, null, body) == &"clear"

# C3 is configured before any mission. Older isolated modes retain their
# original pre-existing-relay preview contract.
func latch_sequential(owner: Node) -> bool:
	if _sequential_latched or _ticket != null or not _completed_relays.is_empty() or not _root_valid(owner) or not owner is PowerExtensionOwnerC5PB3B or not owner.sequential_policy_latch_permitted(self):
		return false
	_sequential_latched = true
	return true

func _relay_provenance_valid(pole: PrototypePowerStructure, node: ConstructionPowerNetworkNode) -> bool:
	if not _completed_relays.has(node.get_instance_id()):
		return false
	var proof: Dictionary = _completed_relays[node.get_instance_id()]
	if proof["pole"].get_ref() != pole or proof["node"].get_ref() != node or pole.global_transform != proof["transform"] or node.global_transform != proof["node_transform"] or node.link_range != proof["range"] or node.coverage_radius != proof["coverage"] or node.is_source or node.source_online:
		return false
	var job: ConstructionJob = proof["job"]
	if job == null or job.state != ConstructionJob.State.COMPLETE or job.get_progress() != 1.0 or proof["receipt"] == null or proof["ticket"] == null or proof["bill"] != 2:
		return false
	var health := proof["health"].get_ref() as BuildingHealthComponent
	var body := proof["body"].get_ref() as StaticBody3D
	var collision := proof["collision"].get_ref() as CollisionShape3D
	if not _live(health) or health != pole.get_health() or not health.is_intact() or not _live(body) or body != pole.get_node_or_null("BuildingBody") or body.get_parent() != pole or body.transform != Transform3D.IDENTITY or body.collision_layer != 6 or not _live(collision) or collision != body.get_node_or_null("CollisionShape3D") or collision.get_parent() != body or collision.disabled or not collision.shape is BoxShape3D:
		return false
	var box := collision.shape as BoxShape3D
	return box.size.is_equal_approx(Vector3(0.6, 1.8, 0.6)) and collision.position.is_equal_approx(Vector3(0, 0.9, 0)) and collision.basis == Basis.IDENTITY

# Only the original completion-parent edge can connect a relay into the
# placement-authority tree. External cross-links cannot bypass a lost parent.
func _approved_relay_edge(a: ConstructionPowerNetworkNode, b: ConstructionPowerNetworkNode) -> bool:
	if _completed_relays.has(a.get_instance_id()):
		var left: Dictionary = _completed_relays[a.get_instance_id()]
		if left["node"].get_ref() == a and left["parent"].get_ref() == b:
			return true
	if _completed_relays.has(b.get_instance_id()):
		var right: Dictionary = _completed_relays[b.get_instance_id()]
		if right["node"].get_ref() == b and right["parent"].get_ref() == a:
			return true
	return false

func archive_completed_relay(owner: Node, ticket: RefCounted, pole: PrototypePowerStructure) -> bool:
	if not _sequential_latched or not _live(owner) or not owner is PowerExtensionOwnerC5PB3B or ticket == null or ticket != _ticket or not owner.sequential_archive_permitted(self, ticket, pole):
		return false
	var node: ConstructionPowerNetworkNode = pole.get_power_node()
	var parent_node := _pin["node"].get_ref() as ConstructionPowerNetworkNode
	if _completed_relays.has(node.get_instance_id()) or not _registered_once(_network.get_ref() as ConstructionPowerCoverageNetwork, node) or not _edge_once(_network.get_ref() as ConstructionPowerCoverageNetwork, parent_node, node):
		return false
	_completed_relays[node.get_instance_id()] = {
		"pole": weakref(pole), "node": weakref(node), "parent": weakref(parent_node),
		"health": owner._completed_health, "body": owner._completed_body, "collision": owner._completed_collision,
		"transform": pole.global_transform, "node_transform": node.global_transform,
		"range": node.link_range, "coverage": node.coverage_radius,
		"job": owner.job, "ticket": ticket, "receipt": owner._receipt, "bill": 2
	}
	return _relay_provenance_valid(pole, node)

func completed_relay_count() -> int:
	return _completed_relays.size()

func reset_mission(owner: Node, ticket: RefCounted, old_job: ConstructionJob) -> bool:
	if not _sequential_latched or not _live(owner) or not owner is PowerExtensionOwnerC5PB3B or ticket == null or ticket != _ticket or old_job != _owned_job or _owned_site == null or _owned_site.get_ref() != null or not owner.sequential_reset_permitted(self, ticket, old_job):
		return false
	_ticket = null
	_pin.clear()
	_owned_site = null
	_owned_job = null
	_owned_body = null
	_owned_collision = null
	return true
