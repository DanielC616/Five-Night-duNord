class_name CameraFlash
extends Node

signal flashed(camera: CameraID.Id)

@export var switcher: CameraSwitcher
@export var cooldown_manager: FlashCooldownManager
@export var sound:AudioStreamPlayer

var is_disabled: bool = false

var _current_cam: CameraID.Id = CameraID.Id.CAM_01


func _ready() -> void:
	switcher.camera_changed.connect(func(id: CameraID.Id): _current_cam = id)


func trigger() -> void:
	if is_disabled or not cooldown_manager.can_flash():
		return
	
	cooldown_manager.trigger_cooldown()
	flashed.emit(_current_cam)
	sound.play()
