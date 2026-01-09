extends Node3D

@export_group("Movement")
@export var _movement_speed := 10.0
@export var _edge_size := 10.0
@export var _movement_bounds := Vector2.ZERO

@export_group("Zooming")
@export var _zoom_speed := 0.1

var _half_movement_bound_x: float
var _half_movement_bound_z: float


func _ready() -> void:
	_half_movement_bound_x = _movement_bounds.x / 2
	_half_movement_bound_z = _movement_bounds.y / 2


func _process(delta: float) -> void:
	var key_input := Input.get_vector(&"camera_left", &"camera_right", &"camera_up", &"camera_down")
	var edge_touch := _get_edge_touch()
	var input_direction := (key_input + edge_touch).normalized()

	translate_object_local(Vector3(input_direction.x, 0, input_direction.y) * _movement_speed * delta)

	if global_position.x < -_half_movement_bound_x:
		global_position.x = -_half_movement_bound_x
	elif global_position.x > _half_movement_bound_x:
		global_position.x = _half_movement_bound_x

	if global_position.z < -_half_movement_bound_z:
		global_position.z = -_half_movement_bound_z
	elif global_position.z > _half_movement_bound_z:
		global_position.z = _half_movement_bound_z

func _get_edge_touch() -> Vector2:
	if Input.mouse_mode != Input.MOUSE_MODE_CONFINED:
		return Vector2.ZERO

	var viewport := get_viewport()
	assert(viewport)

	var screen_size := viewport.get_visible_rect().size
	var mouse_position := viewport.get_mouse_position()

	var edge_touch := Vector2.ZERO

	if mouse_position.x <= _edge_size:
		edge_touch.x = -1
	elif mouse_position.x >= screen_size.x - 1 - _edge_size:
		edge_touch.x = 1

	if mouse_position.y <= _edge_size:
		edge_touch.y = -1
	elif mouse_position.y >= screen_size.y - 1 - _edge_size:
		edge_touch.y = 1

	return edge_touch
