class_name CameraSystem
extends Node

enum Camera{CAM_01,CAM_2A,CAM_2B,CAM_3A,CAM_3B,CAM_4A,CAM_4B,CAM_05,CAM_06,CAM_07,CAM_08,CAM_09,CAM_10,CAM_11,CAM_12}

@onready var camera_ui: Control = $"../UI/CAMERA_UI"
@onready var monitor: AnimatedSprite2D = $"../UI/Monitor"

var on_monitor:bool

func _ready() -> void:
	monitor.hide()
	monitor.stop()
	camera_ui.hide()
	
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("Monitor"):
		toggle_monitor()

func toggle_monitor() -> void:
	on_monitor = !on_monitor
	if on_monitor:
		monitor.show()
		monitor.play()
		await monitor.animation_finished
		camera_ui.show()
	else:
		monitor.show()
		monitor.play_backwards()
		camera_ui.hide()
		await monitor.animation_finished
		monitor.hide()
		
