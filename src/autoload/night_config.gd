extends Node

# AI level 0 = inactive, 20 = max aggression
const NIGHTS := {
	1: {"pizza": 2,  "hotdog": 1, "paco": 0, "pimenton": 0, "lino": 0},
	2: {"pizza": 1,  "hotdog": 5, "paco": 2, "pimenton": 2, "lino": 0},
	3: {"pizza": 2,  "hotdog": 4, "paco": 6, "pimenton": 4, "lino": 0},
	4: {"pizza": 5,  "hotdog": 7, "paco": 5, "pimenton": 0, "lino": 0},
	5: {"pizza": 10,  "hotdog": 12, "paco": 6, "pimenton": 10, "lino": 0},
	6: {"pizza": 0,  "hotdog": 0, "paco": 0, "pimenton": 0, "lino": 20},
}
const MINIGAMES := {
	1: "res://scenes/scenes 2D/noche 1 mejorado/Scenes/Game.tscn",
	2: "res://scenes/scenes 2D/noche 2/scenes/game.tscn",
	3: "res://scenes/scenes 2D/noche 3/scenes/game.tscn",
	5: "res://scenes/scenes 2D/noche 4/scenes/Game.tscn",
}



func get_minigame(night: int) -> String:
	return MINIGAMES.get(night, "")



func get_ai(night: int, animatronic: String) -> int:
	return NIGHTS.get(night, {}).get(animatronic, 0)
	

const HOURLY_BUMPS := {
	2: {"pizza": 1},
	3: {"pizza": 1, "hotdog": 1,"pimenton":1,"paco":1},
	4: {"pizza": 1, "hotdog": 2,"pimenton":1,"paco":1},
}

func get_bumps(hour: int) -> Dictionary:
	return HOURLY_BUMPS.get(hour, {})

const PASSIVE_DRAIN_TIME := {
	1: 18.0,
	2: 12.0,
	3: 9.5,
	4: 8.0,
	5: 7.0,
	6: 6.5,
}

func get_passive_drain_time(night:int) -> float:
	return PASSIVE_DRAIN_TIME.get(night, 6.5)


const PHONE_CALLS := {
	1: "res://assets/audio/phone calls/Night1.ogg",
	2: "res://assets/audio/phone calls/Night2.ogg",
	3: "res://assets/audio/phone calls/Night3.ogg",
	4: "res://assets/audio/phone calls/Night4.ogg",
	5: "res://assets/audio/phone calls/Night5.ogg"
	# nights without a call just have no entry
}

func get_phone_call(night: int) -> String:
	return PHONE_CALLS.get(night, "")
