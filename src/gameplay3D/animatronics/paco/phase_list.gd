
class_name PhaseList
extends RefCounted

var head: PhaseNode = null
var tail: PhaseNode = null
var current: PhaseNode = null
var size: int = 0

func append(phase: int) -> void:
	var node := PhaseNode.new(phase)
	if head == null:
		head = node
		current = node
	else:
		tail.next = node
	tail = node
	size += 1

func advance() -> bool:
	if current == null or current.next == null:
		return false
	current = current.next
	return true

func reset() -> void:
	current = head

func is_at_start() -> bool:
	return current == head

func is_at_end() -> bool:
	return current != null and current.next == null
