extends Node

# -- AUTOLOAD -- 

func load_save_data():
	GlobalVariables.main_metal_gears_number = SaveSystem.load_value("Numbers", "MetalGears")
	GlobalVariables.kojimas_multiplier = SaveSystem.load_value("Numbers", "Kojimas")
	
	apply_offline_progress()

# Funcion para la generacion pasiva
func apply_offline_progress():
	var lastTime = SaveSystem.load_value("Date", "CloseGameDate")
	
	if lastTime != "0":
		var time = Time.get_unix_time_from_system()
		var seconds_passed = time - float(lastTime)
		
		var metal_gears_earned = int(seconds_passed / 7) * GlobalVariables.kojimas_multiplier
		
		GlobalVariables.main_metal_gears_number = GlobalVariables.main_metal_gears_number + metal_gears_earned
		
		print("Han pasado ", seconds_passed, " segundos desde el cierre. Se han generado: ", metal_gears_earned, " metal gears de forma pasiva.")
