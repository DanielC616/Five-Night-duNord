class_name ControlDebuff
extends Node

signal debuff_named(effect_name: String)
signal debuff_started(control_sign: float, speed_multiplier: float)
signal debuff_ended

@export var rest_time := 5.0     
@export var duration := 10.0     
@export var slow_factor := 0.4   

func start() -> void:
	while true:
		await get_tree().create_timer(rest_time, false).timeout
		if randi() % 2 == 0:
			debuff_named.emit("Controles invertidos")
			debuff_started.emit(-1.0, 1.0)      #Invertir controles  
		else:
			debuff_named.emit("Lentitud")
			debuff_started.emit(1.0, slow_factor)  #Volverte Lento
		await get_tree().create_timer(duration, false).timeout
		debuff_ended.emit()
