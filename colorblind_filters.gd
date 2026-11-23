extends CanvasLayer



func _ready() -> void:
	$"."/ColorRect.material.set_shader_parameter("mode", 3)
