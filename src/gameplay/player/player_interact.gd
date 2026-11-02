extends RayCast3D


func _physics_process(delta: float) -> void:
	if is_colliding():
		var hit = get_collider()
		if hit.has_method("interact"):
			if Input.is_action_just_pressed("Interact"):
				hit.interact()
