class_name MonitorController
extends Node

signal opening
signal opened
signal closing
signal closed

@export var sprite: AnimatedSprite2D

var is_open := false
var _busy := false

func _ready() -> void:
	sprite.hide()
	sprite.stop()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Monitor"):
		toggle()

func toggle() -> void:
	if _busy:
		return
	_busy = true
	if not is_open:
		opening.emit()
		sprite.show()
		sprite.play()
		await sprite.animation_finished
		is_open = true
		opened.emit()
	else:
		closing.emit()
		sprite.play_backwards()
		await sprite.animation_finished
		sprite.hide()
		is_open = false
		closed.emit()
	_busy = false
