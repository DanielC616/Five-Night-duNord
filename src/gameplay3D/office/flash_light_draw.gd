class_name FlashlightPowerDraw
extends PowerDraw

@export var flashlight: FlashLight

func _ready() -> void:
	flashlight.turned_on.connect(set_active.bind(true))
	flashlight.turned_off.connect(set_active.bind(false))
