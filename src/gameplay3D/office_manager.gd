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
var usage:int
var _out_of_energy:bool = false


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
	
func _count_stacks() -> int:
	var stacks:int = 0
	for door in doors:
		if not door.is_open:
			stacks +=1
	if monitor.is_open:
		stacks +=1
	if flashlight.is_on:
		stacks +=1
	return stacks

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if _out_of_energy:
		return
	var stacks:int = _count_stacks()
	if stacks != usage:
		usage = stacks
		usage_changed.emit(usage)
	#in case of "why delta": its because _process runs every frame, so *delta
	# effectively makes it drain per second
	power = maxf(0.0,power-(base_drain + usage * drain_per_stack) * delta)
	var percentage = _calculate_power_percentage(power)
	power_changed.emit(percentage)
	if power <= 0.0:
		_blackout()

func _calculate_power_percentage(val_power:float) -> int:
	return roundi(val_power/initial_power)


func _blackout():
	_out_of_energy = true
	usage = 0
	usage_changed.emit(usage)
	for door in doors:
		door.lock_open()
	flashlight.disable()
	power_out.emit()
