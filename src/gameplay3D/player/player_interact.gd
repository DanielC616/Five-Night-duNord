extends RayCast3D


func _physics_process(_delta: float) -> void:
	force_raycast_update()
	if is_colliding():
		var hit = get_collider()
		if hit is InteractableObjectComponent:
			if hit.has_method("interact"):
				if Input.is_action_just_pressed("Interact"):
					hit.interact()
