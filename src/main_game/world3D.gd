extends Node2D

@export var new_game_b:Button
@export var continue_b: Button
@export var sixth_night_b: Button
@export var custom_night_b: Button
@export var settings_b: Button
@export var fifth_night: Button

func _ready() -> void:
	new_game_b.pressed.connect(start_game)

func start_game():
	var world3D:PackedScene = load("res://src/levels3D/fnau_3d_level.tscn")
	get_tree().change_scene_to_packed(world3D)
	
