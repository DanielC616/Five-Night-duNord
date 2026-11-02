class_name switch

extends StaticBody3D
@export_group("Connections")
@export var door:MeshInstance3D
@export var lever:MeshInstance3D
@export var lever_static_body:StaticBody3D

@export var animation:AnimationPlayer

@export_group("Audio")
@export var movement_audio_player:AudioStreamPlayer3D
@export var impact_audio_player:AudioStreamPlayer3D
@export var open_loop_sound:AudioStream
@export var close_loop_sound:AudioStream
@export var slam_loop_sound:AudioStream

var isOn:bool = false


func interact() -> void:
	if door.has_method("toggle_door"):
	
		if movement_audio_player:
			movement_audio_player.stop()
		
		_play_movement_sound()
	
		if animation.current_animation !="open" and animation.current_animation !="close":
			isOn = !isOn
			if !isOn:
				animation.play("close")
			if isOn:
				animation.play("open")
				
			door.toggle_door()
		
		await animation.animation_finished
		_on_movement_finished()
		
		

func _play_movement_sound() -> void:
	if not movement_audio_player:
		return
	movement_audio_player.stream = open_loop_sound if isOn else close_loop_sound
	movement_audio_player.play()
	
	
func _on_movement_finished() -> void:
	#acaba el loop de sonido del movimiento
	if movement_audio_player:
		movement_audio_player.stop()
	if impact_audio_player and slam_loop_sound:
		impact_audio_player.stream = slam_loop_sound
		impact_audio_player.play()
