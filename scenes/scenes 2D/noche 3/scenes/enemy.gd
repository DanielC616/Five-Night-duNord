extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var tween := create_tween().set_loops()
	tween.tween_property($AnimatedSprite2D, "scale", Vector2(0.9,0.9), 0.8)
	tween.tween_property($AnimatedSprite2D, "scale", Vector2(1,1), 0.8)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
