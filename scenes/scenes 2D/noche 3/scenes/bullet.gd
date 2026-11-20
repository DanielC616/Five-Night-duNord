class_name Bullet
extends Node2D

@export var speed := 400

var direction := Vector2.RIGHT
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	position +=	direction * speed * delta
	await get_tree().create_timer(3, false).timeout
	queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_area_entered(area: Area2D) -> void:
	var target := area.get_parent()
	if target is Enemy:
		target.hit()
		queue_free()
