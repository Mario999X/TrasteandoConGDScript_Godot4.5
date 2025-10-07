extends Node

# Llevo demasiado tiempo trabajando con SQL, voy utilizar un clicker sencillo para recordar y probar esta nueva version de Godot. (Y en parte recordar Git tambien).

# Esta primera version funciona correctamente, aunque faltan una serie de correcciones que voy a dejar para una segunda version
'''
1. Añadir sonidos y musica de fondo
2. Ventana emergente que indique el coste de comprar un Kojima.
3. Implementacion de mejora temporal, que aparezca por pantalla de forma aleatoria
4. Sistema de guardado y de generacion de metal gears de forma pasiva con el juego cerrado
'''
func _on_kojimas_production_timeout() -> void:
	GlobalVariables.main_metal_gears_number = GlobalVariables.main_metal_gears_number + GlobalVariables.kojimas_multiplier
	$MetalGearsNumber.text = str(GlobalVariables.main_metal_gears_number)
