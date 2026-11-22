class_name DialogueNode
extends RefCounted

var sprite: SpriteType.Type
var dialogue: String
var background: BackgroundType.Type
var next: DialogueNode = null
var prev: DialogueNode = null

func _init(s: SpriteType.Type, d: String, b: BackgroundType.Type) -> void:
	sprite = s
	dialogue = d
	background = b
