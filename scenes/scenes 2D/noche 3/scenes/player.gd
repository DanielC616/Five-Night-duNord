extends CharacterBody2D
@export var speed: int = 400
@export var bullet_scene: PackedScene
var last_direction := Vector2.RIGHT

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("Base")
	
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("Left", "Right", "Up", "Down")
	if direction != Vector2.ZERO:
		last_direction = direction
	velocity = direction * speed 
	move_and_slide()
	if direction.x != 0:
		$AnimatedSprite2D.flip_h = direction.x > 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Shoot"):
		$AnimatedSprite2D.play("Angry")
		shoot()
		await get_tree().create_timer(0.5, false).timeout
		$AnimatedSprite2D.play("Base")
	
		
func shoot() -> void:
	var bullet := bullet_scene.instantiate()
	bullet.direction = last_direction.normalized()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
