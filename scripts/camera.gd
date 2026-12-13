extends Camera3D

@export var target: Node3D
var distance: float = 15.0
var angle_degrees: float = 45.0

func _ready() -> void:
	rotation_degrees.x = -angle_degrees

func _process(_delta: float) -> void:
	if target:
		global_position = target.global_position + Vector3(0, distance, distance)
		look_at(target.global_position, Vector3.UP)
