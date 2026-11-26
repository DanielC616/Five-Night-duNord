extends ProgressBar

@export var max_stacks: int = 5


func _ready() -> void:
	min_value = 1
	max_value = max_stacks
	step = 1
	show_percentage = false   # hides the "60%" text
	value = 0


func _on_power_system_usage_changed(stacks: int) -> void:
	value = stacks
	var fill := get_theme_stylebox("fill") as StyleBoxFlat
	fill.bg_color = Color.GREEN.lerp(Color.RED, float(stacks) / max_stacks)
