class_name JumpscareRig
extends Node3D

@export var camera: Camera3D
@export var sound: AudioStreamPlayer
@export var duration: float = 1.6
@export var shake_strength: float = 0.08

@onready var characters_container: Node3D = $CharactersContainer

var _is_shaking: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()

func _process(_delta: float) -> void:
	if _is_shaking and camera:
		camera.h_offset = randf_range(-shake_strength, shake_strength)
		camera.v_offset = randf_range(-shake_strength, shake_strength)
		camera.rotation_degrees.z = randf_range(-shake_strength * 20.0, shake_strength * 20.0)

func play_for(animatronic_id: String) -> void:
	show()
	camera.make_current()

	#Show only the attacking character
	var active_char: Node = null
	if characters_container:
		for child in characters_container.get_children():
			var matches: bool = child.name.to_lower().contains(animatronic_id.to_lower())
			child.visible = matches
			if matches:
				active_char = child

	# Play attack animation
	if active_char:
		active_char.process_mode = Node.PROCESS_MODE_ALWAYS
		var anim: AnimationPlayer = active_char.find_child("AnimationPlayer*", true, false)
		if anim:
			anim.process_mode = Node.PROCESS_MODE_ALWAYS
			var anim_list := anim.get_animation_list()
			if not anim_list.is_empty():
				var track: String = anim_list[0]
				for a in anim_list:
					if a != "RESET" and not a.ends_with("/RESET"):
						track = a
						break
				anim.play(track)

	# Sound and camera shake
	if sound:
		sound.play()

	_is_shaking = true
	await get_tree().create_timer(duration).timeout
	_is_shaking = false

	#Reset camera
	camera.h_offset = 0.0
	camera.v_offset = 0.0
	camera.rotation_degrees.z = 0.0


		
