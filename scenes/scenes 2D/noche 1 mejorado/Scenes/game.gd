extends Node2D

func _ready() -> void:
	$FoodSpawner.food_spawned.connect(_on_food_spawned)
	$FoodSpawner.spawn_all()

func _on_food_spawned(food: Collectible) -> void:
	food.collected.connect($ScoreManager.add_points)
