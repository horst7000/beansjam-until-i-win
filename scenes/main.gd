extends Node2D

@onready var game: Node2D = $Game

func _ready() -> void:
	GameEvents.game_finished.connect(handle_game_finished)

func handle_game_finished():
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_file("res://scenes/credits.tscn")
