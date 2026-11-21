class_name Paco
extends Animatronic

@export var spots: Array[CameraID.Id]   # The attack spots (e.g. CAM_2A, CAM_3A, WINDOW)
@export var kill_timer: Timer
@export var flashlight: FlashLight
@export var light_zone: Area3D
@export var camera_flash: CameraFlash

func _ready() -> void:
	super() # Uses start_location exported in Animatronic
	
	kill_timer.timeout.connect(_jumpscare)
	flashlight.beam_hit.connect(_on_beam_hit)
	camera_flash.flashed.connect(_on_flashed)

func _on_opportunity() -> void:
	# Only start stalking if currently resting at the start location
	if location != start_location:
		return
	if spots.is_empty():
		return
	
	_move_to(spots.pick_random())
	kill_timer.start()

func _on_flashed(camera: CameraID.Id) -> void:
	if location == camera:
		_repel()

func _on_beam_hit(collider: Object) -> void:
	if location == CameraID.Id.WINDOW and collider == light_zone:
		# Only repel if the player actually triggered the sudden flash
		if flashlight and flashlight._in_burst:
			_repel()

func _repel() -> void:
	kill_timer.stop()
	_move_to(start_location) # Retreat back to start camera
