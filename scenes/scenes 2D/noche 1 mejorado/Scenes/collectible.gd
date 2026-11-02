class_name Collectible
extends Area2D

signal collected(points: int)

@export var textures: Array[Texture2D] = []
@export var points: int = 1
@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	sprite.texture = textures.pick_random()
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"): 
		collected.emit(points)
		queue_free()
