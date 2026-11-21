class_name FlashCooldownBar
extends ProgressBar

@export var cooldown_manager: FlashCooldownManager

func _ready() -> void:
	min_value = 0.0
	max_value = 1.0
	value = 1.0
	show_percentage = false
	
	if not cooldown_manager:
		var managers = get_tree().get_nodes_in_group("flash_cooldown")
		if not managers.is_empty():
			cooldown_manager = managers[0]

func _process(_delta: float) -> void:
	if cooldown_manager:
		value = cooldown_manager.get_progress()
