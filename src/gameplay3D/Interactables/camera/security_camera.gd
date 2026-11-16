class_name SecurityCamera
extends Camera3D

@export var id: CameraID.Id = CameraID.Id.CAM_01

#enter tree is called earlier then a node's ready function, preventing potential sync issues
#with CameraSwitcher
func _enter_tree() -> void:
	add_to_group("security_cams")
