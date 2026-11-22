extends Control

@onready var falling_note = preload("res://scenes/scenes 2D/noche 2/scenes/falling_note.tscn")
@onready var key_name: String = ""
var note_position = Vector2(0,0)


func _ready() -> void:
	$SubViewport/Detector.note_hit.connect($SubViewport/Rating/RatingLabel.show_rating)
	$SubViewport/Detector.note_hit.connect($SubViewport/Points/PointLabel.show_rating)
	$SubViewport/NoteSpawner.start()
	
func _process(delta: float) -> void:
	pass
		
func CreateFallingNote():
	var note_inst = falling_note.instantiate()
	$SubViewport.add_child.call_deferred(note_inst)

	if(randi() % 2 == 0):
		note_position.x = 754.5
		
	else:
		note_position.x = 950
		
	note_inst.Setup(note_position.x)

func _on_random_spawn_timer_timeout():
	$SubViewport/RandomSpawnTimer.wait_time = randf_range(0.4,0.9)
	$SubViewport/RandomSpawnTimer.start()


func _on_music_finished() -> void:
	SceneChanger.change_scene("res://src/levels3D/fnau_3d_level.tscn")
