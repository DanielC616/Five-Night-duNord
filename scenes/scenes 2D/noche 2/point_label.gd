extends Label

const POINTS := {
	"Perfect": 500,   
	"Good": 250,       
	"OK": 100,        
	"Miss": -200,
	"No Hit": -200
}

var total: int = 0


func _ready() -> void:
	text = "Puntos: 0"

func show_rating(rating: String) -> void:
	total += POINTS.get(rating, 0)
	text = "Puntos: %d" % total
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
