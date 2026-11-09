extends Sprite2D
@export var fall_speed: float = 2.5
var init_y_pos: float = -360

func _init() -> void:
	set_process(false)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position  += Vector2(0, fall_speed)
	
	if(global_position.y > 569.5 and not $Timer.is_stopped()):
		print($Timer.wait_time - $Timer.time_left)
		$Timer.stop()
	pass
	
func Setup(target_x: float):
	global_position = Vector2(target_x, init_y_pos)
	set_process(true)


func _on_destroy_timer_timeout() -> void:
	queue_free()
