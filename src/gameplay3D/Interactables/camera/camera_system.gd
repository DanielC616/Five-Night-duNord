class_name CameraSystem
extends Node

enum Camera{CAM_01,CAM_2A,CAM_2B,CAM_3A,CAM_3B,CAM_4A,CAM_4B,CAM_05,CAM_06,CAM_07,CAM_08,CAM_09,CAM_10,CAM_11,CAM_12}

@export var cam_buttons:Array[CameraButton]

@onready var camera_ui: Control = $"../UI/CAMERA_UI"
@onready var monitor: AnimatedSprite2D = $"../UI/Monitor"
@onready var player_3d: CharacterBody3D = $"../player_3D"

var on_monitor:bool
@onready var current_camera:Camera = CameraSystem.Camera.CAM_01

func _ready() -> void:
	monitor.hide()
	monitor.stop()
	camera_ui.hide()
	for button in cam_buttons:
		cam_buttons[button].pressed.connect(switch_camera.bind(button.camera))
	
func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Monitor"):
		toggle_monitor()

func toggle_monitor() -> void:
	if monitor.is_playing():
		return
	
	on_monitor = !on_monitor
	if on_monitor:
		monitor.show()
		monitor.play()
		await monitor.animation_finished
		camera_ui.show()
		#we pause the player in order not to process 3D world input and movement
		player_3d.process_mode = Node.PROCESS_MODE_DISABLED
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		monitor.show()
		monitor.play_backwards()
		camera_ui.hide()
		player_3d.process_mode = Node.PROCESS_MODE_INHERIT
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		await monitor.animation_finished
		monitor.hide()
		
func switch_camera(val:Camera):
	current_camera = val


func change_camera():
	pass
