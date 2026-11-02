class_name Door
extends MeshInstance3D

signal door_state_changed(isOpen:bool)

@export_group("Transitions")
@export var door:MeshInstance3D
@export var open_pos:Vector3 = Vector3(0,6,0)
@export var closed_pos:Vector3 = Vector3.ZERO
@export var door_speed:float

@export_group("Audio")
@export var movement_audio_player:AudioStreamPlayer3D
@export var impact_audio_player:AudioStreamPlayer3D
@export var open_loop_sound:AudioStream
@export var close_loop_sound:AudioStream
@export var slam_loop_sound:AudioStream
#the vertical offset is how high to push the door up
var open_door_vertical_offset:float = 6.0
var current_tween:Tween
var isOpen:bool


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	door.position = open_pos
	isOpen = true
	door_state_changed.emit(isOpen)
	
	

func toggle_door() -> void:
	
	#security verification for valid mesh
	if not is_instance_valid(door):
		return
	#inverts boolean
	isOpen = !isOpen
	
	door_state_changed.emit(isOpen)
	
	#checks if its created and running, and stops it if so
	if current_tween and current_tween.is_running():
		current_tween.kill()
	if movement_audio_player:
		movement_audio_player.stop()
		
	_play_movement_sound()
	
	var target_pos:Vector3 = open_pos if isOpen else closed_pos
	
	#set trans pone la trans que se come migue
	#ahora a lo serio, set trans crea una curva cubica
	#esta curva es aplicada con el set_ease que hace que empiece lento y termine rapido
	#esto es basicamente decorando la mini animación de la puerta cerrando
	current_tween = door.create_tween()
	current_tween.set_trans(Tween.TRANS_CUBIC)
	current_tween.set_ease(Tween.EASE_IN)
	
	current_tween.tween_property(door,"position",target_pos,door_speed)
	#le hace delay, llama on_movement_finished apenas acabe la animacion de abrir/cerrar
	current_tween.tween_callback(_on_movement_finished)

func _play_movement_sound() -> void:
	if not movement_audio_player:
		return
	movement_audio_player.stream = open_loop_sound if isOpen else close_loop_sound
	movement_audio_player.play()
	
	
func _on_movement_finished() -> void:
	#acaba el loop de sonido del movimiento
	if movement_audio_player:
		movement_audio_player.stop()
	if impact_audio_player and slam_loop_sound:
		impact_audio_player.stream = slam_loop_sound
		impact_audio_player.play()
