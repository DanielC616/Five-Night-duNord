extends Node2D

@onready var new_game_b: Button = $CanvasLayer/New_game
@onready var continue_b: Button = $CanvasLayer/Continue
@onready var sixth_night: Button = $"CanvasLayer/6th_Night"
@onready var settings: Button = $CanvasLayer/Settings
@onready var fifth_night: Button = $"CanvasLayer/5th_Night"

func _ready() -> void:
	new_game_b.pressed.connect(_on_new_game_pressed)
	continue_b.pressed.connect(_on_continue_pressed)
	sixth_night.pressed.connect(_on_night_6_pressed)
	
	continue_b.disabled = not FileAccess.file_exists("user://lino")
	sixth_night.disabled = not PlayerData.beat_game

func start_game(night: int) -> void:
	PlayerData.level = night
	SceneChanger.change_scene("res://src/levels3D/fnau_3d_level.tscn")

func _on_new_game_pressed() -> void:
	PlayerData.progress_level = 1
	PlayerData.beat_game = false
	PlayerData.beat6 = false
	PlayerData.save()
	start_game(1)

func _on_continue_pressed() -> void:
	start_game(PlayerData.progress_level)

func _on_night_6_pressed() -> void:
	start_game(6)
