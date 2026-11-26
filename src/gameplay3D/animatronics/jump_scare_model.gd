class_name JumpscareModel
extends Node3D

@export var animatronic_id: String
var animation_player: AnimationPlayer
@export var duration: float = 1.6
@export var jumpscare_sound: AudioStream


func _ready() -> void:
	if animation_player == null:
		animation_player = find_child("AnimationPlayer*", true, false) as AnimationPlayer
	hide()
	_set_always(self)


func play() -> void:
	show()
	animation_player.stop()
	animation_player.play(animation_player.autoplay)


func stop() -> void:
	hide()
	animation_player.stop()


func _set_always(node: Node) -> void:
	node.process_mode = Node.PROCESS_MODE_ALWAYS
	for c in node.get_children():
		_set_always(c)
