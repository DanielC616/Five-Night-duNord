extends CharacterBody2D
@export var speed: int = 400
@export var bullet_scene: PackedScene
var last_direction := Vector2.RIGHT

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("Left", "Right", "Up", "Down")
	if direction != Vector2.ZERO:
		last_direction = direction
	velocity = direction * speed 
	move_and_slide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Shoot"):
		shoot()

func shoot() -> void:
	var bullet := bullet_scene.instantiate()
	bullet.direction = last_direction.normalized()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
