extends Sprite2D

@export var displayed_offset: Vector2

func _process(_delta: float) -> void:
	global_position = get_global_mouse_position() + displayed_offset

#func _unhandled_input(event: InputEvent) -> void:
	#if event is InputEventMouseMotion:
		#var global_event_position = get_canvas_transform().affine_inverse() * event.position # falls Kamera Zoom benutzt wird
		#get_viewport().set_input_as_handled()
		#global_position = global_event_position
	#
