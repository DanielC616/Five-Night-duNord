class_name Enemy
extends Subject


var _observers: Array[Observer] = []

@export var speed := 100.0
var target: CharacterBody2D

func _physics_process(delta: float) -> void:
	if target:
		if global_position > target.global_position:
			$AnimatedSprite2D.flip_h = true
			global_position += global_position.direction_to(target.global_position) * speed * delta
		else:
			$AnimatedSprite2D.flip_h = false
			global_position += global_position.direction_to(target.global_position) * speed * delta
		
func _ready() -> void:
	$AnimatedSprite2D.play("Walk")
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
	speed = 0
	$AnimatedSprite2D.play("Death")
	$HitArea/CollisionShape2D.set_deferred("disabled", true)
	await get_tree().create_timer(1.5, false).timeout
	queue_free()
