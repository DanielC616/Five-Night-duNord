class_name Lino
extends Animatronic

enum Mode { PIZZA, HOTDOG, STALKER, DRAGON }

signal mode_changed(new_mode: Mode)


@onready var stinger_player: AudioStreamPlayer = $AudioStreamPlayer

@export var stingers: Dictionary[Lino.Mode, AudioStream]


@export_group("Shared")
@export var mode_start_locations: Dictionary[Mode, CameraID.Id]


# -----Rutas------

const DOORS: Array[CameraID.Id] = [CameraID.Id.LEFT_DOOR, CameraID.Id.RIGHT_DOOR]

# Pizza a la izquierda (se llamará bonnie para recordarme)
const BONNIE_ROUTES := {
	CameraID.Id.CAM_01: [CameraID.Id.CAM_2A],
	CameraID.Id.CAM_2A: [CameraID.Id.CAM_3A, CameraID.Id.CAM_07],
	CameraID.Id.CAM_3A: [CameraID.Id.CAM_3B, CameraID.Id.CAM_07],
	CameraID.Id.CAM_07: [CameraID.Id.CAM_3A, CameraID.Id.CAM_3B],
	CameraID.Id.CAM_3B: [CameraID.Id.LEFT_DOOR]
}

# HotDog a la derecha (ver mensaje anterior)
const CHICA_ROUTES := {
	CameraID.Id.CAM_01: [CameraID.Id.CAM_2B, CameraID.Id.CAM_4A],
	CameraID.Id.CAM_2B: [CameraID.Id.CAM_4A],
	CameraID.Id.CAM_4A: [CameraID.Id.CAM_4B, CameraID.Id.CAM_05, CameraID.Id.CAM_06],
	CameraID.Id.CAM_05: [CameraID.Id.CAM_4A],
	CameraID.Id.CAM_06: [CameraID.Id.CAM_4B],
	CameraID.Id.CAM_4B: [CameraID.Id.CAM_06, CameraID.Id.RIGHT_DOOR]
}

# Pimenton
const DRAGON_ROUTES := {
	CameraID.Id.CAM_01: [CameraID.Id.CAM_2A],
	CameraID.Id.CAM_2A: [CameraID.Id.CAM_3A],
	CameraID.Id.CAM_3A: [CameraID.Id.CAM_4A],
	CameraID.Id.CAM_4A: [CameraID.Id.WINDOW],
	CameraID.Id.WINDOW: [CameraID.Id.LEFT_DOOR],
	CameraID.Id.CAM_11: [CameraID.Id.CAM_2A],
}
const DRAGON_ATTACK_POINTS: Array[CameraID.Id] = [
	CameraID.Id.LEFT_DOOR, CameraID.Id.RIGHT_DOOR,
]

# ---------- Exports ----------

@export_group("Shared")
@export var kill_timer: Timer
@export var grace_timer: Timer
@export var opportunities_per_mode:int = 14
@export var dormant_delay:float = 3.0
@export var dice_result_delay:float = 2.0

@export_group("Door walkers")
@export var office: OfficeManager
@export var monitor: MonitorController

@export_group("Stalker")
@export var stalker_spots: Array[CameraID.Id]
@export var flashlight: FlashLight
@export var light_zone: Area3D
@export var camera_flash: CameraFlash

@export_group("Dragon")
@export var dice_ui: DiceRollUI

# ---------- State ----------

var current_mode: Mode = Mode.PIZZA
var _opps_in_mode := 0
var _dormant := false


func _ready() -> void:
	
	if not PlayerData.beat_game and PlayerData.level < 6:
		for child in get_children():
			if child is Node3D:
				child.visible = false
		queue_free()
		return
		
	super()
	
	kill_timer.timeout.connect(_on_kill_timeout)
	grace_timer.timeout.connect(_on_grace_timeout)
	entered_office.connect(_on_entered_office)
	if monitor:
		monitor.closed.connect(_on_monitor_closed)
	if flashlight:
		flashlight.beam_hit.connect(_on_beam_hit)
	if camera_flash:
		camera_flash.flashed.connect(_on_flashed)
	if dice_ui:
		dice_ui.roll_completed.connect(_on_roll_completed)

	current_mode = Mode.values().pick_random()
	location = _start_for(current_mode)
	_show_pose()
	_play_trigger(current_mode)


# unos metodos auxiliares

func _start_for(mode: Mode) -> CameraID.Id:
	return mode_start_locations.get(mode, start_location)


func _is_walker() -> bool:
	return current_mode == Mode.PIZZA or current_mode == Mode.HOTDOG


func _walker_routes() -> Dictionary:
	return BONNIE_ROUTES if current_mode == Mode.HOTDOG else CHICA_ROUTES


# Opportunities


#para su opportunity si se pasa del maximo de oportunidades cambia de modo
func _on_opportunity() -> void:
	if not _location_valid_for_mode():
		_recover()
		return
	
	
	_opps_in_mode += 1
	if _opps_in_mode >= opportunities_per_mode and not _is_busy():
		_switch_mode()
		return

	match current_mode:
		Mode.PIZZA, Mode.HOTDOG: _walker_step()
		Mode.STALKER:            _stalker_step()
		Mode.DRAGON:             _dragon_step()

func _location_valid_for_mode() -> bool:
	match current_mode:
		Mode.PIZZA, Mode.HOTDOG:
			return _walker_routes().has(location) or location in DOORS or is_in_office()
		Mode.STALKER:
			return location == _start_for(Mode.STALKER) or location in stalker_spots
		Mode.DRAGON:
			return DRAGON_ROUTES.has(location) or location in DRAGON_ATTACK_POINTS
	return true
	
func _recover() -> void:
	kill_timer.stop()
	grace_timer.stop()
	var home := _start_for(current_mode)
	if home == location:
		push_warning("Lino: start %s is not valid for mode %s" % [home, Mode.keys()[current_mode]])
		return
	_move_to(home)


func _is_busy() -> bool:
	match current_mode:
		Mode.PIZZA, Mode.HOTDOG: return location in DOORS or is_in_office()
		Mode.STALKER:            return location != _start_for(Mode.STALKER)
		Mode.DRAGON:             return location in DRAGON_ATTACK_POINTS
	return false


# mode switching

func _switch_mode(hide_dice := true) -> void:
	kill_timer.stop()
	kill_timer.paused = false
	grace_timer.stop()
	if dice_ui and hide_dice:
		dice_ui.hide()

	var others: Array = Mode.values().filter(func(m): return m != current_mode)
	current_mode = others.pick_random()
	_opps_in_mode = 0

	var home := _start_for(current_mode)
	if location != home:
		_move_to(home)
	else:
		_show_pose()

	_play_trigger(current_mode)
	mode_changed.emit(current_mode)

func _play_trigger(mode: Lino.Mode):
	if stingers.has(mode):
		stinger_player.stream = stingers[mode]
		stinger_player.play()

func _repel(hide_dice := true) -> void:
	if _dormant:
		return
	_switch_mode(hide_dice)
	_go_dormant()


func _go_dormant() -> void:
	_dormant = true
	set_disabled(true)
	await get_tree().create_timer(dormant_delay).timeout
	if not is_inside_tree():
		return
	_dormant = false
	set_disabled(false)


# attack logic

func attack() -> void:
	grace_timer.stop()
	kill_timer.stop()
	super()


func _on_kill_timeout() -> void:
	if _is_walker() and not is_in_office():
		return
	attack()


func _on_grace_timeout() -> void:
	if _is_walker() and is_in_office():
		attack()


# PIZZA / HOTDOG (RouteWalker) 

func _walker_step() -> void:
	if is_in_office():
		return
	if location in DOORS:
		if office._is_closed(location):
			_repel()
		else:
			enter_office()
		return
	var routes := _walker_routes()
	if routes.has(location):
		_move_to(routes[location].pick_random())


func _on_entered_office(_who: Animatronic) -> void:
	if not _is_walker():
		return
	kill_timer.start()
	if monitor and monitor.is_open:
		grace_timer.start()


func _on_monitor_closed() -> void:
	if _is_walker() and is_in_office():
		attack()


# Paco logic

func _stalker_step() -> void:
	if location != _start_for(Mode.STALKER) or stalker_spots.is_empty():
		return
	_move_to(stalker_spots.pick_random())
	kill_timer.start()


func _on_flashed(camera: CameraID.Id) -> void:
	if current_mode == Mode.STALKER and location == camera:
		_repel()


func _on_beam_hit(collider: Object) -> void:
	if current_mode != Mode.STALKER:
		return
	if location == CameraID.Id.WINDOW and collider == light_zone \
			and flashlight._in_burst:
		_repel()


# Pimenton logic

func _dragon_step() -> void:
	if location in DRAGON_ATTACK_POINTS or not DRAGON_ROUTES.has(location):
		return
	_move_to(DRAGON_ROUTES[location].pick_random())
	if location in DRAGON_ATTACK_POINTS:
		kill_timer.start()
		if dice_ui:
			dice_ui.show_prompt()


func _unhandled_input(event: InputEvent) -> void:
	if current_mode == Mode.DRAGON and location in DRAGON_ATTACK_POINTS \
			and event.is_action_pressed("RollDice") and dice_ui:
		kill_timer.paused = true
		dice_ui.roll()


func _on_roll_completed(success: bool) -> void:
	if current_mode != Mode.DRAGON:
		return
	kill_timer.paused = false
	if success and location in DRAGON_ATTACK_POINTS:
		_repel(false)
		_hide_dice_later()


func _hide_dice_later() -> void:
	await get_tree().create_timer(dice_result_delay).timeout
	if not is_inside_tree() or not dice_ui:
		return
	if current_mode == Mode.DRAGON and location in DRAGON_ATTACK_POINTS:
		return
	dice_ui.hide()
