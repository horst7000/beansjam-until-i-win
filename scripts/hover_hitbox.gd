extends ColorRect

const CURSOR_POINTER = preload("res://assets/cursor-pointer.svg")
const CUSTOM_CURSOR = preload("res://assets/custom-cursor.svg")

func _ready() -> void:
	connect("mouse_entered", _on_mouse_entered)
	connect("mouse_exited", _on_mouse_exited)

func _on_mouse_entered() -> void:
	Input.set_custom_mouse_cursor(CURSOR_POINTER)

func _on_mouse_exited() -> void:
	Input.set_custom_mouse_cursor(CUSTOM_CURSOR)
