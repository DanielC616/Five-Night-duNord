class_name ScoreObserver
extends Observer

var score_manager: ScoreManager

func _init(manager: ScoreManager) -> void:
	score_manager = manager

func on_notify(event: StringName, _data: Dictionary) -> void:
	if event == &"enemy_died":
		score_manager.add_points(1)
		print(score_manager)
		
