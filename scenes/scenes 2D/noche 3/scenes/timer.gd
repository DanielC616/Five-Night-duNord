extends Label

@onready var timer = $Timer

func _ready() -> void:
	timer.start()

func _process(_delta: float) -> void:
	text = "%02d" % int(timer.time_left)
