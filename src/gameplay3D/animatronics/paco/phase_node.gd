
class_name PhaseNode
extends RefCounted

var phase: int
var next: PhaseNode = null

func _init(p_phase: int) -> void:
	phase = p_phase
