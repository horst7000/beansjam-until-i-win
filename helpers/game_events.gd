extends Node

signal beach_phase_finished
signal desk_phase_finished
signal school_phase_finished
signal train_phase_finished
signal game_finished

func emit_beach_phase_finished(): beach_phase_finished.emit()
func emit_desk_phase_finished(): desk_phase_finished.emit()
func emit_school_phase_finished(): school_phase_finished.emit()
func emit_train_phase_finished(): train_phase_finished.emit()
func emit_game_finished(): game_finished.emit()
