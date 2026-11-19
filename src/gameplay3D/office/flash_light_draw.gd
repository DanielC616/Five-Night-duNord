class_name FlashlightPowerDraw
extends PowerDraw

@export var flashlight: FlashLight

func _ready() -> void:
	flashlight.turned_on.connect(set_active.bind(true))
	flashlight.turned_off.connect(set_active.bind(false))
	_sync_with_flashlight.call_deferred()

func _sync_with_flashlight():
	set_active(flashlight.is_on)
