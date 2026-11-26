class_name AnimatronicPose
extends Node3D

@export var id: CameraID.Id = CameraID.Id.CAM_01
@export var animation_player: AnimationPlayer
#StringName is an internal godot string that is used by default for string that get compared a lot
# StringName have an & in front


func set_active(active: bool) -> void:
	visible = active
	if not animation_player:
		animation_player = find_child("AnimationPlayer*", true, false) as AnimationPlayer
	if not animation_player:
		return

	if active:
		var anim_list := animation_player.get_animation_list()
		if not anim_list.is_empty():
			var anim_name: String = anim_list[0]
			for a in anim_list:
				if a != "RESET" and not a.ends_with("/RESET"):
					anim_name = a
					break
			animation_player.play(anim_name)
			animation_player.seek(animation_player.current_animation_length, true)
			animation_player.pause()
		else:
			animation_player.play()
	else:
		animation_player.stop()
