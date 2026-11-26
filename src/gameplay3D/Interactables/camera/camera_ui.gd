class_name CameraUI
extends Control
signal camera_selected(id: CameraID.Id)
@export var monitor: MonitorController
@export var camera_flash: CameraFlash
@onready var flash_button: Button = $FlashButton
@onready var flash_rect: ColorRect = $ColorRect
func _ready() -> void:
	hide()
	
	# Prevent the ColorRect from blocking mouse clicks on buttons, and start hidden
	if flash_rect:
		flash_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
		flash_rect.modulate.a = 0.0
	
	monitor.opened.connect(show)
	monitor.closing.connect(hide)
	monitor.closed.connect(hide)
	
	for button: CameraButton in find_children("*", "CameraButton"):
		button.camera_selected.connect(camera_selected.emit)
	
	# Hook up the Flash button and the flash animation
	if flash_button and camera_flash:
		flash_button.pressed.connect(camera_flash.trigger)
	
	if camera_flash and flash_rect:
		camera_flash.flashed.connect(_on_camera_flashed)
func _on_camera_flashed(_camera_id: CameraID.Id) -> void:
	# Sudden white camera burst that quickly fades out
	flash_rect.modulate.a = 0.85
	var tween := create_tween()
	tween.tween_property(flash_rect, "modulate:a", 0.0, 0.25)
