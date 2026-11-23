class_name JumpscareRig extends Node3D

# the idea behind this class is to have a copy of the office somewhere else separate with a rig to
#animate a jumpscare
#it will take over the player's camera with make_current()
# i forgor to mention it last time, but the idea came from the Batman arkham games
# where the game has stuff happen offscreen in different rooms then actual geometry for
# the Riddler calls and death screens where villains taunt you after death
@export var camera: Camera3D
@export var animation_player: AnimationPlayer
@export var animation_name: StringName = "jumpscare"
@export var sound: AudioStreamPlayer
@export var duration := 1.5

func _ready() -> void:
	# current idea is to pause everything else in the game, so this is necessary
	#by the time I'm writing this, it's all a theoretical room
	# since artist team has been behind schedule on 3D models
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()

func play() -> void:
	show()
	camera.make_current()
	if sound:
		sound.play()
	animation_player.play(animation_name)
	await get_tree().create_timer(duration).timeout
	SceneChanger.change_scene("res://src/levels2D/death_screen.tscn")
