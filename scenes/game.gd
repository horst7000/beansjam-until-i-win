extends Node2D

@onready var camera_2d: Camera2D = $Camera2D

@onready var beach: Beach = $Beach
@onready var desk: Desk = $Desk
@onready var school: School = $School
@onready var train: Train = $Train


func _ready() -> void:
	GameEvents.beach_phase_finished.connect(handle_beach_phase_finished)
	GameEvents.desk_phase_finished.connect(handle_desk_phase_finished)
	GameEvents.school_phase_finished.connect(handle_school_phase_finished)
	GameEvents.train_phase_finished.connect(handle_train_phase_finished)

func handle_beach_phase_finished():
	desk.prepare_next_phase()
	animate_camera(desk.position)

func handle_desk_phase_finished():
	school.prepare_next_phase()
	animate_camera(school.position)

func handle_school_phase_finished():
	train.prepare_next_phase()
	animate_camera(train.position)

func handle_train_phase_finished():
	beach.prepare_next_phaes()
	animate_camera(beach.position)

func animate_camera(final_position: Vector2):
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.tween_interval(0.3)
	tween.tween_property(camera_2d, "position", final_position, 1)
