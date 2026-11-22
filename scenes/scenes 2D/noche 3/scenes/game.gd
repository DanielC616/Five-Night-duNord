extends Control

var score_observer: ScoreObserver

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.play()
	score_observer = ScoreObserver.new($SubViewport/Game/ScoreManager)
	$SubViewport/Game/Enemy/AnimatedSprite2D.play("Walk")
	$SubViewport/Game/EnemySpawner.enemy_spawned.connect(attach_observers)
	
	for enemy in get_tree().get_nodes_in_group("enemy"):
		attach_observers(enemy)

	
func attach_observers(enemy: Enemy) -> void:
	enemy.attach(score_observer)


func _on_timer_timeout() -> void:
	SceneChanger.change_scene("res://src/levels3D/fnau_3d_level.tscn")
