extends Node2D

@onready var clickerButton: TextureButton = $ClickerBtn
@onready var buttonSound = $ButtonSound
@onready var label_number: Label = get_tree().get_first_node_in_group("text")

var click_multiplier

func _ready() -> void:
	click_multiplier = 1

func _on_clicker_btn_pressed() -> void:
	# print("Hola")
	buttonSound.play()
	GlobalVariables.main_metal_gears_number = GlobalVariables.main_metal_gears_number + click_multiplier
	label_number.text = str(GlobalVariables.main_metal_gears_number)
