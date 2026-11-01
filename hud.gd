extends CanvasLayer

func update_score(value: int) -> void:
	$Label.text = "Puntos: %d" % value
