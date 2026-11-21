@abstract class_name RouteWalker
#its named routewalker because its a simple animatronic that will follow a route
#and get blocked by doors, like bonnie and chica from fnaf 1
extends Animatronic

const DOORS:Array[CameraID.Id] = [CameraID.Id.LEFT_DOOR,CameraID.Id.RIGHT_DOOR]

@export var retreat_location: CameraID.Id

@export var office:OfficeManager
@export var monitor:MonitorController
@export var grace_timer:Timer
@export var kill_timer:Timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	monitor.closed.connect(_on_monitor_closed)
	entered_office.connect(_on_entered_office)
	grace_timer.timeout.connect(_on_grace_timeout)
	kill_timer.timeout.connect(_on_kill_timeout)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
	
	
func _on_opportunity() -> void:
	if is_in_office():
		return
	
	
	if can_try_attack():
		attempt_attack()
		return
	
	var new_location = _pick_next()
	
	_move_to(new_location)

func can_try_attack() -> bool:
	var can_try:bool = false
	if location in DOORS:
		can_try = true
	return can_try
	


func attempt_attack() -> void:
	if not can_try_attack():
		return
	#if the attack is blocked
	if office._is_closed(location):
		_move_to(retreat_location)
	else: enter_office()

func _on_grace_timeout() -> void:
	if is_in_office():
		attack()


func _on_kill_timeout() -> void:
	if is_in_office():
		attack()


func _on_monitor_closed() -> void:
	if is_in_office():
		grace_timer.stop()
		attack()
		
func _on_entered_office(_who:Animatronic) -> void:
	kill_timer.start()
	if monitor.is_open:
		grace_timer.start()
	print(_who.name + "has entered the office")

func attack() -> void:
	grace_timer.stop()
	kill_timer.stop()
	super()

@abstract func _pick_next() ->CameraID.Id
