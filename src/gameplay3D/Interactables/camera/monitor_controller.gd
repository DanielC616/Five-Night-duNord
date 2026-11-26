class_name MonitorController
extends Node

signal opening
signal opened
signal closing
signal closed

@export var sprite: AnimatedSprite2D
@onready var audio1: AudioStreamPlayer = $AudioStreamPlayer
@onready var audio2: AudioStreamPlayer = $AudioStreamPlayer2

var is_open:bool = false
var _busy:bool = false
var _disabled:bool = false

func _ready() -> void:
	sprite.hide()
	sprite.stop()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Monitor"):
		toggle()

func toggle() -> void:
	if _disabled:
		return
	if _busy:
		return
	_busy = true
	if not is_open:
		opening.emit()
		sprite.show()
		sprite.play()
		audio1.play()
		await sprite.animation_finished
		is_open = true
		opened.emit()
	else:
		closing.emit()
		sprite.play_backwards()
		audio2.play()
		await sprite.animation_finished
		sprite.hide()
		is_open = false
		closed.emit()
	_busy = false
	
func disable() -> void:
	if is_open:
		toggle()
	_disabled = true

func force_close() -> void:
	_disabled = true
	_busy = false
	is_open = false
	if sprite:
		sprite.stop()
		sprite.hide()
	closed.emit()

	
