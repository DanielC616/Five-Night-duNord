class_name SpriteType
extends RefCounted

enum Type { LINUX_BASE, LINUX_ANGRY, LINUX_CRYING, LINUX_EMBARRASED }

const TEXTURES := {
	Type.LINUX_BASE: preload("res://scenes/scenes 2D/noche 4/assets/LinuxUser.png"),
	Type.LINUX_ANGRY: preload("res://scenes/scenes 2D/noche 4/assets/LinuxUserAngry.png"),
	Type.LINUX_CRYING: preload("res://scenes/scenes 2D/noche 4/assets/LinuxUserCrying.png"),
	Type.LINUX_EMBARRASED: preload("res://scenes/scenes 2D/noche 4/assets/LinuxUserEmbarrassed.png")
}

const CODE_NAMES := {
	"linux base": Type.LINUX_BASE,
	"linux angry": Type.LINUX_ANGRY,
	"linux crying": Type.LINUX_CRYING,
	"linux embarrased": Type.LINUX_EMBARRASED
}

static func from_string(text: String) -> Type:
	var key := text.strip_edges().to_lower()
	if CODE_NAMES.has(key):
		return CODE_NAMES[key]
	push_warning("Sprite desconocido: " + text)
	return Type.LINUX_BASE
