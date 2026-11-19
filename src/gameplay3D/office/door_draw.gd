class_name DoorPowerDraw extends PowerDraw

@export var door: Door

func _ready() -> void:
	door.open.connect(set_active.bind(false))
	door.closed.connect(set_active.bind(true))
	_sync_with_door.call_deferred()
	
func _sync_with_door():
	set_active(not door.is_open)
