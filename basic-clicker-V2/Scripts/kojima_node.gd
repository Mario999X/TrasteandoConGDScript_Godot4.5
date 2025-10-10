extends Node2D

@onready var clickerButton: TextureButton = $Control/ClickerKojimaBtn
@onready var label_kojimas: Label = $Control/KojimasLabel
@onready var buttonSound = $ButtonSound
@onready var label_number: Label = get_tree().get_first_node_in_group("text")

@onready var jonkler = preload("res://resources/pictures/The_Jonkler.png")
@onready var alreadyJonkling = false

@export var cost: int = 10

func _ready() -> void:
	label_kojimas.text = str("Kojimas: ", GlobalVariables.kojimas_multiplier)
	
func _process(delta: float) -> void:
	if GlobalVariables.WHYSOSERIOUS and not alreadyJonkling:
		$Control/ClickerKojimaBtn.texture_normal = jonkler
		alreadyJonkling = true

func update_label_kojima():
	label_kojimas.text = str("Kojimas: ", GlobalVariables.kojimas_multiplier)

func _on_clicker_kojima_btn_pressed() -> void:
	if (GlobalVariables.main_metal_gears_number > 9):
		buttonSound.play()
		GlobalVariables.main_metal_gears_number = GlobalVariables.main_metal_gears_number - cost
		label_number.text = str(GlobalVariables.main_metal_gears_number)
		GlobalVariables.kojimas_multiplier = GlobalVariables.kojimas_multiplier + 1
		label_kojimas.text = str("Kojimas: ", GlobalVariables.kojimas_multiplier)
	if GlobalVariables.kojimas_multiplier == GlobalVariables.KojimasForJonkler:
		GlobalVariables.WHYSOSERIOUS = true
