class_name ScoreManager
extends Node

signal score_changed(new_score: int)

var score := 0

func add_points(amount: int) -> void:
	score += amount
	score_changed.emit(score)
