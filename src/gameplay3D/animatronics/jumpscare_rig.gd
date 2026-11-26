class_name JumpscareRig
extends Node3D

@export var camera: Camera3D
@export var sound: AudioStreamPlayer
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
	var model: JumpscareModel = null
	for child in characters_container.get_children():
		var m := child as JumpscareModel
		if m and m.animatronic_id.to_lower() == animatronic_id.to_lower():
			model = m
		elif m:
			m.stop()

	if model == null:
		return

	show()
	camera.make_current()
	model.play()

	if sound:
		if model.jumpscare_sound:
			sound.stream = model.jumpscare_sound
		sound.play()

	_is_shaking = true
	await get_tree().create_timer(model.duration).timeout
	_is_shaking = false

	camera.h_offset = 0.0
	camera.v_offset = 0.0
	camera.rotation_degrees.z = 0.0


		
