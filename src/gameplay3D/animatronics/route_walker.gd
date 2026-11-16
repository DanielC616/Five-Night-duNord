@abstract class_name RouteWalker
#its named routewalker because its a simple animatronic that will follow a route
#and get blocked by doors, like bonnie and chica from fnaf 1
extends Animatronic

const DOORS:Array[CameraID.Id] = [CameraID.Id.LEFT_DOOR,CameraID.Id.RIGHT_DOOR]

@export var retreat_location: CameraID.Id

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
	
func _on_opportunity() -> void:
	var new_location = pick_next()
	
	if can_try_attack():
		pass
	
	
	_move_to(new_location)
	pass

# I realized to actually implement an animatronic, even a basic one, I still need
# an office_manager, so development of this is likely to be in a few parts

func can_try_attack() -> bool:
	var can_try:bool = false
	if location in DOORS:
		can_try = true
	return can_try
	


func attempt_attack() -> void:
	if not can_try_attack():
		return
	#this is the part where I need office manager, so its paused
	attack()


@abstract func pick_next() ->CameraID.Id
