extends Node2D
@export var fall_speed: float = 310
var init_y_pos: float = -360

func _init() -> void:
	set_process(false)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position  += Vector2(0, fall_speed) * delta
	
	if(global_position.y > 569.5 and not $Timer.is_stopped()):
		print($Timer.wait_time - $Timer.time_left)
		$Timer.stop()
	pass
	
func Setup(target_x: float):
	global_position = Vector2(target_x, init_y_pos)
	if(target_x == 754.5):
		$FallingNoteSprite.texture = load("res://scenes/scenes 2D/noche 2/assets/Sprites/RedBook.png")
	else:
		$FallingNoteSprite.texture = load("res://scenes/scenes 2D/noche 2/assets/Sprites/BlueBook.png")
	set_process(true)


func _on_destroy_timer_timeout() -> void:
	queue_free()
