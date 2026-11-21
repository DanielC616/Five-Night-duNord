extends Node2D

@export var note_scene: PackedScene
@export_file("txt") var beatmap_path: String

const TRAVEL_TIME := 3.0
const START_DELAY := 6.0
const LANES := [754.5, 950.0]

var notes := []
var next := 0
var clock := 0.0
var playing := false

func start() -> void:
	notes.clear()
	next = 0
	clock = -(TRAVEL_TIME + START_DELAY)
	for line in FileAccess.get_file_as_string(beatmap_path).split("\n"):
		var temp := line.strip_edges()
		if temp.is_empty() or temp.begins_with("#"):
			continue
		var lineArray := temp.split(",")
		if lineArray.size() >= 2:
			notes.append([lineArray[0].to_float(), lineArray[1].to_int()])
	playing = true

func _process(delta: float) -> void:
	if not playing:
		return

	var before := clock
	clock += delta
	if before < 0.0 and clock >= 0.0:
		$"../Music".play()

	while next < notes.size() and notes[next][0] - TRAVEL_TIME <= clock:
		var note = note_scene.instantiate()
		add_child(note)
		note.Setup(LANES[notes[next][1]])
		next += 1
