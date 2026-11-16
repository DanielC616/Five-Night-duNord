extends Node2D

var score_observer: ScoreObserver

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	score_observer = ScoreObserver.new($ScoreManager)
	$Enemy/AnimatedSprite2D.play("Walk")
	$EnemySpawner.enemy_spawned.connect(attach_observers)
	
	for enemy in get_tree().get_nodes_in_group("enemy"):
		attach_observers(enemy)

	
func attach_observers(enemy: Enemy) -> void:
	enemy.attach(score_observer)
