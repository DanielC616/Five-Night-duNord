class_name first_scene extends Node2D

func _on_timer_timeout() -> void:
	SceneChanger.change_scene("res://src/levels3D/fnau_3d_level.tscn")
