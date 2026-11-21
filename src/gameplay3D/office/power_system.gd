class_name PowerSystem
extends Node

signal power_changed (percent:int)
signal usage_changed(stacks:int)

@export var base_drain:float = 0.1
@export var drain_per_stack:float = 0.1

var initial_power:float = 100
var power:float
var usage:int
var passive_drain:int = 0
var passive_drain_time:float = 6.0

@onready var passive_power_drain: Timer = $PassivePowerDrain


func change_usage(stacks: int) -> void:
	usage = maxi(0, usage + stacks)
	usage_changed.emit(usage)
	#print for debug
	#little comment, it worked (only monitor for now)
	print("power usage has been changed")
	print(usage)

func _passive_drain():
	
	pass


func _ready() -> void:
	power = initial_power
	passive_power_drain.wait_time = passive_drain_time
	passive_power_drain.start()
	


func _process(delta: float) -> void:
	
	power = maxf(0.0,power-(base_drain + usage * drain_per_stack) * delta)
	var percentage = _calculate_power_percentage(power)
	power_changed.emit(percentage)
	#print(power)

	

func _calculate_power_percentage(val_power:float) -> int:
	return roundi((val_power/initial_power)*100)


func _on_passive_power_drain_timeout() -> void:
	_drain_passive()
	pass # Replace with function body.

func _drain_passive():
	if power <= 0.0:
		return
	power = maxf(0.0,power-passive_drain)
	power_changed.emit(_calculate_power_percentage(power))
