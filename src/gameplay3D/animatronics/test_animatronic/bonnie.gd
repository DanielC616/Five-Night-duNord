class_name Bonnie extends RouteWalker
 
const ROUTES := {
	CameraID.Id.CAM_01: [CameraID.Id.CAM_2A],
	CameraID.Id.CAM_2A: [CameraID.Id.CAM_3A, CameraID.Id.CAM_07],
	CameraID.Id.CAM_3A: [CameraID.Id.CAM_3B, CameraID.Id.CAM_07],
	CameraID.Id.CAM_07: [CameraID.Id.CAM_3A, CameraID.Id.CAM_3B],
	CameraID.Id.CAM_3B: [CameraID.Id.LEFT_DOOR]
}
 
func _pick_next() -> CameraID.Id:
	var options: Array = ROUTES[location]
	return options.pick_random()
