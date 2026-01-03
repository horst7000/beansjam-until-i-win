extends Sprite2D
class_name Letter

@export var target_x : int

signal letter_finished

var is_dragging

func _on_brief_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				is_dragging = true
				get_viewport().set_input_as_handled()
				Sounds.play_click()

			elif is_dragging:
				is_dragging = false
				check_if_letter_finished()
				Sounds.play_click()
				
	elif event is InputEventMouseMotion and is_dragging:
		position.x += event.relative.x / get_canvas_transform().get_scale().x

func check_if_letter_finished():
	if abs(position.x - target_x) < 5:
		letter_finished.emit()
