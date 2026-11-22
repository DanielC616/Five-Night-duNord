class_name BackgroundType
extends RefCounted

enum Type { FERIA, FOURCHAN, STORAGE_ROOM }

const BACKGROUNDS := {
	Type.FERIA: preload("res://scenes/scenes 2D/noche 4/assets/Feria Gamer.png"),
	Type.FOURCHAN: preload("res://scenes/scenes 2D/noche 4/assets/4Chan.png"),
	Type.STORAGE_ROOM: preload("res://scenes/scenes 2D/noche 4/assets/StorageRoom.png"),
}

const BACKGROUND_CODES := {
	"background1" : Type.FERIA,
	"background2" : Type.FOURCHAN,
	"background3" : Type.STORAGE_ROOM
}

static func from_string(text: String) -> Type:
	var key := text.strip_edges().to_lower()
	if BACKGROUND_CODES.has(key):
		return BACKGROUND_CODES[key]
	push_warning("Fondo desconocido: " + text)
	return Type.FERIA
