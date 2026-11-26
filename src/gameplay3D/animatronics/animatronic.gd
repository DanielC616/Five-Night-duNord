@abstract class_name Animatronic extends Node

signal moved(from:CameraID.Id, to:CameraID.Id)
signal entered_office(who: Animatronic)
signal jumpscare_requested(rig: JumpscareRig)

const MAX_AI_LEVEL:int = 20
const NEAR_LOCATIONS:Array[CameraID.Id]= [CameraID.Id.OFFICE, CameraID.Id.LEFT_DOOR, CameraID.Id.RIGHT_DOOR, CameraID.Id.WINDOW]

@export var animatronic_id:String
@export var ai_level:int = 0
@export var move_timer:Timer
@export var start_location := CameraID.Id.CAM_01
@export var step_sound: AudioStreamPlayer
@export var step_sound_3d: AudioStreamPlayer3D 
@export var jumpscare_rig: JumpscareRig

var location: CameraID.Id
var is_stalled := false
var _poses: Dictionary[CameraID.Id, AnimatronicPose] = {}

func _enter_tree() -> void:
	add_to_group("animatronics")

func _ready() -> void:
	ai_level = NightConfig.get_ai(PlayerData.level,animatronic_id)
	for child in get_children():
		if child is AnimatronicPose:
			_poses[child.id] = child
	location = start_location
	_show_pose()
			
	move_timer.timeout.connect(_on_timer)
	move_timer.start()
			
			
func _on_timer() -> void:
	if is_stalled or not _passes_roll():
		return
	_on_opportunity()


func _passes_roll() -> bool:
	return randi_range(1,MAX_AI_LEVEL) <= ai_level
	


func _move_to(new_location:CameraID.Id) -> void:
	var old_location = location
	location = new_location
	_show_pose()
	_play_step_sound()
	moved.emit(old_location, new_location)
	print("I've moved from"+str(old_location)+str(new_location))


func enter_office() -> void:
	_move_to(CameraID.Id.OFFICE)
	entered_office.emit(self)

func is_in_office() -> bool:
	return location == CameraID.Id.OFFICE

func attack() -> void:
	_jumpscare()

func _jumpscare() -> void:
	jumpscare_requested.emit(jumpscare_rig)

func set_disabled(value: bool) -> void:   # new
	is_stalled = value
	if value:
		move_timer.stop()
	else:
		move_timer.start()


func _show_pose() -> void:
	for id in _poses:
		_poses[id].set_active(id==location)
		
		
func _play_step_sound() -> void:
	if location in NEAR_LOCATIONS and step_sound_3d:
		if _poses.has(location):
			step_sound_3d.global_position = _poses[location].global_position
		step_sound_3d.play()
	elif step_sound:
		step_sound.volume_db = _get_step_sound_db_distance()
		step_sound.play()

func set_ai_level(new_level:int):
	ai_level = new_level

func _get_step_sound_db_distance() -> float:
	match location:
		CameraID.Id.CAM_09, CameraID.Id.CAM_10, CameraID.Id.CAM_11:
			return -18.0
		CameraID.Id.CAM_01, CameraID.Id.CAM_2A, CameraID.Id.CAM_2B, \
		CameraID.Id.CAM_07, CameraID.Id.CAM_3A, \
		CameraID.Id.CAM_4A, CameraID.Id.CAM_05:
			return -14.0
		CameraID.Id.CAM_3B, CameraID.Id.CAM_4B, CameraID.Id.CAM_06:
			return -10.0
		CameraID.Id.OFFICE:
			return -6.0
	return -8.0   # para las puertas, ventanas y demás
@abstract func _on_opportunity() -> void
