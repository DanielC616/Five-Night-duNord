class_name StaticOverlay
extends AnimatedSprite2D

@export var switcher: CameraSwitcher
@export var resting_alpha := 0.15

var _current: CameraID.Id = CameraID.Id.CAM_01
var _tween: Tween

func _ready() -> void:
	modulate.a = resting_alpha
	if switcher:
		switcher.camera_changed.connect(_on_camera_changed)
	_connect_animatronics.call_deferred()

func _connect_animatronics() -> void:
	for a: Animatronic in get_tree().get_nodes_in_group("animatronics"):
		if not a.moved.is_connected(_on_animatronic_moved):
			a.moved.connect(_on_animatronic_moved)

func _on_camera_changed(id: CameraID.Id) -> void:
	_current = id
	_flash(1.0, 0.6)

func _on_animatronic_moved(from: CameraID.Id, to: CameraID.Id) -> void:
	# only causes glitch on cameras 
	if _current == from or _current == to:
		_flash(1.0, 1.0)

func _flash(alpha: float, duration: float) -> void:
	if _tween:
		_tween.kill()   # stops flashes clashing with each other
	modulate.a = alpha
	_tween = create_tween()
	_tween.tween_property(self, "modulate:a", resting_alpha, duration)
