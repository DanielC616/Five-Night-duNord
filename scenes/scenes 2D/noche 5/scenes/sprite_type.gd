class_name SpriteType
extends RefCounted

enum Type { LINUX_BASE, LINUX_ANGRY, LINUX_CRYING, LINUX_EMBARRASED, GUARDIA, EVIL_TUX, GOOD_TUX, PIZZA, HOT_DOG, PACO, CRBOT}

const TEXTURES := {
	Type.LINUX_BASE: preload("res://scenes/scenes 2D/noche 5/assets/LinuxUser.png"),
	Type.LINUX_ANGRY: preload("res://scenes/scenes 2D/noche 5/assets/LinuxUserAngry.png"),
	Type.LINUX_CRYING: preload("res://scenes/scenes 2D/noche 5/assets/LinuxUserCrying.png"),
	Type.LINUX_EMBARRASED: preload("res://scenes/scenes 2D/noche 5/assets/LinuxUserEmbarrassed.png"),
	Type.GUARDIA: preload("res://scenes/scenes 2D/noche 5/assets/Security Guy.png"),
	Type.EVIL_TUX: preload("res://scenes/scenes 2D/noche 5/assets/Evil Linux.png"),
	Type.GOOD_TUX: preload("res://scenes/scenes 2D/noche 5/assets/Good linux.png"),
	Type.PIZZA: preload("res://scenes/scenes 2D/noche 5/assets/Pizza.png"),
	Type.HOT_DOG: preload("res://scenes/scenes 2D/noche 5/assets/Hot Dog.png"),
	Type.PACO: preload("res://scenes/scenes 2D/noche 5/assets/Paco2.png"),
	Type.CRBOT: preload("res://scenes/scenes 2D/noche 5/assets/CRBOT.png")
}

const CODE_NAMES := {
	"linux base": Type.LINUX_BASE,
	"linux angry": Type.LINUX_ANGRY,
	"linux crying": Type.LINUX_CRYING,
	"linux embarrased": Type.LINUX_EMBARRASED,
	"guardia": Type.GUARDIA,
	"tux bueno": Type.GOOD_TUX,
	"tux malo": Type.EVIL_TUX,
	"pizza": Type.PIZZA,
	"hot dog": Type.HOT_DOG,
	"paco": Type.PACO,
	"crbot": Type.CRBOT
}

static func from_string(text: String) -> Type:
	var key := text.strip_edges().to_lower()
	if CODE_NAMES.has(key):
		return CODE_NAMES[key]
	push_warning("Sprite desconocido: " + text)
	return Type.LINUX_BASE
