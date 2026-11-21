extends CharacterBody3D

@onready var flash_light_controller: Node3D = %FlashLightController
@export var monitor:MonitorController


const SPEED = 5.0
const JUMP_VELOCITY = 4.5


func _ready() -> void:
	if monitor:
		monitor.opening.connect(_on_monitor_opening)
		monitor.closed.connect(set_active.bind(true))

func _on_monitor_opening() -> void:
	if flash_light_controller and flash_light_controller.has_method("turn_off"):
		flash_light_controller.turn_off()
	set_active(false)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left","move_right","move_forward","move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	

	move_and_slide()

func _input(_event: InputEvent) -> void:
	#if Input.is_action_just_pressed("Jump") and is_on_floor():
	#	velocity.y = JUMP_VELOCITY
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()
	if Input.is_action_just_pressed("FlashLight_Button"):
		flash_light_controller.toggle_flashlight()
	if Input.is_action_pressed("Flashlight_flash"):
		flash_light_controller.shine()
	elif Input.is_action_just_released("Flashlight_flash"):
		flash_light_controller.stop_shine()
			

# el siguiente func es para pausar al jugador
func set_active(active: bool) -> void:
	process_mode = Node.PROCESS_MODE_INHERIT if active else Node.PROCESS_MODE_DISABLED
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if active else Input.MOUSE_MODE_VISIBLE
