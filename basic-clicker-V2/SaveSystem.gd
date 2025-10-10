extends Node
# -- AUTOLOAD --

var _save_path
var _save_path2

var _config = ConfigFile.new()

func _init() -> void:
	if OS.has_feature("editor"):
		_save_path = ProjectSettings.globalize_path("res://save_data")
		_save_path2 = ProjectSettings.globalize_path("res://save_data/save-file.cfg")

func _ready() -> void:
	var _load_response = _config.load(_save_path2)
	
	if DirAccess.dir_exists_absolute(_save_path):
		print("save directory found")
	else:
		print("save directory not found | creating directory...")
		var dir = DirAccess.make_dir_recursive_absolute(_save_path)
		if dir != OK:
			print("Failed to create save directory")
	
	if FileAccess.file_exists(_save_path2):
		print("Config Found! | Loading...")
	else:
		print("Config Not Found! | Preparing default values...")
		save_value("Numbers", "MetalGears", "0")
		save_value("Numbers", "Kojimas", "0")
		save_value("Date", "CloseGameDate", "0")

# Function to save Information
func save_value(section, key, value):
	_config.set_value(section, key, value)
	_config.save(_save_path2)

# Function to load Information
func load_value(section, key):
	return _config.get_value(section, key)
