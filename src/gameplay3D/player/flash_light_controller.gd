class_name FlashLight
extends Node3D

@onready var flash_light: SpotLight3D = $FlashLight
@onready var flash_light_clicked_on: AudioStreamPlayer = $FlashLightClickedOn
@onready var flash_light_clicked_off: AudioStreamPlayer = $FlashLightClickedOff
@export var event_bus:Node
var _is_on:bool

var is_on:bool:
	get:
		return _is_on
	set(value):
		if _is_on != value:
			_is_on = value
			_sync_with_bus()

func _ready() -> void:
	is_on = false
	$FlashLight.visible = false


func toggle_flashlight() -> void:
	is_on = !is_on
	if is_on:
		#flashlight turning on
		$FlashLight.visible = true
		flash_light_clicked_on.play()
	else:
		#flashlight turning off
		$FlashLight.visible = false
		flash_light_clicked_off.play()

	
		
func _sync_with_bus() -> void:
	if event_bus:
		event_bus.is_flashlight_on = _is_on
		print("yay, worked")
