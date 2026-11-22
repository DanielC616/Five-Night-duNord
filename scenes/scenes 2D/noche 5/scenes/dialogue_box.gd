extends Control

var dialogues := DialogueList.new()

@onready var background: TextureRect = $Background
@onready var sprite: TextureRect = $Character
@onready var label: Label = $Dialogue

func _ready() -> void:
	dialogues.load_from_file("res://scenes/scenes 2D/noche 5/dialogue/dialogues.txt")
	print("head: ", dialogues.head)
	print("current: ", dialogues.current)
	show_current()

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("Right"):
		dialogues.go_next()
		show_current()
	elif Input.is_action_just_pressed("Left"):
		dialogues.go_previous()
		show_current()

func show_current() -> void:
	var node := dialogues.current
	if node == null:
		return
	background.texture = BackgroundType.BACKGROUNDS[node.background]
	sprite.texture = SpriteType.TEXTURES[node.sprite]
	label.text = node.dialogue
