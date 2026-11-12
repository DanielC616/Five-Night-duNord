extends Label


const COLORS := {
	"Perfect": Color(1.0, 0.85, 0.2),   
	"Good": Color(0.4, 1.0, 0.4),       
	"OK": Color(0.8, 0.8, 0.8),        
	"Miss": Color(1.0, 0.0, 0.0, 1.0)
}


func _ready() -> void:
	$".".visible = false

func show_rating(rating: String) -> void:
	$".".text = rating
	$".".modulate = COLORS.get(rating, Color.WHITE)
	$".".visible = true
	$"../Timer".start()

func _on_timer_timeout() -> void:
	$".".visible = false 
