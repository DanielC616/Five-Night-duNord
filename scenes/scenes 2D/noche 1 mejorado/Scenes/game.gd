extends Control

#En SubViewport recibe todos las señales del juego en una 
func _ready() -> void:
	$AudioStreamPlayer.play()
	$SubViewport/Game2/ScoreManager.score_changed.connect($SubViewport/Game2/Hud.update_score)
	$SubViewport/Game2/FoodSpawner.food_spawned.connect(_on_food_spawned)
	$SubViewport/Game2/FoodSpawner.spawn_all()
	$SubViewport/Game2/Debuff.debuff_started.connect($SubViewport/Game2/Player.apply_debuff)
	$SubViewport/Game2/Debuff.debuff_named.connect($SubViewport/Game2/DebuffOverlay.show_effect)
	$SubViewport/Game2/Debuff.debuff_ended.connect($SubViewport/Game2/Player.clear_debuff)
	$SubViewport/Game2/Debuff.debuff_ended.connect($SubViewport/Game2/DebuffOverlay.hide_effect)
	$SubViewport/Game2/Debuff.start()
	
func _on_food_spawned(food: Collectible) -> void:
	food.collected.connect($SubViewport/Game2/ScoreManager.add_points)
