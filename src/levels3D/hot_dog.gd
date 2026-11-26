class_name Chica extends RouteWalker
 
const ROUTES := {
	CameraID.Id.CAM_01: [CameraID.Id.CAM_2B, CameraID.Id.CAM_4A],
	CameraID.Id.CAM_2B: [CameraID.Id.CAM_4A],
	CameraID.Id.CAM_4A: [CameraID.Id.CAM_4B, CameraID.Id.CAM_05, CameraID.Id.CAM_06],
	CameraID.Id.CAM_05: [CameraID.Id.CAM_4A],
	CameraID.Id.CAM_06: [CameraID.Id.CAM_4B],
	CameraID.Id.CAM_4B: [CameraID.Id.CAM_06, CameraID.Id.RIGHT_DOOR]
}
 
func _pick_next() -> CameraID.Id:
	var options: Array = ROUTES[location]
	return options.pick_random()
