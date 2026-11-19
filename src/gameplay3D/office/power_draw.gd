@abstract class_name PowerDraw extends Node

@export var power: PowerSystem
@export var stacks:int = 1

var _active := false

func set_active(val: bool) -> void:
	if val == _active:
		return
	_active = val
	power.change_usage(stacks if val else -stacks)
	print("power draw is working")
