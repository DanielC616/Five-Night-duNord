extends CharacterBody2D
var direction: Vector2 = Vector2(1,1)
@export var speed := 300.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	add_to_group("player")
	
func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("Left", "Right", "Up", "Down")
	velocity = Input.get_vector("Left", "Right", "Up", "Down") * speed
	update_animation(direction)
	move_and_slide()
	
func update_animation(direction: Vector2) -> void:
	if direction == Vector2.ZERO:
		sprite.stop()
		sprite.frame = 0
		return

	if direction.x != 0:
		sprite.flip_h = direction.x > 0
		sprite.play("left")
	else:
		sprite.play("back" if direction.y < 0 else "front")
