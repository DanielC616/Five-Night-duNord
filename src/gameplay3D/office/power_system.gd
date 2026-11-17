class_name PowerSystem
extends Node

signal power_changed (percent:int)
signal usage_changed(stacks:int)

@export var base_drain:float = 0.1
@export var drain_per_stack:float = 0.1

var initial_power:float = 100
var power:float
var usage:int

func change_usage(stacks: int) -> void:
	usage = maxi(0, usage + stacks)
	usage_changed.emit(usage)
	#print for debug
	#little comment, it worked (only monitor for now)
	print("power usage has been changed")
	


func _ready() -> void:
	power = initial_power


func _process(delta: float) -> void:
	
	power = maxf(0.0,power-(base_drain + usage * drain_per_stack) * delta)
	var percentage = roundi(power)
	power_changed.emit(percentage)
	#print(power)
	print (percentage)
	

func _calculate_power_percentage(val_power:float) -> int:
	return roundi(val_power/initial_power)*100
