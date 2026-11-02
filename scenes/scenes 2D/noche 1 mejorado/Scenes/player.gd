extends CharacterBody2D

@export var speed := 300.0

func _ready() -> void:
	add_to_group("player")
	
func _physics_process(_delta: float) -> void:
	velocity = Input.get_vector("Left", "Right", "Up", "Down") * speed
	move_and_slide()
