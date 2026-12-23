extends Node3D

func _ready() -> void:
	call_deferred("_verify")

func _verify() -> void:
	get_tree().create_timer(20).timeout.connect(func(): get_tree().quit(2))
	assert(OS.is_debug_build())
	var network := ConstructionPowerCoverageNetwork.new()
	var allocator := PrototypeConstructionPowerAllocator.new()
	add_child(network)
	add_child(allocator)
	assert(allocator.configure(network))
	var a := preload("res://scenes/buildings/prototype_main_hub.tscn").instantiate() as PrototypePowerStructure
	var b := preload("res://scenes/buildings/prototype_main_hub.tscn").instantiate() as PrototypePowerStructure
	var pole := preload("res://scenes/buildings/prototype_power_pole.tscn").instantiate() as PrototypePowerStructure
	add_child(a)
	add_child(b)
	add_child(pole)
	b.position.x = 12
	pole.position.x = 6
	var source := a.get_power_node()
	var remote := b.get_power_node()
	var relay := pole.get_power_node()
	for node in [source, remote, relay]:
		assert(network.register_node(node))
	var target := Node3D.new()
	add_child(target)
	target.position.x = 9
	var size := Vector2i(2, 2)
	assert(allocator.industrial_coverage(remote, target, size))
	assert(not allocator.industrial_coverage(source, target, size))
	assert(network.link_nodes(source, relay))
	assert(not allocator.industrial_coverage(source, target, size))
	target.position.x = 8
	assert(allocator.industrial_coverage(source, target, size))
	assert(allocator.spare_generation_for(source) == 12)
	assert(a.set_generator_enabled(false))
	assert(not allocator.industrial_coverage(source, target, size) and allocator.spare_generation_for(source) == 0)
	assert(allocator.spare_generation_for(remote) == 12)
	assert(a.set_generator_enabled(true) and network.unlink_nodes(source, relay))
	assert(not allocator.industrial_coverage(source, target, size))
	assert(network.link_nodes(source, relay) and allocator.industrial_coverage(source, target, size))
	print("PASS G01: full footprint, separate islands, interruption and reconnection")
	var ids: Array[int] = [4, 5, 6]
	for hz in [30, 60, 120]:
		var queue := preload("res://scripts/p5a_rotation.gd").new()
		for step in hz * 3:
			var expected := [[4, 5], [6, 4], [5, 6]]
			assert(queue.allocate(ids, 5, 1.0 / hz) == expected[floori(float(step) / hz)])
		assert(queue.allocate(ids, 1, 1.0).is_empty())
		assert(queue.allocate(ids, 2, 0.5) == [4])
		assert(queue.allocate(ids, 0, 12.0).is_empty())
		assert(queue.allocate(ids, 2, 0.5) == [4])
		assert(queue.allocate(ids, 2, 0.5) == [5])
	print("PASS G02: simulation rate, partial service, odd remainder and preemption")
	for step in 30:
		await get_tree().process_frame
	print("P5A GRID VERIFIED 2")
	get_tree().quit()
