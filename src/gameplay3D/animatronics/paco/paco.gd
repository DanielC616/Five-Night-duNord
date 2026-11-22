class_name Paco
extends Animatronic

@export var phases_before_attack: int = 3
@export var spots: Array[CameraID.Id]
@export var kill_timer: Timer
@export var flashlight: FlashLight
@export var light_zone: Area3D
@export var camera_flash: CameraFlash

var phases := PhaseList.new()
var attacking := false

func _ready() -> void:
	super()
	for i in range(phases_before_attack + 1):   # phase 0 (resting) up to the final phase
		phases.append(i)
	
	kill_timer.timeout.connect(_jumpscare)
	flashlight.beam_hit.connect(_on_beam_hit)
	camera_flash.flashed.connect(_on_flashed)

func _on_opportunity() -> void:
	if attacking:
		return
	
	# Still has phases left: advance one step
	if phases.advance():
		_on_phase_changed(phases.current.phase)
		return
	
	# Out of phases: attack
	if spots.is_empty():
		return
	attacking = true
	_move_to(spots.pick_random())
	kill_timer.start()

func _on_phase_changed(phase: int) -> void:
	pass  # cue for the player: sound, static glitch, etc.

func _on_flashed(camera: CameraID.Id) -> void:
	if attacking and location == camera:
		_repel()

func _on_beam_hit(collider: Object) -> void:
	if location == CameraID.Id.WINDOW and collider == light_zone:
		if flashlight and flashlight._in_burst:
			_repel()

func _repel() -> void:
	kill_timer.stop()
	attacking = false
	phases.reset()
	_move_to(start_location)
