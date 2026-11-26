extends Control


#For UI Click sound effect and more
var sounds: Sounds
const SOUNDS_SCENE := preload("res://src/main_game/sounds.tscn")

func _ready() -> void:	
	sounds = SOUNDS_SCENE.instantiate()
	add_child(sounds)

func _on_button_pressed() -> void:
	print("PRESSED")
	sounds.play_click()
	SceneChanger.change_scene("res://src/main_game/node_2d.tscn")
