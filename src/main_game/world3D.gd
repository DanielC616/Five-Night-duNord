extends Node2D

@onready var new_game_b: Button = $CanvasLayer/HBox1/New_game
@onready var continue_b: Button = $CanvasLayer/HBox1/Continue
@onready var sifth_night: Button = $"CanvasLayer/HBox1/6th_Night"
@onready var custom_night: Button = $CanvasLayer/Custom_night
@onready var settings: Button = $CanvasLayer/HBox2/Settings
@onready var controls: Button = $CanvasLayer/HBox2/Controls
@onready var fifth_night: Button = $"CanvasLayer/HBox2/5th_Night"

#For UI Click sound effect and more
var sounds: Sounds
const SOUNDS_SCENE := preload("res://src/main_game/sounds.tscn")



func _ready() -> void:
	
	sounds = SOUNDS_SCENE.instantiate()
	add_child(sounds)
	
	new_game_b.pressed.connect(_on_new_game_pressed)
	continue_b.pressed.connect(start_game)

func start_game() -> void:
	sounds.play_click()
	SceneChanger.change_scene("res://src/levels3D/fnau_3d_level.tscn")
	
func _on_new_game_pressed() -> void:
	PlayerData.progress_level = 1
	PlayerData.beat_game = false
	PlayerData.beat6 = false
	PlayerData.save()
	sounds.play_click()
	SceneChanger.change_scene("res://src/levels2D/control.tscn")


func _on_sixth_night_pressed() -> void:
	if PlayerData.beat_game == true:
		PlayerData.level = 6
		sounds.play_click()
		start_game()


func _on_fifth_night_pressed() -> void:
	if PlayerData.beat_game == true:
		PlayerData.level = 5
		sounds.play_click()
		start_game()


func _on_settings_pressed() -> void:
	sounds.play_click()
	SceneChanger.change_scene("res://src/main_game/Settings/Settings.tscn")


func _on_controls_pressed() -> void:
	sounds.play_click()
	SceneChanger.change_scene("res://src/main_game/Settings/controlSettings.tscn")
