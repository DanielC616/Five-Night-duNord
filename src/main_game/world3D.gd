extends Node2D

@onready var new_game_b: Button = $CanvasLayer/New_game
@onready var continue_b: Button = $CanvasLayer/Continue
@onready var sifth_night: Button = $"CanvasLayer/6th_Night"
@onready var custom_night: Button = $CanvasLayer/Custom_night
@onready var settings: Button = $CanvasLayer/Settings
@onready var fifth_night: Button = $"CanvasLayer/5th_Night"



func _ready() -> void:
	new_game_b.pressed.connect(start_game)

func start_game():
	var world3D:PackedScene = load("res://src/levels3D/fnau_3d_level.tscn")
	get_tree().change_scene_to_packed(world3D)
	
