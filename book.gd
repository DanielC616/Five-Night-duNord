extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	while true:
		$AnimatedSprite2D.frame = 0
		await get_tree().create_timer(5.0, false).timeout
		$AnimatedSprite2D.play("Book")
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
