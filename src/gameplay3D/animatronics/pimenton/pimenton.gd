class_name Pimenton
extends Animatronic

const ROUTES: Dictionary = {
	CameraID.Id.CAM_01: [CameraID.Id.CAM_2A],
	CameraID.Id.CAM_2A: [CameraID.Id.CAM_3A],
	CameraID.Id.CAM_3A: [CameraID.Id.CAM_4A],
	CameraID.Id.CAM_4A: [CameraID.Id.WINDOW],
	CameraID.Id.WINDOW:  [CameraID.Id.LEFT_DOOR],
	CameraID.Id.CAM_11: [CameraID.Id.CAM_2A],
}

const ATTACK_POINTS: Array[CameraID.Id] = [
	CameraID.Id.LEFT_DOOR,
	CameraID.Id.RIGHT_DOOR,
]

@export var retreat_location: CameraID.Id = CameraID.Id.CAM_01
@export var kill_timer: Timer
@export var dice_ui: DiceRollUI

func _ready() -> void:
	super()
	kill_timer.timeout.connect(_jumpscare)
	if dice_ui:
		dice_ui.roll_completed.connect(_on_roll_completed)

func _on_opportunity() -> void:
	# Already at an attack point
	if location in ATTACK_POINTS:
		return

	if not ROUTES.has(location):
		return

	var options: Array = ROUTES[location]
	_move_to(options.pick_random())

	# Just arrived at an attack point: start the dice encounter
	if location in ATTACK_POINTS:
		kill_timer.start()
		if dice_ui:
			dice_ui.show_prompt()

func _unhandled_input(event: InputEvent) -> void:
	if location in ATTACK_POINTS and event.is_action_pressed("RollDice"):
		if dice_ui:
			kill_timer.paused = true   # freeze the timer during the animation, before this it led to it killing me anyway
			dice_ui.roll()
func _on_roll_completed(success: bool) -> void:
	kill_timer.paused = false          # resumes the countdown
	if success and location in ATTACK_POINTS:
		_repel()
	# If failed, timer resumes from where it paused

func _repel() -> void:
	kill_timer.stop()
	_move_to(retreat_location)
	if dice_ui:
		await get_tree().create_timer(2.0).timeout
		dice_ui.hide()
