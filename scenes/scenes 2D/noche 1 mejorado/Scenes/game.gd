extends Node2D

func _ready() -> void:
	$ScoreManager.score_changed.connect($Hud.update_score)
	$FoodSpawner.food_spawned.connect(_on_food_spawned)
	$FoodSpawner.spawn_all()
	$Debuff.debuff_started.connect($Player.apply_debuff)
	$Debuff.debuff_named.connect($DebuffOverlay.show_effect)
	$Debuff.debuff_ended.connect($Player.clear_debuff)
	$Debuff.debuff_ended.connect($DebuffOverlay.hide_effect)
	$Debuff.start()
	
func _on_food_spawned(food: Collectible) -> void:
	food.collected.connect($ScoreManager.add_points)
