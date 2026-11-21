class_name DiceRollUI
extends Control

signal roll_completed(success: bool)

@export var dc: int = 10 # minimum roll to pass



@onready var prompt_label: Label = $VBoxContainer/PromptLabel
@onready var dice_container: HBoxContainer = $VBoxContainer/DiceContainer
@onready var die_1: TextureRect = $VBoxContainer/DiceContainer/Die1
@onready var label_1: Label = $VBoxContainer/DiceContainer/Die1/Number1
@onready var die_2: TextureRect = $VBoxContainer/DiceContainer/Die2
@onready var label_2: Label = $VBoxContainer/DiceContainer/Die2/Number2
@onready var result_label: Label = $VBoxContainer/ResultLabel


var is_rolling := false

func _ready() -> void:
	hide()
	# Set pivot to the center so the dice spin around their middle
	die_1.pivot_offset = die_1.size / 2.0
	die_2.pivot_offset = die_2.size / 2.0

func show_prompt() -> void:
	show()
	prompt_label.text = "DRAGON ATTACK! PRESS [R] TO ROLL (WITH ADVANTAGE)"
	result_label.text = ""
	label_1.text = "?"
	label_2.text = "?"
	die_1.modulate = Color.WHITE
	die_2.modulate = Color.WHITE
	die_1.rotation = 0.0
	die_2.rotation = 0.0

func roll() -> void:
	if is_rolling:
		return
	is_rolling = true
	result_label.text = ""
	
	# 1. Spin both dice simultaneously (Die 1 clockwise, Die 2 counter-clockwise)
	var spin_tween := create_tween().set_parallel(true)
	spin_tween.tween_property(die_1, "rotation", TAU * 2.0, 0.5).from(0.0)
	spin_tween.tween_property(die_2, "rotation", -TAU * 2.0, 0.5).from(0.0)
	
	# 2. Rapidly shuffle the numbers inside the dice while they are spinning
	for i in 10:
		label_1.text = str(randi_range(1, 20))
		label_2.text = str(randi_range(1, 20))
		await get_tree().create_timer(0.05).timeout
	
	# Ensure the tween is cleanly stopped instead of awaiting an already-finished signal
	if spin_tween.is_valid():
		spin_tween.kill()
	die_1.rotation = 0.0
	die_2.rotation = 0.0
	
	# 3. final Roll Results (D&D Advantage: take highest)
	var r1 := randi_range(1, 20)
	var r2 := randi_range(1, 20)
	label_1.text = str(r1)
	label_2.text = str(r2)
	
	var best_roll := maxi(r1, r2)
	var passed := best_roll >= dc
	
	# highlight the winning die that was picked by Advantage
	if r1 >= r2:
		_highlight_die(die_1, passed)
	else:
		_highlight_die(die_2, passed)
	
	# 4. Result Feedback
	if passed:
		result_label.text = "SAVING THROW PASSED"
		result_label.modulate = Color.GREEN
	else:
		result_label.text = "FAILED ROLL AGAIN QUICKLY!"
		result_label.modulate = Color.RED
	
	is_rolling = false
	roll_completed.emit(passed)

func _highlight_die(die: TextureRect, passed: bool) -> void:
	die.modulate = Color.GREEN if passed else Color.RED
	# Quick punchy scale pop effect
	var pop := create_tween()
	pop.tween_property(die, "scale", Vector2(1.25, 1.25), 0.1)
	pop.tween_property(die, "scale", Vector2.ONE, 0.1)
