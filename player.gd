extends Node2D
var direction = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$CRBOT.rotation += 0.001 * direction
	if($CRBOT.rotation <= -0.1):
		direction = 1
	elif($CRBOT.rotation >= 0.1):
		direction = -1
	pass
