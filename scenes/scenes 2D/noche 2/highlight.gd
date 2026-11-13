extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$RightRect.visible = false
	$LeftRect.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("LeftRhythmInput"):
		$LeftRect.visible = true
		$LeftTimer.start()

	if Input.is_action_just_pressed("RightRhythmInput"):
		$RightRect.visible = true
		$RightTimer.start()
		

func _on_right_timer_timeout() -> void:
	$RightRect.visible = false


func _on_left_timer_timeout() -> void:
	$LeftRect.visible = false
