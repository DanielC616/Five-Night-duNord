class_name FlashLight
extends Node3D

signal turned_on
signal turned_off

@onready var flash_light: SpotLight3D = $FlashLight
@onready var flash_light_clicked_on: AudioStreamPlayer = $FlashLightClickedOn
@onready var flash_light_clicked_off: AudioStreamPlayer = $FlashLightClickedOff
@export var office:OfficeManager

var _is_on:bool = false
var _disabled:bool = false

var is_on:bool:
	get:
		return _is_on
	set(value):
		if _is_on != value:
			_is_on = value
			

func _ready() -> void:
	is_on = false
	$FlashLight.visible = false


func toggle_flashlight() -> void:
	if _disabled:
		return
	
	is_on = !is_on
	if is_on:
		#flashlight turning on
		$FlashLight.visible = true
		flash_light_clicked_on.play()
		turned_on.emit()
	else:
		#flashlight turning off
		$FlashLight.visible = false
		flash_light_clicked_off.play()
		turned_off.emit()

	
		

func disable():
	if is_on:
		toggle_flashlight()
	_disabled = true

func enable():
	_disabled = false
