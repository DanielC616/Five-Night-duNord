extends Node3D

@export var camera_ui: CameraUI
@export var switcher: CameraSwitcher

func _ready() -> void:
	camera_ui.camera_selected.connect(switcher.switch_to)
