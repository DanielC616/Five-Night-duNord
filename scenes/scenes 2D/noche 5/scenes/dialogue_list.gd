class_name DialogueList
extends RefCounted

var head: DialogueNode = null
var tail: DialogueNode = null
var current: DialogueNode = null

func append(sprite: SpriteType.Type, dialogue: String, background: BackgroundType.Type) -> void:
	var node := DialogueNode.new(sprite, dialogue, background)
	if head == null:
		head = node
		tail = node
	else:
		tail.next = node
		node.prev = tail
		tail = node

func load_from_file(path: String) -> void:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_error("No se pudo abrir: " + path)
		return
	while not file.eof_reached():
		var line := file.get_line().strip_edges()
		if line.is_empty() or line.begins_with("#"):
			continue
		var temp := line.split("|")
		if temp.size() == 3:
				append(
					SpriteType.from_string(temp[0]),
					temp[1].strip_edges(),
					BackgroundType.from_string(temp[2])
				)
	current = head

func has_next() -> bool:
	return current != null and current.next != null

func has_previous() -> bool:
	return current != null and current.prev != null

func go_next() -> void:
	if has_next():
		current = current.next

func go_previous() -> void:
	if has_previous():
		current = current.prev
