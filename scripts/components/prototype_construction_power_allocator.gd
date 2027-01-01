extends Node
class_name PrototypeConstructionPowerAllocator

# =============================================================================
# E3D5C3B2 — ISOLATED FINITE ELECTRICAL BUDGET
# =============================================================================
# Evaluates allocation within each explicit, live connected component.
# Only completed PrototypePowerStructure sources contribute their current
# enabled rated generation. Test-only synthetic source flags contribute ZERO.
#
# ConstructionSite demand is all-or-nothing. Existing CONSTRUCTING work is
# served first, then queued/paused High -> Normal -> Low, FIFO per tier.
# No preemption of active work merely because High priority was authorized.
# This service is READ-ONLY with respect to jobs, workers and inventories.
#
# IMPORTANT: nameplate energy is not fuel, actual supply/demand metering, or
# permission to start a construction job. It may be consumed only by a future
# validated coordinator after real material escrow and worker scheduling.
# Main / Factory Testing Sandbox do not instantiate this service.

var _network: ConstructionPowerCoverageNetwork = null
var _requests: Array[Dictionary] = []
var _next_order: int = 0


func configure(network: ConstructionPowerCoverageNetwork) -> bool:
	if is_instance_valid(_network) or not _requests.is_empty():
		return false
	if not is_instance_valid(network) or not network.is_inside_tree():
		return false
	_network = network
	return true


func track_site(site: ConstructionSite, required_units: int) -> bool:
	if is_instance_valid(site) and site.job != null and site.job.i2b_a_guarded():
		return false
	if not is_instance_valid(_network) or not _valid_site(site):
		return false
	if required_units <= 0 or required_units > 100000:
		return false
	if _tracked(site):
		return false
	_requests.append({
		"site": weakref(site),
		"demand": required_units,
		"order": _next_order
	})
	_next_order += 1
	return true


func stop_tracking(site: ConstructionSite) -> void:
	if not is_instance_valid(site):
		return
	if site.job != null and site.job.i2b_a_guarded():
		return
	var retained: Array[Dictionary] = []
	for request: Dictionary in _requests:
		if (request["site"] as WeakRef).get_ref() != site:
			retained.append(request)
	_requests = retained


# I2B2-A exact request boundary. No numerical allocation changes and no
# job readiness effects. The later A authority owns the one-shot permits.
func i2b_a_track_original(owner: Node, token: RefCounted, site: ConstructionSite, demand: int) -> bool:
	if not _valid_site(site) or site.job.state != ConstructionJob.State.QUEUED or not site.job.i2b_a_guarded() or demand != 7 or not is_instance_valid(_network) or _tracked(site):
		return false
	if not is_instance_valid(owner) or not owner.is_inside_tree() or owner.is_queued_for_deletion() or owner.get_parent() != get_parent() or not is_instance_valid(get_parent()) or get_parent().get_node_or_null("PowerAllocator") != self or get_parent().get_node_or_null("PowerNetwork") != _network:
		return false
	if not site.job.i2b_guard_matches(owner, token) or not owner.has_method("i2b_a_take_allocation_permit") or not bool(owner.call("i2b_a_take_allocation_permit", self, token, site, demand, &"track")):
		return false
	_requests.append({"site": weakref(site), "demand": demand, "order": _next_order})
	_next_order += 1
	return true

func i2b_a_release_original(owner: Node, token: RefCounted, site: ConstructionSite) -> bool:
	if not is_instance_valid(site) or site.job == null or not site.job.i2b_a_guarded() or not is_instance_valid(owner) or not owner.is_inside_tree() or owner.is_queued_for_deletion() or not is_instance_valid(get_parent()) or owner.get_parent() != get_parent() or get_parent().get_node_or_null("PowerAllocator") != self or get_parent().get_node_or_null("PowerNetwork") != _network:
		return false
	if not site.job.i2b_guard_matches(owner, token) or not owner.has_method("i2b_a_take_allocation_permit"):
		return false
	var index: int = -1
	for i: int in range(_requests.size()):
		var request: Dictionary = _requests[i]
		if (request.get("site") as WeakRef).get_ref() == site:
			if index != -1 or int(request.get("demand", 0)) != 7:
				return false
			index = i
	if index == -1 or not bool(owner.call("i2b_a_take_allocation_permit", self, token, site, 7, &"release")):
		return false
	_requests.remove_at(index)
	return true

func get_allocated_units(site: ConstructionSite) -> int:
	if not _valid_site(site):
		return 0
	var allocations: Dictionary = get_allocations()
	return int(allocations.get(site, 0))


func is_fully_allocated(site: ConstructionSite) -> bool:
	if not _valid_site(site):
		return false
	var expected: int = 0
	for request: Dictionary in _requests:
		if (request["site"] as WeakRef).get_ref() == site:
			expected = int(request["demand"])
			break
	return expected > 0 and get_allocated_units(site) == expected


func get_allocations() -> Dictionary:
	var allocations: Dictionary = {}
	if not is_instance_valid(_network):
		return allocations

	var energized: Array[ConstructionPowerNetworkNode] = (
		_network.get_energized_nodes()
	)
	var components: Array[Dictionary] = []
	var queued: Array[Dictionary] = []
	for request: Dictionary in _requests:
		var site: ConstructionSite = (
			(request["site"] as WeakRef).get_ref() as ConstructionSite
		)
		if not _valid_site(site):
			continue
		allocations[site] = 0
		var covering: ConstructionPowerNetworkNode = (
			_find_covering_node(site, energized)
		)
		if covering == null:
			continue

		var index: int = -1
		for i: int in range(components.size()):
			var nodes: Array = components[i]["nodes"]
			if nodes.has(covering):
				index = i
				break
		if index < 0:
			var component_nodes: Array[ConstructionPowerNetworkNode] = (
				_network.get_operational_component(covering)
			)
			var generation: int = 0
			for power_node: ConstructionPowerNetworkNode in component_nodes:
				var parent: PrototypePowerStructure = (
					power_node.get_parent() as PrototypePowerStructure
				)
				if (
					is_instance_valid(parent)
					and not parent.is_queued_for_deletion()
					and parent.get_power_node() == power_node
				):
					generation += maxi(
						0, parent.available_nameplate_generation()
					)
			components.append({
				"nodes": component_nodes,
				"capacity": generation,
				"used": 0
			})
			index = components.size() - 1

		var candidate: Dictionary = request.duplicate()
		candidate["component"] = index
		candidate["site_obj"] = site
		queued.append(candidate)

	# Non-preemptive for currently constructing jobs; priorities govern
	# future assignments among jobs not yet constructing.
	queued.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var left: ConstructionSite = a["site_obj"] as ConstructionSite
		var right: ConstructionSite = b["site_obj"] as ConstructionSite
		var left_active: bool = left.job.state == ConstructionJob.State.CONSTRUCTING
		var right_active: bool = right.job.state == ConstructionJob.State.CONSTRUCTING
		if left_active != right_active:
			return left_active
		var left_priority: int = int(left.job.priority)
		var right_priority: int = int(right.job.priority)
		if left_priority != right_priority:
			return left_priority < right_priority
		return int(a["order"]) < int(b["order"])
	)

	for candidate: Dictionary in queued:
		var component_index: int = int(candidate["component"])
		var component: Dictionary = components[component_index]
		var demand: int = int(candidate["demand"])
		if int(component["capacity"]) - int(component["used"]) >= demand:
			component["used"] = int(component["used"]) + demand
			var site: ConstructionSite = candidate["site_obj"] as ConstructionSite
			allocations[site] = demand
	return allocations


func _find_covering_node(
	site: ConstructionSite,
	energized: Array[ConstructionPowerNetworkNode]
) -> ConstructionPowerNetworkNode:
	if not _valid_site(site):
		return null
	if get_parent().has_node("Distribution"):
		if energized.is_empty() or not _network.covers_site(site):
			return null
		return energized[0]
	return _covering_footprint(site, site.footprint, energized)

func _covering_footprint(target: Node3D, size: Vector2i, energized: Array[ConstructionPowerNetworkNode]) -> ConstructionPowerNetworkNode:
	var half_x: float = 0.5 * float(size.x)
	var half_z: float = 0.5 * float(size.y)
	var corners: Array[Vector3] = [
		Vector3(-half_x, 0.0, -half_z),
		Vector3(-half_x, 0.0, half_z),
		Vector3(half_x, 0.0, -half_z),
		Vector3(half_x, 0.0, half_z)
	]
	for power_node: ConstructionPowerNetworkNode in energized:
		var covered: bool = true
		for corner: Vector3 in corners:
			var position: Vector3 = target.to_global(corner)
			var offset: Vector2 = Vector2(
				position.x - power_node.global_position.x,
				position.z - power_node.global_position.z
			)
			if offset.length() > power_node.coverage_radius + 0.0001:
				covered = false
				break
		if covered:
			return power_node
	return null


func _tracked(site: ConstructionSite) -> bool:
	for request: Dictionary in _requests:
		if (request["site"] as WeakRef).get_ref() == site:
			return true
	return false


func _valid_site(site: ConstructionSite) -> bool:
	return (
		is_instance_valid(site) and not site.is_queued_for_deletion()
		and site.is_inside_tree() and site.job != null
		and is_instance_valid(site.target_definition)
		and site.footprint.x > 0 and site.footprint.y > 0
		and site.job.state in [
			ConstructionJob.State.QUEUED,
			ConstructionJob.State.PAUSED,
			ConstructionJob.State.CONSTRUCTING
		]
	)


# x7a: read-only remaining nameplate rate in the exact energized component.
# Construction allocations retain their existing precedence. No synthetic
# source or uncovered site can contribute generation to a charging tick.
func spare_generation_for(node: ConstructionPowerNetworkNode) -> int:
	if not is_inside_tree() or is_queued_for_deletion() or not is_instance_valid(_network) or not _network.is_inside_tree() or _network.is_queued_for_deletion() or _network.get_parent() != get_parent():
		return 0
	if not is_instance_valid(node) or not _network.is_energized(node):
		return 0
	var component: Array[ConstructionPowerNetworkNode] = _network.get_operational_component(node)
	var generation: int = 0
	for power_node: ConstructionPowerNetworkNode in component:
		var parent := power_node.get_parent() as PrototypePowerStructure
		if is_instance_valid(parent) and not parent.is_queued_for_deletion() and parent.get_power_node() == power_node:
			generation += maxi(0, parent.available_nameplate_generation())
	var energized: Array[ConstructionPowerNetworkNode] = _network.get_energized_nodes()
	var allocations: Dictionary = get_allocations()
	for site: ConstructionSite in allocations:
		if component.has(_find_covering_node(site, energized)):
			generation -= int(allocations[site])
	return maxi(0, generation)

# P5A only. The construction-only queries above retain their 12/5 contract.
# The ordinary world admits one Hub and no edges. Never pool other islands.
var _industrial_frame := -1
var _industrial_source: ConstructionPowerNetworkNode
var _held_build := 0
const Rotation = preload("res://scripts/p5a_rotation.gd")
var _rotation: Rotation

func begin_industry_tick(node: ConstructionPowerNetworkNode) -> void:
	if _industrial_frame == Engine.get_physics_frames():
		return
	if node != _industrial_source or _rotation == null:
		_rotation = Rotation.new()
	_industrial_frame = Engine.get_physics_frames()
	_industrial_source = node
	_held_build = _construction_load(node)

func _construction_load(node: ConstructionPowerNetworkNode) -> int:
	if not is_instance_valid(node) or not is_instance_valid(_network) or not _network.is_energized(node):
		return 0
	var hub := node.get_parent() as PrototypePowerStructure
	if hub == null or hub.get_power_node() != node:
		return 0
	return maxi(0, hub.available_nameplate_generation() - spare_generation_for(node))

func industrial_coverage(node: ConstructionPowerNetworkNode, building: Node3D, size: Vector2i) -> bool:
	var grid := get_parent().get_node_or_null("Distribution")
	if grid != null:
		return grid.online(grid.consumer(building,size))
	if not is_instance_valid(node) or not is_instance_valid(_network) or not _network.is_energized(node):
		return false
	return _covering_footprint(building, size, _network.get_operational_component(node)) != null

var _settled_frame := -1
var _shots_open := false
var _shot_pool := 0

# The only grant window is inside this world's once-per-frame settlement.
func grant_shot(caller: Node, gun: Node3D = null) -> bool:
	if not _shots_open or caller != get_parent().get_node_or_null("Defense") or not Engine.is_in_physics_frame() or Engine.get_physics_frames() != _settled_frame:
		return false
	var grid := get_parent().get_node_or_null("Distribution")
	if grid != null:
		return is_instance_valid(gun) and grid.shot(gun)
	if _shot_pool < 2:
		return false
	_shot_pool -= 2
	return true

func industrial_budget(node: ConstructionPowerNetworkNode, craft: int, ready: Array[int], delta: float) -> Dictionary:
	var frame := Engine.get_physics_frames()
	if not is_instance_valid(node) or not is_instance_valid(_network) or not is_finite(delta) or delta <= 0.0 or craft not in [0, 1]:
		return {}
	if not Engine.is_in_physics_frame() or frame != _industrial_frame or frame == _settled_frame or node != _industrial_source:
		return {}
	_settled_frame = frame
	var hub := node.get_parent() as PrototypePowerStructure
	var supply := hub.available_nameplate_generation() if _network.is_energized(node) else 0
	var build := mini(supply, maxi(_held_build, _construction_load(node)))
	if craft > supply - build:
		return {}
	var grid := get_parent().get_node_or_null("Distribution")
	if grid != null:
		return grid.settle(node,build,craft,ready,delta)
	var residual := supply - build - craft
	var firing := 0
	if get_parent().scene_file_path == "res://scenes/core/main_gameplay_p5c.tscn" and get_parent().get_node_or_null("PowerAllocator") == self:
		_shot_pool = residual
		_shots_open = true
		$"../Defense".settle(self, node, delta)
		_shots_open = false
		firing = residual - _shot_pool
		residual = _shot_pool
	var grants := _rotation.allocate(ready, residual, delta)
	grants.make_read_only()
	var perimeter := get_parent().get_node_or_null("Perimeter")
	var gates := 0
	if perimeter != null:
		gates = perimeter.settle_gates(residual - grants.size() * 2, supply > 0, delta)
	var result := {"frame": frame, "world": get_parent().get_instance_id(), "source": node.get_instance_id(),
		"supply": supply, "build": build, "craft": craft, "grants": grants,
		"free": residual - grants.size() * 2 - gates, "waiting": (ready.size() - grants.size()) * 2}
	if get_parent().scene_file_path == "res://scenes/core/main_gameplay_p5c.tscn":
		result["firing"] = firing
		if perimeter != null:
			result["gates"] = gates
	result.make_read_only()
	return result
