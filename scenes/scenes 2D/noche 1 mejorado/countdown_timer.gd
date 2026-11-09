extends CanvasLayer

@onready var label = $Label
@onready var timer = $Timer

func _ready():
	timer.start()
	
func time_left():
	var time_left = timer.time_left
	var second = int(time_left)
	return second

func _process(delta: float) -> void:
	label.text = "%02d"%time_left()
