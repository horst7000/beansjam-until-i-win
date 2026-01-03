extends Node2D
class_name Train

@onready var lehne: Sprite2D = $Lehne
@onready var lehne_oben: Sprite2D = $LehneOben
@onready var marker_x_1: Sprite2D = $MarkerX1
@onready var marker_x_2: Sprite2D = $MarkerX2
@onready var marker_x_3: Sprite2D = $MarkerX3
@onready var marker_hitbox: ColorRect = $MarkerHitbox
@onready var marker_hitbox_2: ColorRect = $MarkerHitbox2
@onready var marker_hitbox_3: ColorRect = $MarkerHitbox3
@onready var mustard_target_hitbox: ColorRect = $MustardTargetHitbox
@onready var mustard_hitbox: ColorRect = $Mustard/MustardHitbox

enum STATUS {
	START,
	MARKED_ONE,
	MARKED_TWO,
	MARKED_THREE,
	MUSTARD_PICKED_UP
}

var status := STATUS.START

func _process(_delta: float) -> void:
	if status == STATUS.MUSTARD_PICKED_UP:
		$YellowDrop.global_position = get_global_mouse_position() + Vector2(0, -5)

func deactivate_hitbox(hitbox: Control):
	hitbox.mouse_filter = Control.MOUSE_FILTER_IGNORE

func activate_hitbox(hitbox: Control):
	hitbox.mouse_filter = Control.MOUSE_FILTER_STOP

func mark_x(x_sprite: Sprite2D):
	x_sprite.visible = true
	Sounds.play_click()

func _on_marker_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			mark_x($MarkerX1)
			deactivate_hitbox(marker_hitbox)
			status = STATUS.MARKED_ONE
			GameEvents.emit_train_phase_finished()

func _on_marker_hitbox_2_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			mark_x($MarkerX2)
			deactivate_hitbox(marker_hitbox_2)
			status = STATUS.MARKED_TWO
			GameEvents.emit_train_phase_finished()

func _on_marker_hitbox_3_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			mark_x($MarkerX3)
			deactivate_hitbox(marker_hitbox_3)
			status = STATUS.MARKED_THREE
			GameEvents.emit_train_phase_finished()

func prepare_next_phase():
	if status == STATUS.MARKED_ONE:
		activate_hitbox(marker_hitbox_2)
	
	if status == STATUS.MARKED_TWO:
		activate_hitbox(marker_hitbox_3)
		lehne.visible = false
		lehne_oben.visible = true
	
	if status == STATUS.MARKED_THREE:
		$Mustard.visible = true

func _on_mustard_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			Sounds.play_click()
			status = STATUS.MUSTARD_PICKED_UP
			$YellowDrop.visible = true
			activate_hitbox(mustard_target_hitbox)
			deactivate_hitbox(mustard_hitbox)

func _on_mustard_target_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			Sounds.play_click()
			$YellowCoin.visible = true
			$YellowDrop.visible = false
			deactivate_hitbox(mustard_target_hitbox)
			GameEvents.emit_game_finished()
