extends CharacterBody3D

@export var speed: float = 5.0
var target_position: Vector3
var moving: bool = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var camera = get_viewport().get_camera_3d()
		var mouse_pos = get_viewport().get_mouse_position()
		
		var ray_origin = camera.project_ray_origin(mouse_pos)
		var ray_end = ray_origin + camera.project_ray_normal(mouse_pos) * 1000
		var space_state = get_world_3d().direct_space_state
		var query = PhysicsRayQueryParameters3D.create(ray_origin, ray_end)
		
		var result = space_state.intersect_ray(query)
		if result:
			target_position = result.position
			moving = true

func _physics_process(_delta: float) -> void:
	if moving:
		if global_position.distance_to(target_position) < 0.5:
			velocity = Vector3.ZERO
			moving = false
			return
		
		var direction = (target_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()
