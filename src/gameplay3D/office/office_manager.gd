class_name OfficeManager
extends Node

@export var doors:Array[Door]




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.
	
# this one is to check doors, if not implemented yet, I'll rework doors
# to also have an associated CameraID.Id
func _is_closed(location:CameraID.Id) -> bool:
	for door in doors:
		if door.location == location:
			if door.is_open:
				return false
	return true
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
