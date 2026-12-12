extends Node



@export var time_label:Label

var game_time:float
var hour:int


func _process(delta: float) -> void:
	if game_time < 60.0:
		game_time += delta
	else:
		change_time()
		game_time = 0


func change_time():
	hour +=1
	_apply_ai_bumps(hour)
	time_label.text = str(hour)+"AM"
	
	if hour >= 6:
		var beaten_night = PlayerData.level
		PlayerData.complete_night()
		PlayerData.level +=1
		
		var minigame := NightConfig.get_minigame(beaten_night)
		if minigame != "":
			SceneChanger.change_scene(minigame)
		else:
			if beaten_night == 6:
				SceneChanger.change_scene("res://src/levels2D/final_victory.tscn")
			else:
				SceneChanger.change_scene("res://src/levels2D/victory_screen.tscn")
		



func _apply_ai_bumps(h: int) -> void:
	var bumps := NightConfig.get_bumps(h)
	for anim in get_tree().get_nodes_in_group("animatronics"):
		if anim.ai_level > 0 and bumps.has(anim.animatronic_id):
			anim.set_ai_level(anim.ai_level + bumps[anim.animatronic_id])
