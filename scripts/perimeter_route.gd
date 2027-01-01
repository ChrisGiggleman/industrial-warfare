extends RefCounted
## Cardinal paths. Crossing even one barrier costs more than walking the
## entire grid. Stop for melee at the first solid tile on a breach path.
var revision := -1
var target: Node3D
var path: Array[Vector2i] = []
var index := 0
var builds := 0
var mover_id := 0

func _tile(point: Vector3) -> Vector2i:
	return Vector2i(clampi(roundi(point.x),-9,9),clampi(roundi(point.z),-9,9))

func _point(cell: Vector2i) -> Vector3:
	return Vector3(cell.x,0,cell.y)

func _plan(f, mover: Node3D) -> void:
	var grid := AStarGrid2D.new()
	grid.region = Rect2i(-9,-9,19,19)
	grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	grid.update()
	var query := PhysicsShapeQueryParameters3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(0.52,0.65,0.52)
	query.shape = shape
	query.collision_mask = 6
	var space := mover.get_world_3d().direct_space_state
	for x in range(-9,10):
		for z in range(-9,10):
			var tile := Vector2i(x,z)
			var at := _point(tile)
			if f.pieces.has(at):
				if not f.is_open(f.pieces[at]):
					grid.set_point_weight_scale(tile,500.0)
				continue
			query.transform = Transform3D(Basis.IDENTITY,at+Vector3.UP*0.5)
			for hit in space.intersect_shape(query,8):
				var obj: Node = hit.collider.get_parent()
				if obj != target and not obj is ConstructionSite and not obj.is_in_group("construction_preview"):
					grid.set_point_solid(tile)
	var start := _tile(mover.global_position)
	var end := _tile(target.global_position)
	grid.set_point_solid(start,false)
	grid.set_point_solid(end,false)
	path = grid.get_id_path(start,end)
	index = 0
	revision = f.revision
	mover_id = mover.get_instance_id()
	builds += 1

func step(f, movement, mover: Node3D, delta: float) -> bool:
	if mover_id != mover.get_instance_id() or not is_instance_valid(target) or target.is_queued_for_deletion() or not target.is_inside_tree():
		target = movement.find_nearest_structure()
		revision = -1
	if not is_instance_valid(target):
		movement.current_target = null
		movement.movement_status = "No Target"
		return true
	if revision != f.revision:
		_plan(f,mover)
	movement.current_target = target
	var left: float = movement.move_speed * delta
	while index < path.size():
		var pos := _point(path[index])
		var barrier: Node3D = f.pieces.get(pos)
		if barrier != null and not f.is_open(barrier):
			movement.current_target = barrier
			movement.movement_status = "At Structure"
			return true
		var finish := index == path.size()-1
		var here := mover.global_position
		if finish:
			pos = target.global_position
		pos.y = here.y
		var distance := here.distance_to(pos)
		var stop: float = movement.stopping_distance if finish else 0.0
		if distance <= stop+0.001:
			if finish:
				movement.movement_status = "At Structure"
				return true
			index += 1
			continue
		var stride := minf(left,distance-stop)
		mover.global_position = here.move_toward(pos,stride)
		movement.movement_status = "Approaching"
		left -= stride
		if left <= 0.00001:
			return true
	movement.movement_status = "Stopped"
	return true
