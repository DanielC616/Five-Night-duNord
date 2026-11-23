extends Node

@export var interval: float = 10.0
@export_range(0.0, 1.0) var chance: float = 0.25

var _last: Node = null

@onready var timer: Timer = Timer.new()

func _ready() -> void:
	timer.wait_time = interval
	timer.one_shot = false
	timer.timeout.connect(_on_tick)
	add_child(timer)
	timer.start()

func _on_tick() -> void:
	if randf() >= chance:
		return
	
	var sounds := get_children().filter(func(c): return c is AudioStreamPlayer or c is AudioStreamPlayer3D)
	if sounds.is_empty():
		return
	
	var pick = sounds.pick_random()
	# avoid playing the same sound twice in a row (if there's a choice)
	if pick == _last and sounds.size() > 1:
		pick = sounds.filter(func(c): return c != _last).pick_random()
	_last = pick
	pick.play()
