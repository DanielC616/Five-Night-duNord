class_name Detector
extends Node2D
signal note_hit(rating: String)
@export var perfect_range := 15.0   
@export var good_range := 40.0
@export var okay_range := 80.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("LeftRhythmInput") and !$LeftArea.has_overlapping_areas() or Input.is_action_just_pressed("RightRhythmInput") and !$LeftArea.has_overlapping_areas():
		note_hit.emit(get_rating(-200))
	if Input.is_action_just_pressed("LeftRhythmInput") and $LeftArea.has_overlapping_areas():
		var area: Area2D = $LeftArea.get_overlapping_areas()[0]
		var error := absf(area.global_position.y - $LeftArea/LeftCollision.global_position.y)
		note_hit.emit(get_rating(error))
		$LeftArea.get_overlapping_areas()[0].get_parent().queue_free()
		
	if Input.is_action_just_pressed("RightRhythmInput") and $RightArea.has_overlapping_areas():
		var area: Area2D = $RightArea.get_overlapping_areas()[0]
		var error := absf(area.global_position.y - $RightArea/RightCollision.global_position.y)
		print(area.global_position.y,  $RightArea.global_position.y)
		print(error)
		note_hit.emit(get_rating(error))
		$RightArea.get_overlapping_areas()[0].get_parent().queue_free()
	

func get_rating(error: float) -> String:
	if error == -200:
		return "No Hit"
	if error <= perfect_range:
		print("Perfect")
		return "Perfect"
	elif error <= good_range:
		print ("Good")
		return "Good"
	return "OK"
	


func _on_miss_area_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	note_hit.emit("Miss")
