extends CharacterBody2D
@export var speed: int = 400

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.frame = 0
	
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("Left", "Right", "Up", "Down")
	velocity = direction * speed 
	update_animation(direction)
	move_and_slide()

func update_animation(direction: Vector2) -> void:
	if direction == Vector2.ZERO:
		$Sprite2D.stop()
		$Sprite2D.frame = 0
		return

	$Sprite2D.play("Walk")		
