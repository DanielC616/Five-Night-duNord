class_name FOV_Setting
extends Control

@onready var slider: HSlider = $FovSlider
@onready var label: Label = $FovLabel
static var fov: float = 75.0


func _ready() -> void:
	slider.value = fov
	_update_label(fov)

func _on_fov_slider_value_changed(value: float) -> void:
	fov = value
	_update_label(value)

func _update_label(value: float) -> void:
	label.text = "FOV: " + str(int(value)) + "°"
