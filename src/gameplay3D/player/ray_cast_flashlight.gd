class_name FlashlightRaycast
extends RayCast3D
@export var flashlight: FlashLight
@export var stinger_audio: AudioStreamPlayer
func _ready() -> void:
	set_physics_process(false) # Start sleeping
	
	# en caso no asignado
	if not flashlight and get_parent() is FlashLight:
		flashlight = get_parent()
	
	#synchronize with the flashlight on
	if flashlight:
		flashlight.turned_on.connect(_on_flashlight_on)
		flashlight.turned_off.connect(_on_flashlight_off)
		
		flashlight.shine_started.connect(_on_flashlight_on)
		flashlight.shine_stopped.connect(_on_flashlight_off)


func _on_flashlight_on() -> void:
	set_physics_process(true)


func _on_flashlight_off() -> void:
	set_physics_process(false)


func _physics_process(_delta: float) -> void:
	if not is_colliding():
		return
	
	var collider := get_collider()
	if flashlight:
		flashlight.beam_hit.emit(collider)
	
	if collider is StingerZone:
		# solo hace trigger si se puede
		if collider.try_trigger_stinger():
			if stinger_audio:
				stinger_audio.play()
