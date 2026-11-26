class_name death extends Node2D

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
func _on_timer_timeout() -> void:
	
	SceneChanger.change_scene("res://src/main_game/node_2d.tscn")
	
