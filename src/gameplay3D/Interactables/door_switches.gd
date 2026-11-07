class_name Switch

extends InteractableNode

@export_group("Connections")
@export var door:Door
@export var animation:AnimationPlayer

@export_group("Audio")
@export var movement_audio_player:AudioStreamPlayer3D
@export var impact_audio_player:AudioStreamPlayer3D
@export var open_loop_sound:AudioStream
@export var close_loop_sound:AudioStream
@export var slam_loop_sound:AudioStream

var isOn:bool = false


func interact() -> void:
	
	if animation.is_playing():
		return
	
	if movement_audio_player:
		movement_audio_player.stop()
	
	isOn = !isOn
	_play_movement_sound()
	animation.play("open" if isOn else "close")
	door.toggle_door()
	
	await animation.animation_finished
	_on_movement_finished()


func _play_movement_sound() -> void:
	if movement_audio_player:
		movement_audio_player.stream = open_loop_sound if isOn else close_loop_sound
		movement_audio_player.play()

	
func _on_movement_finished() -> void:
	#acaba el loop de sonido del movimiento
	if movement_audio_player:
		movement_audio_player.stop()
	if impact_audio_player and slam_loop_sound:
		impact_audio_player.stream = slam_loop_sound
		impact_audio_player.play()
