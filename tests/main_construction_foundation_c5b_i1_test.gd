extends Node3D

# Exercise actual inherited scene, never a substitute foundation or driver.
# Injected invalid authorities/geometry exist in this isolated test only.
const WORLD := preload("res://scenes/core/playable_main_construction_foundation_c5b_i1.tscn")
const MAIN := preload("res://scenes/core/main.tscn")
const FOUNDATION := preload("res://scripts/ui/main_construction_foundation_c5b_i1.gd")
var world: Node3D
var controller: MainConstructionFoundationC5BI1
var passed: int = 0

func _ready() -> void:
	call_deferred("_checks")

func _frames(count: int = 3) -> void:
	for i: int in range(count):
		await get_tree().physics_frame
		await get_tree().process_frame

func _clear() -> void:
	if is_instance_valid(world):
		world.free()
	world = null
	controller = null
	await _frames(2)

func _prepare() -> void:
	world = WORLD.instantiate() as Node3D
	controller = world.get_node("ConstructionFoundation") as MainConstructionFoundationC5BI1

func _attach() -> void:
	add_child(world)
	await _frames(5)

func _fresh() -> void:
	await _clear()
	_prepare()
	await _attach()

func _pass(label: String, description: String) -> void:
	passed += 1
	print("PASS ", label, ": ", description)

func _checks() -> void:
	# A — unchanged entry point and inherited composition, including exact
	# resource identity of the nine existing catalog definitions.
	var main := MAIN.instantiate() as Node3D
	var bare := FOUNDATION.new() as MainConstructionFoundationC5BI1
	assert(not bare.enable_foundation and not bare.can_admit_specialized_job())
	bare.free()
	assert(str(ProjectSettings.get_setting("application/run/main_scene")) == "uid://cu438d6ipbh1t")
	assert(main.scene_file_path == MAIN.resource_path)
	assert(main.get_node_or_null("ConstructionFoundation") == null and main.get_node_or_null("MainHub") == null and main.get_node_or_null("PowerNetwork") == null)
	_prepare()
	assert(world.scene_file_path == WORLD.resource_path and controller.enable_foundation)
	var wi := world.get_node("WorldInteraction")
	var main_wi := main.get_node("WorldInteraction")
	assert(wi.get_script() == main_wi.get_script())
	assert(wi.get("buildable_definitions") == main_wi.get("buildable_definitions"))
	assert((wi.get("buildable_definitions") as Array).size() == 9)
	for flag: String in controller.LEGACY_FLAGS:
		assert(wi.get(flag) == false and main_wi.get(flag) == false)
	for path: String in ["Ground", "CameraRig/Camera3D", "WorldInteraction", "BuildHUD", "ProductionDebugHUD", "WorldDestructionService", "TestOreDeposit", "PrototypeZombieTarget", "PrototypeMovingZombie"]:
		assert(world.get_node_or_null(path) != null and main.get_node_or_null(path) != null)
	main.free()
	await _attach()
	assert(controller.preflight_snapshot().get("ready", false), str(controller.preflight_snapshot()))
	assert(wi.get("camera") == world.get_node("CameraRig/Camera3D") and wi.get("build_hud") == world.get_node("BuildHUD"))
	_pass("A", "Actual inherited Main composition; unchanged project entry point and catalog")

	# B — single registration, actual allocation state, no site.
	var network := world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	var allocator := world.get_node("PowerAllocator") as PrototypeConstructionPowerAllocator
	var hub := world.get_node("MainHub") as PrototypePowerStructure
	var stock := hub.get_node("InventoryComponent") as InventoryComponent
	var node := hub.get_power_node()
	var s := controller.preflight_snapshot()
	assert(s.ready and s.configured and s.attempted and not s.specialized_admission)
	assert(s.registered_nodes == 1 and s.edges == 0 and s.energized_nodes == 1)
	assert(s.available_nameplate == 12 and s.spare_nameplate == 12 and s.allocation_requests == 0)
	assert(network._nodes.size() == 1 and network._nodes[0].get_ref() == node and allocator._network == network and allocator.get_allocations().is_empty())
	assert(not network.register_node(node) and not allocator.configure(network) and not controller.configure_foundation())
	assert(network._nodes.size() == 1 and network._edges.is_empty())
	assert(world.find_children("*", "ConstructionSite", true, false).is_empty())
	_pass("B", "Real root registered exactly once; allocator empty; duplicate configuration rejected")

	# C — no stock initialization, no movement, battery/assignment or work.
	var logistics := world.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var builder := world.get_node("ConstructionDrone") as PrototypeConstructionWorkerDrone
	var l := logistics.global_position
	var b := builder.global_position
	assert(logistics != builder and l != b)
	assert(s.stock == 0 and s.capacity == 40 and s.stock_claims == 0 and s.return_claims == 0 and stock.get_mutation_revision() == 0)
	assert(not hub.has_meta(&"iw_prototype_starter_stock_seeded"))
	for drone: PrototypeConstructionWorkerDrone in [logistics, builder]:
		for flag: String in controller.DRONE_FLAGS:
			assert(drone.get(flag) == false)
		assert(drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and drone.cargo_amount() == 0 and not drone.grants_worker_readiness())
		assert(not drone.is_processing() and not drone.is_physics_processing())
		assert(not drone.advance_flight(0.1) and not drone.advance_delivery(0.1))
	assert(not controller.is_processing() and not controller.is_physics_processing())
	await _frames(10)
	assert(logistics.global_position == l and builder.global_position == b and stock.get_mutation_revision() == 0)
	assert(controller.preflight_snapshot() == s and not controller.can_admit_specialized_job())
	_pass("C", "Both real drones inert; no cargo, claims, stock seed or autonomous tick")

	# D — generator vs service observed from actual hub, never a grant.
	assert(hub.set_generator_enabled(false))
	s = controller.preflight_snapshot()
	assert(s.ready and s.operational and not s.generator_enabled and s.service_enabled and s.energized_nodes == 0 and s.available_nameplate == 0 and s.spare_nameplate == 0)
	assert(hub.set_generator_enabled(true))
	hub.set_service_enabled(false)
	s = controller.preflight_snapshot()
	assert(s.ready and not s.operational and s.generator_enabled and not s.service_enabled and s.energized_nodes == 0 and s.available_nameplate == 0)
	hub.set_service_enabled(true)
	s = controller.preflight_snapshot()
	assert(s.ready and s.energized_nodes == 1 and s.available_nameplate == 12 and s.edges == 0 and s.allocation_requests == 0 and not s.specialized_admission)
	_pass("D", "Actual generator-only and service-disabled observations; no work permission")

	# E — enabled flag default-off in real scene instance before tree entry.
	await _clear()
	_prepare()
	controller.enable_foundation = false
	await _attach()
	network = world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	allocator = world.get_node("PowerAllocator") as PrototypeConstructionPowerAllocator
	assert(controller.preflight_snapshot().reason == &"disabled" and network._nodes.is_empty() and allocator._network == null)
	controller.enable_foundation = true
	assert(not controller.configure_foundation() and not controller.preflight_snapshot().ready and not controller.can_admit_specialized_job())
	_pass("E", "Disabled instance cannot initialize or enable by late configure")

	# F — an enabled controller in foreign scene fails closed.
	await _clear()
	world = Node3D.new()
	controller = FOUNDATION.new() as MainConstructionFoundationC5BI1
	controller.name = "ConstructionFoundation"
	controller.enable_foundation = true
	world.add_child(controller)
	await _attach()
	assert(controller.preflight_snapshot().reason == &"foreign_scope" and not controller.configure_foundation() and not controller.can_admit_specialized_job())
	_pass("F", "Foreign world rejected without mutation")

	# G — duplicate network before startup; no root registration.
	await _clear()
	_prepare()
	var duplicate := ConstructionPowerCoverageNetwork.new()
	duplicate.name = "ForeignNetwork"
	world.add_child(duplicate)
	await _attach()
	network = world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	assert(controller.preflight_snapshot().reason == &"duplicate_or_missing_authority" and network._nodes.is_empty() and duplicate._nodes.is_empty())
	assert(not controller.configure_foundation())
	_pass("G", "Duplicate authority rejected before initialization")

	# H — missing named service before startup.
	await _clear()
	_prepare()
	world.get_node("ConstructionDrone").free()
	await _attach()
	network = world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	assert(controller.preflight_snapshot().reason == &"missing_or_stale_service" and network._nodes.is_empty())
	_pass("H", "Missing required service rejects initialization")

	# I — actual blocked placement, not a caller-supplied clearance flag.
	await _clear()
	_prepare()
	var obstacle := StaticBody3D.new()
	obstacle.collision_layer = 4
	obstacle.position = controller.HUB_POSITION + Vector3.UP * 0.5
	var shape_node := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(1, 1, 1)
	shape_node.shape = shape
	obstacle.add_child(shape_node)
	world.add_child(obstacle)
	await _attach()
	network = world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	assert(controller.preflight_snapshot().reason == &"blocked_or_unsupported_hub" and network._nodes.is_empty())
	_pass("I", "Real overlap rejects hub preflight after physics synchronization")

	# J — duplicate driver detected after successful initialization; no
	# setup repeated when removed and no stock or permission mutation.
	await _fresh()
	assert(controller.preflight_snapshot().ready)
	var extra := PrototypeConstructionDroneTickController.new()
	world.add_child(extra)
	assert(controller.preflight_snapshot().reason == &"competing_authority")
	assert(not controller.configure_foundation() and not controller.can_admit_specialized_job())
	extra.free()
	assert(controller.preflight_snapshot().ready)
	_pass("J", "Competing legacy tick authority rejected by live observation")

	# K — valid-looking replacement has no original weakref identity.
	var original := world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	world.remove_child(original)
	var replacement := ConstructionPowerCoverageNetwork.new()
	replacement.name = "PowerNetwork"
	world.add_child(replacement)
	assert(controller.preflight_snapshot().reason == &"identity_changed" and replacement._nodes.is_empty())
	assert(not controller.configure_foundation() and not controller.can_admit_specialized_job())
	original.free()
	_pass("K", "Replaced service rejected; no registration or reconfiguration")

	# L — foreign valid network participant cannot be made an authorized
	# root by the legacy graph API; observer does not repair/mutate graph.
	await _fresh()
	assert(controller.preflight_snapshot().ready)
	network = world.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	var external := Node3D.new()
	var foreign_node := ConstructionPowerNetworkNode.new()
	foreign_node.link_range = 8
	foreign_node.coverage_radius = 4.5
	external.add_child(foreign_node)
	add_child(external)
	assert(network.register_node(foreign_node))
	assert(controller.preflight_snapshot().reason == &"unexpected_network_or_allocation")
	assert(network._nodes.size() == 2 and not controller.can_admit_specialized_job())
	external.free()
	_pass("L", "Foreign registered graph participant detected without repair")

	# M — no mutation or hidden admission even when existing inventory
	# is externally altered (fault injection in test only).
	await _fresh()
	hub = world.get_node("MainHub") as PrototypePowerStructure
	stock = hub.get_node("InventoryComponent") as InventoryComponent
	assert(controller.preflight_snapshot().ready)
	var item := preload("res://data/items/test_ingot.tres") as ItemDefinition
	assert(stock.add_item(item, 1) == 1)
	var revision := stock.get_mutation_revision()
	assert(controller.preflight_snapshot().reason == &"inventory_not_pristine")
	assert(not controller.can_admit_specialized_job() and stock.get_amount(item) == 1 and stock.get_mutation_revision() == revision)
	_pass("M", "External inventory mutation observed; no refund, reseed or admission")

	# N — queued deletion, actual stale identity, no recovery by rebinding.
	await _fresh()
	hub = world.get_node("MainHub") as PrototypePowerStructure
	assert(controller.preflight_snapshot().ready)
	hub.queue_free()
	assert(not controller.preflight_snapshot().ready and not controller.can_admit_specialized_job())
	await _frames(2)
	assert(controller.preflight_snapshot().reason == &"missing_or_stale_service" and not controller.configure_foundation())
	await _clear()
	_pass("N", "Queued and freed hub rejected; no automatic replacement or reconfiguration")
	assert(passed == 14)
	print("I1 FOUNDATION SMOKE: 14/14 labeled sections passed")
