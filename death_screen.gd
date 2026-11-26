class_name death extends Node2D

func _on_timer_timeout() -> void:
	SceneChanger.change_scene("res://src/main_game/node_2d.tscn")
	Input.MOUSE_MODE_VISIBLE
