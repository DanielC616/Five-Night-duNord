class_name BlackoutSystem
extends Node

signal blackout_started

@export var power_system: PowerSystem
@export var area_light: Node3D
@export var office_manager: OfficeManager
@export var monitor: MonitorController
@export var flashlight: FlashLight
@export var blackout_animatronic: Animatronic
@export var background_sound:AudioStreamPlayer

func _ready() -> void:
	# Connect to power_out signal from PowerSystem
	if power_system:
		power_system.power_out.connect(_on_power_out)
	elif get_parent() is PowerSystem:
		power_system = get_parent()
		power_system.power_out.connect(_on_power_out)

func _on_power_out() -> void:
	trigger_blackout()

func trigger_blackout() -> void:
	blackout_started.emit()
	
	# 1. Turn off the office light
	if area_light:
		area_light.visible = false
	
	# 2. Disable the monitor and flashlight
	if monitor:
		monitor.disable()
	if flashlight:
		flashlight.disable()
	
	# 3. Open and lock all office doors
	if office_manager:
		for door in office_manager.doors:
			if door:
				door.lock_open()
	
	# 4. Turn off all animatronics except the blackout animatronic
	for animatronic: Animatronic in get_tree().get_nodes_in_group("animatronics"):
		if animatronic != blackout_animatronic:
			animatronic.set_disabled(true)
		else:
			animatronic.set_disabled(false)
			if animatronic.has_method("start_blackout"):
				animatronic.start_blackout()
	
	if background_sound:
		background_sound.stop()
	
