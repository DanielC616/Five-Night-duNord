class_name PowerSystem
extends Node

signal power_changed (percent:int)
signal usage_changed(stacks:int)
signal power_out

@export var base_drain:float = 0.1
@export var drain_per_stack:float = 0.1

var initial_power:float = 100
var power:float
var usage:int
const passive_drain:int = 1
var passive_drain_time:float = 6.0
var is_depleted:bool
var _last_percent:int = -1

@onready var passive_power_drain: Timer = $PassivePowerDrain


func change_usage(stacks: int) -> void:
	usage = maxi(0, usage + stacks)
	usage_changed.emit(usage)
	#print for debug
	#little comment, it worked (only monitor for now)
	print("power usage has been changed")
	print(usage)


func _ready() -> void:
	
	passive_drain_time = NightConfig.get_passive_drain_time(PlayerData.level)
	
	power = initial_power
	passive_power_drain.wait_time = passive_drain_time
	passive_power_drain.start()
	


func _process(delta: float) -> void:
	
	if is_depleted:
		return
	
	power = maxf(0.0,power-(base_drain + usage * drain_per_stack) * delta)
	var percentage = _calculate_power_percentage(power)
	_emit_power_state()
	print(power)

	

func _calculate_power_percentage(val_power:float) -> int:
	return roundi((val_power/initial_power)*100)


func _on_passive_power_drain_timeout() -> void:
	_drain(passive_drain)
	pass # Replace with function body.

func _drain(amount: float) -> void:
	if is_depleted:
		return
	power = maxf(0.0, power - amount)
	_emit_power_state()      

func _emit_power_state() -> void:
	var percent := _calculate_power_percentage(power)
	if percent != _last_percent:
		_last_percent = percent
		power_changed.emit(percent)
	
	if power <= 0.0 and not is_depleted:
		is_depleted = true
		passive_power_drain.stop()
		power_out.emit()      
