extends Node2D
class_name Beach

@onready var coins_hitbox: ColorRect = $CoinsHitbox
@onready var coin_in_hand: Sprite2D = $CoinInHand
@onready var placing_hitbox: ColorRect = $PlacingHitbox

enum STATUS {
	START,
	ONE_EXTRA_COIN_PLACED,
	TWO_EXTRA_COINS_PLACED,
	THREE_EXTRA_COINS_PLACED
}

enum COIN_STATUS {
	START,
	PICKED_UP,
	PLACED
}

var status := STATUS.START
var coin_status := COIN_STATUS.START

func _ready() -> void:
	pass

func pick_up(coin_sprite: Sprite2D):
	activate_hitbox(placing_hitbox)
	deactivate_hitbox(coins_hitbox)
	coin_in_hand.visible = true
	coin_sprite.visible = false
	coin_status = COIN_STATUS.PICKED_UP
	Sounds.play_click()
	
func place(coin_sprite: Sprite2D):
	activate_hitbox(coins_hitbox)
	deactivate_hitbox(placing_hitbox)
	placing_hitbox.mouse_filter = Control.MOUSE_FILTER_IGNORE
	coin_in_hand.visible = false
	coin_sprite.visible = true
	coin_status = COIN_STATUS.PLACED
	await get_tree().create_timer(0.3).timeout
	GameEvents.emit_beach_phase_finished()
	Sounds.play_click()

func prepare_next_phaes():
	coin_status = COIN_STATUS.START
	
	if status == STATUS.THREE_EXTRA_COINS_PLACED:
		$Bomb.visible = true

func deactivate_hitbox(hitbox: Control):
	hitbox.mouse_filter = Control.MOUSE_FILTER_IGNORE

func activate_hitbox(hitbox: Control):
	hitbox.mouse_filter = Control.MOUSE_FILTER_STOP

# ------------- DRAG handler ----------
func _on_coins_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			if status == STATUS.START and coin_status == COIN_STATUS.START:
				pick_up($Coin1)
			
			if status == STATUS.ONE_EXTRA_COIN_PLACED and coin_status == COIN_STATUS.START:
				pick_up($Coin2)
				
			if status == STATUS.TWO_EXTRA_COINS_PLACED and coin_status == COIN_STATUS.START:
				pick_up($Coin3)

# ------------- DROP handler ----------
func _on_placing_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			if status == STATUS.START and coin_status == COIN_STATUS.PICKED_UP:
				place($CoinPlaced1)
				status = STATUS.ONE_EXTRA_COIN_PLACED
			
			if status == STATUS.ONE_EXTRA_COIN_PLACED and coin_status == COIN_STATUS.PICKED_UP:
				place($CoinPlaced2)
				status = STATUS.TWO_EXTRA_COINS_PLACED
			
			if status == STATUS.TWO_EXTRA_COINS_PLACED and coin_status == COIN_STATUS.PICKED_UP:
				place($CoinPlaced3)
				status = STATUS.THREE_EXTRA_COINS_PLACED
				deactivate_hitbox(coins_hitbox)


func _on_bomb_hitbox_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			Sounds.play_click()
			var flag : Sprite2D = $Flag
			flag.visible = true
			flag.position.y -= 30
			var tween = create_tween()
			tween.set_trans(Tween.TRANS_QUAD)
			tween.tween_property(flag, "position:y", 30, .2).as_relative()
			GameEvents.emit_beach_phase_finished()
