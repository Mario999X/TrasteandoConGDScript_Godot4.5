extends AudioStreamPlayer

@onready var alreadyJonkling = false

func _process(delta: float) -> void:
	if GlobalVariables.kojimas_multiplier >= GlobalVariables.KojimasForJonkler and not alreadyJonkling:
		$".".stop()
		$".".stream = load("res://resources/music/IF THE JOKER COULD BEATBOX....mp3")
		$".".play()
		alreadyJonkling = true
