extends Node3D

@export var sensitivity:float = 0.2

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	pass

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		#Rotates the player's model
		get_parent().rotate_y(deg_to_rad(-event.relative.x * sensitivity))
		#Rotates the player's head
		rotate_x(deg_to_rad(-event.relative.y * sensitivity))
		#limits player's rotation on x (up and down)
		rotation.x = clamp(rotation.x,deg_to_rad(-90),deg_to_rad(90))
