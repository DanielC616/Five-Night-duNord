class_name AnimatronicPose
extends Node3D

@export var id: CameraID.Id = CameraID.Id.CAM_01
@export var animation_player: AnimationPlayer
#StringName is an internal godot string that is used by default for string that get compared a lot
# StringName have an & in front
@export var animation_name:StringName = &"idle"

func set_active(active: bool) -> void:
	visible = active
	if animation_player == null:
		return
	if active:
		animation_player.play(animation_name)
	else:
		animation_player.stop()
