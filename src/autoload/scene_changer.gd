extends CanvasLayer
@onready var color_rect: ColorRect = $ColorRect

func _ready() -> void:
	# Ensure the overlay starts completely transparent
	color_rect.modulate.a = 0.0

func change_scene(target_path: String, duration: float = 0.5) -> void:
	# blockea el mouse durante la transicion
	color_rect.mouse_filter = Control.MOUSE_FILTER_STOP
	
	# hace un efecto fade out
	var tween_out = create_tween()
	tween_out.tween_property(color_rect, "modulate:a", 1.0, duration)
	await tween_out.finished
	
	# switches the scene
	get_tree().change_scene_to_file(target_path)
	
	# fade in
	var tween_in = create_tween()
	tween_in.tween_property(color_rect, "modulate:a", 0.0, duration)
	await tween_in.finished
	
	# re establece el mouse
	color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
