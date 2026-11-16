class_name OfficeManager
extends Node

signal power_out

#for UI (as of writing this comment not implemented yet
signal power_changed(percent:int)
signal usage_changed(stacks:int)

@export var doors:Array[Door]
@export var monitor:MonitorController
@export var flashlight:FlashLight

@export var base_drain:float = 0.1
@export var drain_per_stack:float = 0.1

#I'm setting up initial power in order to be able to change it in code
# and have a reference of it for a method
var initial_power:float = 100
var power:float


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	power = initial_power
	pass # Replace with function body.
	
# this one is to check doors, if not implemented yet, I'll rework doors
# to also have an associated CameraID.Id
func _is_closed(location:CameraID.Id) -> bool:
	for door in doors:
		if door.location == location:
			if door.is_open:
				return false
	return true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
