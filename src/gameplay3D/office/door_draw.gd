class_name DoorPowerDraw extends PowerDraw

@export var door: Door

func _ready() -> void:
	door.open.connect(set_active.bind(true))
	door.closed.connect(set_active.bind(false))
