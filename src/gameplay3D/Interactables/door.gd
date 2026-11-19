class_name Door
extends Node3D



@export var location:CameraID.Id

@export_group("Transitions")
@export var door_mesh:MeshInstance3D
@export var open_pos:Vector3 = Vector3(0,4,0)
@export var closed_pos:Vector3 = Vector3.ZERO
@export var door_speed:float


@onready var impact_audio_player: AudioStreamPlayer3D = $ImpactAudio
@onready var movement_audio_player: AudioStreamPlayer3D = $MovementAudio

@onready var open_loop_sound = preload("res://assets/audio/sfx/doors/heavy_door_open-close_1.ogg")
@onready var close_loop_sound = preload("res://assets/audio/sfx/doors/Movement.mp3")
@onready var slam_loop_sound = preload("res://assets/audio/sfx/doors/Slam.mp3")



var current_tween:Tween

var _disabled:bool = false
var _is_open:bool

var is_open:bool:
	get:
		return _is_open
	set(value):
		if _is_open != value:
			_is_open = value


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	door_mesh.position = open_pos
	is_open = true

func toggle_door() -> void:
	if _disabled:
		#note for later, in this line, add a disabled door sound
		return
	
	#security verification for valid mesh
	if not is_instance_valid(door_mesh):
		return
	#inverts boolean
	is_open = !is_open
	
	#checks if its created and running, and stops it if so
	if current_tween and current_tween.is_running():
		current_tween.kill()
	if movement_audio_player:
		movement_audio_player.stop()
		
	_play_movement_sound()
	
	var target_pos:Vector3 = open_pos if _is_open else closed_pos
	
	#set trans pone la trans que se come migue
	#ahora a lo serio, set trans crea una curva cubica
	#esta curva es aplicada con el set_ease que hace que empiece lento y termine rapido
	#esto es basicamente decorando la mini animación de la puerta cerrando
	current_tween = door_mesh.create_tween()
	current_tween.set_trans(Tween.TRANS_CUBIC)
	current_tween.set_ease(Tween.EASE_IN)
	
	current_tween.tween_property(door_mesh,"position",target_pos,door_speed)
	#le hace delay, llama on_movement_finished apenas acabe la animacion de abrir/cerrar
	current_tween.tween_callback(_on_movement_finished)

func _play_movement_sound() -> void:
	if not movement_audio_player:
		return
	
	if _is_open:
		movement_audio_player.stream = open_loop_sound
	else:
		movement_audio_player.stream = close_loop_sound
	movement_audio_player.play()
	
	
func _on_movement_finished() -> void:
	#acaba el loop de sonido del movimiento
	#if movement_audio_player:
	#	movement_audio_player.stop()
	if not _is_open:
		if impact_audio_player and slam_loop_sound:
			impact_audio_player.stream = slam_loop_sound
			impact_audio_player.play()


func lock_open() -> void:
	if not _is_open:
		toggle_door()
	_disabled = true
