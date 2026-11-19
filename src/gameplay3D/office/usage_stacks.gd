extends Label



func _on_power_system_usage_changed(stacks: int) -> void:
	text = str(stacks)
