extends Node2D

@onready var falling_note = preload("res://scenes/scenes 2D/noche 2/scenes/falling_note.tscn")
@onready var key_name: String = ""
var note_position = Vector2(0,0)


func _ready() -> void:
	$Detector.note_hit.connect($Rating/RatingLabel.show_rating)
	$Detector.note_hit.connect($Points/PointLabel.show_rating)
	$NoteSpawner.start()
	
func _process(delta: float) -> void:
	pass
		
func CreateFallingNote():
	var note_inst = falling_note.instantiate()
	get_tree().get_root().call_deferred("add_child",note_inst)
	if(randi() % 2 == 0):
		note_position.x = 754.5
		
	else:
		note_position.x = 950
		
	note_inst.Setup(note_position.x)

func _on_random_spawn_timer_timeout():
	$RandomSpawnTimer.wait_time = randf_range(0.4,0.9)
	$RandomSpawnTimer.start()
