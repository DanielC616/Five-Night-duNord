extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if PlayerData.beat_game == true:
		modulate = Color("f2f2f2")
	else:
		modulate = Color("3d3d3d")
