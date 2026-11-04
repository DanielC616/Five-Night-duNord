extends CharacterBody2D

@export var speed := 300.0
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var control_sign := 1.0
var speed_multiplier := 1.0

func _ready() -> void:
	add_to_group("player")
	
func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("Left", "Right", "Up", "Down") * control_sign
	velocity = direction * speed * speed_multiplier 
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
		
func apply_debuff(sign_value: float, multiplier: float) -> void:
	control_sign = sign_value
	speed_multiplier = multiplier

func clear_debuff() -> void:
	control_sign = 1.0
	speed_multiplier = 1.0
