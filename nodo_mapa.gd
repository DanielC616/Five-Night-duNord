class_name NodoMapaCircular
var last:NodoMapa

func _init(nodes:Array[NodoMapa]) -> void:
	last = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func isEmpty() -> bool:
	return last == null
