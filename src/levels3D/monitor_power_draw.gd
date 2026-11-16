class_name MonitorPowerDraw extends PowerDraw

@export var monitor: MonitorController

func _ready() -> void:
	monitor.opened.connect(set_active.bind(true))
	monitor.closing.connect(set_active.bind(false))
