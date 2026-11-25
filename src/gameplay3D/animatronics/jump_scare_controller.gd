class_name JumpScareController extends Node
@export var animatronics:Array[Animatronic]

signal started
signal finished

var _is_playing:bool = false

func _ready() -> void:
	#for the moment I'll pause the tree's pausable nodes, so this needs to always be active
	process_mode = Node.PROCESS_MODE_ALWAYS
	for animatronic in animatronics:
		animatronic.jumpscare_requested.connect(play)
		
func play(rig: JumpscareRig) -> void:
	if _is_playing or rig == null:
		return
	_is_playing = true
	get_tree().paused = true
	started.emit()
	await rig.play()
	finished.emit()
	get_tree().paused = false
	SceneChanger.change_scene("res://src/levels2D/death_screen.tscn")
