extends Node

var level:int = 1
#progress level es el maximo nivel alcanzado, entonces cargar un nivel diferente no lo avanza
var progress_level:int = 1
var beat_minigame_bool:Array[bool] = [false,false,false,false,false,]

var beat_game:bool = false
var beat6:bool = false
var beat7:bool = false

func _ready() -> void:
	load_save()

func save() -> void:
	var save_file = FileAccess.open("user://lino.json", FileAccess.WRITE)
	save_file.store_line(JSON.stringify({
		"level": PlayerData.progress_level,
		"beat_game": PlayerData.beat_game,
		"beat6": PlayerData.beat6,
		"beat7": PlayerData.beat7,
	}))

func load_save() -> void:
	if not FileAccess.file_exists("user://lino.json"):
		return
	
	var save_file = FileAccess.open("user://lino.json", FileAccess.READ)
	while save_file.get_position() < save_file.get_length():
		var json_string = save_file.get_line()
		var json = JSON.new()
		var parse_result = json.parse(json_string)
		if not parse_result == OK:
			print("JSON Parse Error: ", json.get_error_message(), " in ", json_string, " at line ", json.get_error_line())
			continue
		progress_level = min(5, int(json.data["level"]))
		beat_game = bool(json.data["beat_game"])
		beat6 = bool(json.data["beat6"])
		beat7 = bool(json.data["beat7"])

func complete_night() -> void:
	match level:
		5: beat_game = true
		6: beat6 = true
		7: beat7 = true
	
	# Only move the progress marker if this was the newest night
	if level == progress_level and progress_level < 5:
		progress_level += 1
	
	save()
