class_name CameraSwitcher
extends Node

signal camera_changed(id: CameraID.Id)

@export var monitor: MonitorController

var cameras: Dictionary[CameraID.Id, SecurityCamera] = {}
var active_cam: SecurityCamera

func _ready() -> void:
	for cam: SecurityCamera in get_tree().get_nodes_in_group("security_cams"):
		cameras[cam.id] = cam
		_set_light(cam, false)

	active_cam = cameras.get(CameraID.Id.CAM_01)

	if not monitor:
		monitor = get_node_or_null("../MonitorController") as MonitorController
	if monitor:
		monitor.opened.connect(func(): _set_light(active_cam, true))
		monitor.closed.connect(func(): _set_light(active_cam, false))

func switch_to(id: CameraID.Id) -> void:
	if not cameras.has(id):
		return

	# Turn off previous camera light, turn on new one
	_set_light(active_cam, false)
	active_cam = cameras[id]
	active_cam.make_current()

	if monitor and monitor.is_open:
		_set_light(active_cam, true)

	camera_changed.emit(id)

func _set_light(cam: SecurityCamera, on: bool) -> void:
	if cam and cam.get_node_or_null("SpotLight3D"):
		cam.get_node("SpotLight3D").visible = on
