extends Node

class_name NodoMapa
var next:Array[NodoMapa]

func _init(paths:Array[NodoMapa]) -> void:
	self.next = paths
