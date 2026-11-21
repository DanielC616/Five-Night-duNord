class_name FlashCooldownManager
extends Node

signal cooldown_started(duration: float)
signal cooldown_finished

@export var cooldown_time: float = 3.5

var is_on_cooldown: bool = false
var time_left: float = 0.0

func _enter_tree() -> void:
	add_to_group("flash_cooldown")

func can_flash() -> bool:
	return not is_on_cooldown

func trigger_cooldown() -> void:
	if is_on_cooldown:
		return
	is_on_cooldown = true
	time_left = cooldown_time
	cooldown_started.emit(cooldown_time)

func _process(delta: float) -> void:
	if not is_on_cooldown:
		return
	
	time_left = maxf(0.0, time_left - delta)
	if time_left <= 0.0:
		is_on_cooldown = false
		cooldown_finished.emit()

func get_progress() -> float:
	if not is_on_cooldown:
		return 1.0
	return 1.0 - (time_left / cooldown_time)
