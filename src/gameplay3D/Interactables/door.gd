class_name Door
extends Node3D

signal open
signal closed


@export var location:CameraID.Id

@export_group("Transitions")
@export var door_mesh:MeshInstance3D
@export var open_pos:Vector3 = Vector3(0,4,0)
@export var closed_pos:Vector3 = Vector3.ZERO

const door_speed:float = 0.4


@onready var impact_audio_player: AudioStreamPlayer3D = $ImpactAudio
@onready var movement_audio_player: AudioStreamPlayer3D = $MovementAudio

const open_loop_sound = preload("res://assets/audio/sfx/doors/heavy_door_open-close_1.ogg")
const close_loop_sound = preload("res://assets/audio/sfx/doors/Movement.wav")
const slam_loop_sound = preload("res://assets/audio/sfx/doors/Slam.wav")

const SLAM_LEAD_TIME:float = 0.3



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
	current_tween.tween_callback(_emit_signal)
	
	if not _is_open:
		# fires the slam sound slightlu before
		get_tree().create_timer(max(door_speed - SLAM_LEAD_TIME, 0.0)).timeout.connect(_play_slam)

func _play_movement_sound() -> void:
	if not movement_audio_player:
		return
	
	if _is_open:
		movement_audio_player.stream = open_loop_sound
	else:
		movement_audio_player.stream = close_loop_sound
	movement_audio_player.play()
	
	

func _play_slam() -> void:
	if _is_open:  # door was reopened in the meantime, skip
		return
	impact_audio_player.stream = slam_loop_sound
	impact_audio_player.play()
	

func _emit_signal():
	if _is_open:
		open.emit()
		
	else:
		closed.emit()
		


func lock_open() -> void:
	if not _is_open:
		toggle_door()
	_disabled = true
