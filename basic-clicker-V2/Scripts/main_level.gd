extends Node

@onready var update_sound_effect = $UpdateSoundEffect

func _ready() -> void:
	LoadSaveData.load_save_data()
	$Control/MetalGearsNumber.text = str(GlobalVariables.main_metal_gears_number) # - El label de Kojima ya se actualiza en su propio Ready
	$Control/KojimasNodes.update_label_kojima()

func _on_kojimas_production_timeout() -> void:
	if GlobalVariables.kojimas_multiplier > 0:
		update_sound_effect.play()
		GlobalVariables.main_metal_gears_number = GlobalVariables.main_metal_gears_number + GlobalVariables.kojimas_multiplier
		$Control/MetalGearsNumber.text = str(GlobalVariables.main_metal_gears_number)

# Con esto, estamos atentos a que cuando el jugador cierre el juego, almacenemos la información
func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		print("Usuario cerrando el juego, guardando datos...") # No se llega a ver, pero furula
		SaveSystem.save_value("Numbers", "MetalGears", str(GlobalVariables.main_metal_gears_number))
		SaveSystem.save_value("Numbers", "Kojimas", str(GlobalVariables.kojimas_multiplier))
		SaveSystem.save_value("Date", "CloseGameDate", str(int(Time.get_unix_time_from_system())))
