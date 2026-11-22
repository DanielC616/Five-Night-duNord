extends Node2D

@export var player: CharacterBody2D
@export var enemy: Node2D

var player_area: Area2D
var enemy_area: Area2D

func _ready() -> void:
	player_area = player.get_node("HitArea")
	print(player_area)
	enemy_area = enemy.get_node("HitArea")
	print(enemy_area)
	player_area.area_entered.connect(_on_area_entered)
	player_area.area_exited.connect(_on_area_exited)

func _on_area_entered(area: Area2D) -> void:
	if area.get_parent().is_in_group("enemy"):
		SceneChanger.change_scene("res://src/levels3D/fnau_3d_level.tscn")

func _on_area_exited(area: Area2D) -> void:
	if area.get_parent().is_in_group("enemy"):
		print("Player left Enemy")
