class_name FlashLight
extends Node3D

signal turned_on
signal turned_off
signal beam_hit(collider: Object) #if you see this, its an error of the editor
# beam_hit IS being used by Paco's AI
signal shine_started
signal shine_stopped

@onready var flash_light: SpotLight3D = $FlashLight
@onready var flash_light_clicked_on: AudioStreamPlayer = $FlashLightClickedOn
@onready var flash_light_clicked_off: AudioStreamPlayer = $FlashLightClickedOff
@export var office:OfficeManager
@export var cooldown_manager: FlashCooldownManager
@export var flash_timer: Timer
@onready var flashlight_shine: AudioStreamPlayer = $FlashlightShine

var _is_on:bool = false
var _is_shining:bool = false
var _disabled:bool = false
var _in_burst:bool = false

var normal_energy:float = 4.0
var shine_energy:float = 16.0
var burst_energy:float = 16.0
var _default_spot_range:float = 10.0

var is_on:bool:
	get:
		return _is_on
	set(value):
		if _is_on != value:
			_is_on = value
			

func _ready() -> void:
	is_on = false
	flash_light.visible = false
	flash_light.light_energy = normal_energy
	_default_spot_range = flash_light.spot_range
	if not cooldown_manager:
		var managers = get_tree().get_nodes_in_group("flash_cooldown")
		if not managers.is_empty():
			cooldown_manager = managers[0]
	if not flash_timer:
		flash_timer = get_node_or_null("FlashTimer")
		if not flash_timer:
			flash_timer = get_node_or_null("Flashtimer")


func toggle_flashlight() -> void:
	if _disabled:
		return
	
	is_on = !is_on
	if is_on:
		#flashlight turning on
		$FlashLight.visible = true
		flash_light_clicked_on.play()
		turned_on.emit()
	else:
		#flashlight turning off
		stop_shine()
		$FlashLight.visible = false
		flash_light_clicked_off.play()
		turned_off.emit()

	
		
func shine() -> void:
	if _disabled or not is_on:
		return
	if not _is_shining:
		_is_shining = true
		flash_light.light_energy = shine_energy
		flash_light.spot_range = _default_spot_range * 2.0
		if flashlight_shine and not flashlight_shine.playing:
			flashlight_shine.play()
		shine_started.emit()
	else: #verificador de sonido
		if flashlight_shine and not flashlight_shine.playing:
			flashlight_shine.play()

func stop_shine() -> void:
	if not _is_shining:
		return
	_is_shining = false
	flash_light.light_energy = normal_energy
	flash_light.spot_range = _default_spot_range
	if flashlight_shine and flashlight_shine.playing:
		flashlight_shine.stop()
	shine_stopped.emit()

func flash_burst() -> void:
	if _disabled or _in_burst:
		return
	if cooldown_manager and not cooldown_manager.can_flash():
		return
	
	if cooldown_manager:
		cooldown_manager.trigger_cooldown()
	
	_execute_burst()

func _execute_burst() -> void:
	_in_burst = true
	var was_on := is_on
	
	# Sudden high-intensity flash burst
	flash_light.light_energy = burst_energy
	flash_light.spot_range = _default_spot_range * 2.0
	flash_light.visible = true
	if flashlight_shine and not flashlight_shine.playing:
		flashlight_shine.play()
	shine_started.emit()
	
	if flash_timer:
		flash_timer.start()
		await flash_timer.timeout
	
	# Revert cleanly to previous state
	flash_light.light_energy = normal_energy
	flash_light.spot_range = _default_spot_range
	flash_light.visible = was_on
	_in_burst = false
	shine_stopped.emit()

func turn_off() -> void:
	stop_shine()
	if is_on:
		toggle_flashlight()

func disable():
	turn_off()
	_disabled = true

func enable():
	_disabled = false
