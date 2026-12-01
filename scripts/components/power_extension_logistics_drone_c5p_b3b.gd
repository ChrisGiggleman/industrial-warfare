extends Node3D
class_name PowerExtensionLogisticsDroneC5PB3B

# Physical isolated extension logistics entity. All motion and custody
# transitions are performed by the exact named extension controller.
var _cargo: int = 0

func cargo_amount() -> int:
	return _cargo

func _ready() -> void:
	var visual := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = 0.28
	mesh.height = 0.56
	visual.mesh = mesh
	add_child(visual)
