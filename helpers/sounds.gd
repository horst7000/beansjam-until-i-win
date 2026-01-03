extends Node

const MUSIC = preload("res://assets/sounds/relaxing-music-for-reflection-and-creativity-16102.mp3")
#const CLICK = preload("res://assets/sounds/click-234708.mp3")
const CLICK = preload("res://assets/sounds/click-234708.wav")

var music_player : AudioStreamPlayer
var click_player : AudioStreamPlayer

func _ready() -> void:
	music_player = init_player(MUSIC)
	music_player.play()
	
	click_player = init_player(CLICK)
	
func init_player(stream: AudioStream):
	var player = AudioStreamPlayer.new()
	player.stream = stream
	add_child(player)
	return player	

func play_click():
	click_player.play()
