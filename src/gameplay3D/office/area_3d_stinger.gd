class_name StingerZone
extends Area3D

@export var location: CameraID.Id = CameraID.Id.LEFT_DOOR

var has_stinger_played: bool = false

func _ready() -> void:
	_connect_animatronics.call_deferred()


func _connect_animatronics() -> void:
	for a: Animatronic in get_tree().get_nodes_in_group("animatronics"):
		a.moved.connect(_on_animatronic_moved)
func _on_animatronic_moved(from: CameraID.Id, _to: CameraID.Id) -> void:
	# reseteo de stinger
	if from == location:
		has_stinger_played = false


func try_trigger_stinger() -> bool:
	if has_stinger_played:
		return false
	
	if _has_animatronic():
		has_stinger_played = true
		return true
	
	return false


func _has_animatronic() -> bool:
	for a: Animatronic in get_tree().get_nodes_in_group("animatronics"):
		if a.location == location:
			return true
	return false
