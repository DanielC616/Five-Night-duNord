extends Node2D

@onready var falling_note = preload("res://scenes/scenes 2D/noche 2/scenes/falling_note.tscn")
@onready var key_name: String = ""
var note_position = Vector2(0,0)

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("LeftRhythmInput"):
		note_position.x = 754.5
		CreateFallingNote()
	if Input.is_action_just_pressed("RightRhythmInput"):
		note_position.x = 950
		CreateFallingNote()
		
func CreateFallingNote():
	var note_inst = falling_note.instantiate()
	get_tree().get_root().call_deferred("add_child",note_inst)
	note_inst.Setup(note_position.x)
