extends CanvasLayer


const COMMENTS: Array[String] = [
	"@user_4821: ¿en serio vas a comer eso frente a todos?",
	"@fit.real99: qué falta de autocontrol",
	"@opinionesdetodos: yo no me mostraría así en internet",
	"@lunaa_x: con razón nadie te sigue",
	"@carlos_pro: mastica con la boca cerrada, qué asco",
	"@vida.sana.ya: ¿otra vez comiendo?",
	"@trollmaster: mejor no te grabes",
]

func show_effect(effect_name: String) -> void:
	$Tint.visible = true
	$EffectLabel.text = effect_name
	$EffectLabel.visible = true
	
	#$Comments.text = COMMENTS.pick_random()
	$EffectLabel.visible = true
	
	#$MessageBox.play("MessageAppear")
	#await $MessageBox.animation_finished 
	#$MessageBox.frame = 14
	await get_tree().create_timer(2.0, false).timeout
	$EffectLabel.visible = false
	
func hide_effect() -> void:
	$Tint.visible = false
	$EffectLabel.visible = false
	#$MessageBox.play("MessageDisappear")
	#$MessageBox.visible = false
	#$Comments.visible = false
