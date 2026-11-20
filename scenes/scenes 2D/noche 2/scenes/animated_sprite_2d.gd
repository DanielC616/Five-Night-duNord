extends AnimatedSprite2D

var phone_active := false

func _ready() -> void:
	var i: int = 0
	while true:
		visible = false
		await get_tree().create_timer(15.0, false).timeout
		phone_active = true
		visible = true
		play("Appear")
		await animation_finished
		pause()

func _process(_delta: float) -> void:
	if phone_active and Input.is_action_just_pressed("PhoneDistractor"):
		phone_active = false
		play("Disappear")
		await animation_finished
		visible = false
