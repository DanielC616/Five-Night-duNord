extends Node3D

@onready var player: AudioStreamPlayer3D = $AudioStreamPlayer3D

func _ready() -> void:
	var path := NightConfig.get_phone_call(PlayerData.level)
	if path == "":
		return
	
	player.stream = load(path)
	player.play()

func interact():
	player.stop()
