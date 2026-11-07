extends Sprite3D

@onready var viewport1_texture = $"../SubViewport1".get_texture()
@onready var viewport2_texture = $"../SubViewport".get_texture()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture = viewport1_texture
	pass # Replace with function body.


func switch_camera(texture,new_texture:Texture):
	texture = new_texture
