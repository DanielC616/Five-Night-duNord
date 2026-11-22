extends Node



@export var time_label:Label

var game_time:float
var hour:int


func _process(delta: float) -> void:
	if game_time < 5.0:
		game_time += delta
	else:
		change_time()
		game_time = 0


func change_time():
	hour +=1
	time_label.text = str(hour)+"AM"
	
	if hour >= 6:
		SceneChanger.change_scene("res://src/levels2D/victory_screen.tscn")
