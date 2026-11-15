class_name CameraUI
extends Control

signal camera_selected(id: CameraID.Id)

@export var monitor: MonitorController

func _ready() -> void:
	hide()
	monitor.opened.connect(show)
	monitor.closing.connect(hide)
	for button: CameraButton in find_children("*", "CameraButton"):
		button.camera_selected.connect(camera_selected.emit)
