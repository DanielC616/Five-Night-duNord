class_name EmergencyLight
extends SpotLight3D
@export var blackout_system: BlackoutSystem
func _ready() -> void:
	# Keep the emergency light off while power is running
	visible = false
	
	if blackout_system:
		blackout_system.blackout_started.connect(turn_on_emergency)
	


func turn_on_emergency() -> void:
	visible = true
	
	var tween = create_tween().set_loops()
	tween.tween_property(self, "light_energy", 2.0, 1.2)
	tween.tween_property(self, "light_energy", 0.8, 1.2)
