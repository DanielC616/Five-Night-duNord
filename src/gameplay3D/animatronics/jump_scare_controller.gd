class_name JumpScareController extends Node

@export var animatronics: Array[Animatronic]
@export var monitor: MonitorController
@export var ui: CanvasLayer

@onready var jumpscare_rig: JumpscareRig = $JumpscareRig

signal started
signal finished

var _is_playing: bool = false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if not monitor:
		monitor = get_node_or_null("../CameraSystem/MonitorController") as MonitorController
	if not ui:
		ui = get_node_or_null("../../UI") as CanvasLayer
	for animatronic in animatronics:
		animatronic.jumpscare_requested.connect(func(_rig): _play(animatronic))

func _play(animatronic: Animatronic) -> void:
	if _is_playing or not jumpscare_rig:
		return
	_is_playing = true

	if monitor:
		monitor.force_close()
	if ui:
		ui.hide()

	get_tree().paused = true
	started.emit()

	var id: String = animatronic.animatronic_id if animatronic.animatronic_id != "" else str(animatronic.name)
	await jumpscare_rig.play_for(id)

	finished.emit()
	get_tree().paused = false
	SceneChanger.change_scene("res://src/levels2D/death_screen.tscn")
