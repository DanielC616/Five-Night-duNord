extends Control

@onready var slider: HSlider = $Volume
@onready var label: Label = $VolumeNumber

func _ready() -> void:
	
	var bus := AudioServer.get_bus_index("Master")
	slider.value = db_to_linear(AudioServer.get_bus_volume_db(bus)) * 100.0
	_update_label(slider.value)
	slider.value_changed.connect(_on_slider_value_changed)

func _on_slider_value_changed(value: float) -> void:
	
	var bus := AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus, linear_to_db(value / 100.0))
	AudioServer.set_bus_mute(bus, value == 0)
	_update_label(value)

func _update_label(value: float) -> void:
	label.text = str(int(value)) + " %"
