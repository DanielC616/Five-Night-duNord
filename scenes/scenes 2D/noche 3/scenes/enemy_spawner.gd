class_name EnemySpawner
extends Node2D

signal enemy_spawned(enemy: Enemy)

@export var enemy_scene: PackedScene
@export var target: CharacterBody2D
@export var radius := 700.0
@export var interval := 1.5

func _ready() -> void:
	var timer := Timer.new()
	timer.wait_time = interval
	timer.autostart = true
	timer.timeout.connect(spawn)
	add_child(timer)

func _process(_delta: float) -> void:
	global_position = target.global_position

func spawn() -> void:
	var enemy := enemy_scene.instantiate() as Enemy
	enemy.target = target
	get_tree().current_scene.add_child(enemy)
	enemy.global_position = global_position + Vector2.from_angle(randf() * TAU) * radius
	enemy_spawned.emit(enemy)
