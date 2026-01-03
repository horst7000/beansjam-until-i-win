extends Node2D
class_name School

@onready var bombs_left_1: Sprite2D = $BombsLeft1
@onready var bombs_left_0: Sprite2D = $BombsLeft0
@onready var minesweeper: Sprite2D = $Minesweeper
@onready var number_hitbox: ColorRect = $NumberHitbox
@onready var field_hitbox: ColorRect = $FieldHitbox
@onready var king_hitbox: ColorRect = $KingHitbox

const GAME_1_WON = preload("res://assets/school/game-1-won.png")
const GAME_2 = preload("res://assets/school/game-2.png")
const GAME_2_WON = preload("res://assets/school/game-2-won.png")
const GAME_3 = preload("res://assets/school/game-3.png")
const GAME_3_WON = preload("res://assets/school/game-3-won.png")

@export var number_hitbox_pos_2 : Vector2
@export var field_hitbox_pos_2 : Vector2
@export var number_hitbox_pos_3 : Vector2
@export var field_hitbox_pos_3 : Vector2
@export var screen : Sprite2D

enum STATUS {
	START,
	GAME_ONE_FINISHED,
	GAME_TWO_FINISHED,
	GAME_THREE_FINISHED
}

var status := STATUS.START

func deactivate_hitbox(hitbox: Control):
	hitbox.mouse_filter = Control.MOUSE_FILTER_IGNORE

func activate_hitbox(hitbox: Control):
	hitbox.mouse_filter = Control.MOUSE_FILTER_STOP

func _on_number_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			finish_minesweeper()

func _on_field_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			finish_minesweeper()

func _on_king_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			Sounds.play_click()
			var tween = create_tween()
			tween.set_trans(Tween.TRANS_ELASTIC)
			tween.tween_property($King1, "rotation_degrees", 60, 1).as_relative()
			tween.parallel().tween_property($King2, "position:y", 100, 1).as_relative()
			deactivate_hitbox(king_hitbox)
			await tween.finished
			GameEvents.emit_school_phase_finished()

func finish_minesweeper():
	Sounds.play_click()
	deactivate_hitbox(number_hitbox)
	deactivate_hitbox(field_hitbox)
	if status == STATUS.START:
		minesweeper.texture = GAME_1_WON
		status = STATUS.GAME_ONE_FINISHED
		bombs_left_1.visible = false
	
	elif status == STATUS.GAME_ONE_FINISHED:
		minesweeper.texture = GAME_2_WON
		status = STATUS.GAME_TWO_FINISHED
		bombs_left_1.visible = false
	
	elif status == STATUS.GAME_TWO_FINISHED:
		minesweeper.texture = GAME_3_WON
		status = STATUS.GAME_THREE_FINISHED
		bombs_left_1.visible = false
	
	GameEvents.emit_school_phase_finished()

func start_game(index: int):
	if index == 2:
		minesweeper.texture = GAME_2
		field_hitbox.position = field_hitbox_pos_2
		number_hitbox.position = number_hitbox_pos_2
	if index == 3:
		minesweeper.texture = GAME_3
		field_hitbox.position = field_hitbox_pos_3
		number_hitbox.position = number_hitbox_pos_3
	bombs_left_1.visible = true
	activate_hitbox(number_hitbox)
	activate_hitbox(field_hitbox)

func prepare_next_phase():
	if status == STATUS.GAME_ONE_FINISHED:
		start_game(2)
		
	if status == STATUS.GAME_TWO_FINISHED:
		start_game(3)
	
	if status == STATUS.GAME_THREE_FINISHED:
		activate_hitbox(king_hitbox)
		screen.position.y -= 220
