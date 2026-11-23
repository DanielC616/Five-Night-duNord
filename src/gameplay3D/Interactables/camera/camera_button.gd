class_name CameraButton
extends Button
#yeah, this was made only to assign it the camera enum value
#most of the logic is already dealt with the basic button
#Cam 01 is just a fallback default just in case, better to have
#a fallback then an execution error

signal camera_selected(id:CameraID.Id)

@export var id: CameraID.Id = CameraID.Id.CAM_01

func _ready() -> void:
	grab_focus()
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	camera_selected.emit(id)
