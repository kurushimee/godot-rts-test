extends Node


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED


func _input(event: InputEvent) -> void:
	if event.is_action_pressed(&"ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED
