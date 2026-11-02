class_name FoodSpawner
extends Node2D

@export var food_scene: PackedScene
@export var spawn_layer: TileMapLayer
@export var count := -1


signal food_spawned(food: Collectible)

func _ready() -> void:
	spawn_layer.visible = false  

func spawn_all() -> void:
	var cells := spawn_layer.get_used_cells()
	cells.shuffle()
	var amount := cells.size()
	for i in amount:
		var food := food_scene.instantiate() as Collectible
		add_child(food)
		food.global_position = spawn_layer.to_global(spawn_layer.map_to_local(cells[i]))
		food_spawned.emit(food)
