extends Node2D
class_name Desk

enum STATUS {
	START,
	ONE_PIECE_MOVED,
	TWO_PIECES_MOVED,
	THREE_PIECES_MOVED,
}

enum PIECE_STATUS {
	START,
	PICKED_UP,
	MOVED
}

@export var final_pawn_position : Vector2
@export var final_queen_position : Vector2
@export var final_bishop_position : Vector2
@export var holding_offset: Vector2

# pieces hitboxes
@onready var pawn_hitbox: ColorRect = $Pawn/PawnHitbox
@onready var queen_hitbox: ColorRect = $Queen/QueenHitbox
@onready var bishop_hitbox: ColorRect = $Bishop/BishopHitbox
# drop hitboxes
@onready var pawn_drop_hitbox: ColorRect = $PawnDropHitbox
@onready var queen_drop_hitbox: ColorRect = $QueenDropHitbox
@onready var bishop_drop_hitbox: ColorRect = $BishopDropHitbox

@onready var letter_hitbox: ColorRect = $Brief2/BriefHitbox


var status := STATUS.START
var pawn_status := PIECE_STATUS.START
var queen_status := PIECE_STATUS.START
var bishop_status := PIECE_STATUS.START
var is_any_piece_picked_up : bool:
	get():
		return pawn_status == PIECE_STATUS.PICKED_UP or queen_status == PIECE_STATUS.PICKED_UP or bishop_status == PIECE_STATUS.PICKED_UP
var moved_pieces := 0


func _process(_delta: float) -> void:
	if pawn_status == PIECE_STATUS.PICKED_UP:
		$Pawn.global_position = get_global_mouse_position() + holding_offset
		
	if queen_status == PIECE_STATUS.PICKED_UP:
		$Queen.global_position = get_global_mouse_position() + holding_offset
	
	if bishop_status == PIECE_STATUS.PICKED_UP:
		$Bishop.global_position = get_global_mouse_position() + holding_offset


func deactivate_hitbox(hitbox: Control):
	hitbox.mouse_filter = Control.MOUSE_FILTER_IGNORE

func activate_hitbox(hitbox: Control):
	hitbox.mouse_filter = Control.MOUSE_FILTER_STOP

func deactivate_piece_hitboxes():
	deactivate_hitbox(pawn_hitbox)
	deactivate_hitbox(queen_hitbox)
	deactivate_hitbox(bishop_hitbox)

func activate_left_piece_hitboxes():
	if pawn_status == PIECE_STATUS.START:
		activate_hitbox(pawn_hitbox)
	if queen_status == PIECE_STATUS.START:
		activate_hitbox(queen_hitbox)
	if bishop_status == PIECE_STATUS.START:
		activate_hitbox(bishop_hitbox)

func pick_up(piece_sprite: Sprite2D):
	piece_sprite.z_index += 1
	deactivate_piece_hitboxes()
	Sounds.play_click()

func drop(piece_sprite: Sprite2D, final_position: Vector2):
	piece_sprite.z_index -= 1
	piece_sprite.position = final_position
	increase_moved_pieces_count()
	Sounds.play_click()
	GameEvents.emit_desk_phase_finished()
	
func prepare_next_phase():
	activate_left_piece_hitboxes()
	
	if status == STATUS.THREE_PIECES_MOVED:
		$Brief3.visible = false
		$Brief2.position.x -= 60
		activate_hitbox(letter_hitbox)

# ------------- DRAG handler ----------
func _on_pawn_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			pawn_status = PIECE_STATUS.PICKED_UP
			pick_up($Pawn)
			activate_hitbox(pawn_drop_hitbox)

func _on_queen_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			queen_status = PIECE_STATUS.PICKED_UP
			pick_up($Queen)
			activate_hitbox(queen_drop_hitbox)

func _on_bishop_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			bishop_status = PIECE_STATUS.PICKED_UP
			pick_up($Bishop)
			activate_hitbox(bishop_drop_hitbox)

# ------------- DROP handler ----------
func _on_pawn_drop_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			pawn_status = PIECE_STATUS.MOVED
			drop($Pawn, final_pawn_position)
			deactivate_hitbox(pawn_drop_hitbox)

func _on_queen_drop_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			queen_status = PIECE_STATUS.MOVED
			drop($Queen, final_queen_position)
			deactivate_hitbox(queen_drop_hitbox)

func _on_bishop_drop_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			bishop_status = PIECE_STATUS.MOVED
			drop($Bishop, final_bishop_position)
			deactivate_hitbox(bishop_drop_hitbox)

func increase_moved_pieces_count():
	moved_pieces += 1
	if moved_pieces == 3:
		status = STATUS.THREE_PIECES_MOVED

func _on_brief_2_letter_finished() -> void:
	deactivate_hitbox(letter_hitbox)
	GameEvents.emit_desk_phase_finished()
