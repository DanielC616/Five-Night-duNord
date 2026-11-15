class_name Enemy
extends Subject


var _observers: Array[Observer] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("enemy")
	var tween := create_tween().set_loops()
	tween.tween_property($AnimatedSprite2D, "scale", Vector2(0.9,0.9), 0.8)
	tween.tween_property($AnimatedSprite2D, "scale", Vector2(1,1), 0.8)


func attach(observer: Observer) -> void:
	if not _observers.has(observer):
		_observers.append(observer)

func detach(observer: Observer) -> void:
	_observers.erase(observer)

func notify_all(event: StringName, data: Dictionary = {}) -> void:
	for observer in _observers.duplicate():
		observer.on_notify(event, data)

func hit() -> void:
	notify_all(&"enemy_died", { "enemy": self })
	queue_free()
