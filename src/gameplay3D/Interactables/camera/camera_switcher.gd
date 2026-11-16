class_name CameraSwitcher
extends Node

signal camera_changed(id: CameraID.Id)

var _lookup: Dictionary[CameraID.Id, SecurityCamera] = {}

func _ready() -> void:
	for cam:SecurityCamera in get_tree().get_nodes_in_group("security_cams"):
		_lookup[cam.id] = cam

func switch_to(id: CameraID.Id) -> void:
	var cam := _lookup.get(id) as SecurityCamera
	if cam == null:
		push_warning("No camera for " + CameraID.Id.keys()[id])
		return
	# para mis compañeros, otra vez, make current le da la prioridad a esta camara
	# el subviewport tiene o va a tener como 15 camaras, make current decide cambia
	# la prioridad a esta
	cam.make_current()
	camera_changed.emit(id)
