extends Node3D

@export var sensitivity:float = 0.2
@export var stick_sensitivity := 150.0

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

func _process(delta: float) -> void:
	var look := Input.get_vector("look_left", "look_right", "look_up", "look_down")
	if look != Vector2.ZERO:
		get_parent().rotate_y(deg_to_rad(-look.x * stick_sensitivity * delta))
		rotate_x(deg_to_rad(-look.y * stick_sensitivity * delta))
		rotation.x = clamp(rotation.x, deg_to_rad(-90), deg_to_rad(90))
