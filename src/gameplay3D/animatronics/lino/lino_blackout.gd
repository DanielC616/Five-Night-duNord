class_name LinoBlackout
extends Animatronic
@export_group("Blackout Sequence")
@export var blackout_location: CameraID.Id = CameraID.Id.LEFT_DOOR
@export var music_player: AudioStreamPlayer3D
@export var eye_light: Node3D #pegar acá las luces del ojo
@export var min_music_time: float = 4.0
@export var max_music_time: float = 12.0
@export var min_dark_time: float = 2.0
@export var max_dark_time: float = 6.0

var _in_blackout: bool = false

func _ready() -> void:
	super()
	# se desabilita hasta el blackout
	set_disabled(true)

func _on_opportunity() -> void:
	pass


func start_blackout() -> void:
	if _in_blackout:
		return
	_in_blackout = true
	set_disabled(false)
	
	# primera parte, la musica
	_move_to(blackout_location)
	if music_player:
		music_player.play()
	if eye_light:
		eye_light.visible = true
	
	# la musica va a durar un tiempo random como freddy
	var music_duration := randf_range(min_music_time, max_music_time)
	await get_tree().create_timer(music_duration).timeout
	
	# parte sin musica antes del jumpscare
	if music_player:
		music_player.stop()
	if eye_light:
		eye_light.visible = false
	
	# un corto tiempo extra para tension
	var dark_duration := randf_range(min_dark_time, max_dark_time)
	await get_tree().create_timer(dark_duration).timeout
	
	# jumpscare
	enter_office()
	attack()
