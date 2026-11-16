extends Node3D

@onready var event_bus:Node = $Office_Message_Bus

@export var camera_ui: CameraUI
@export var switcher: CameraSwitcher

func _ready() -> void:
	camera_ui.camera_selected.connect(switcher.switch_to)
