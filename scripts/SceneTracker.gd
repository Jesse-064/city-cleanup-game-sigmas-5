extends Node
# This script must be added as an autoload in Project Settings

# Stores the path of the last scene
var last_scene_path: String = ""

# Update the last scene path
func set_last_scene(path: String) -> void:
	last_scene_path = path

# Retrieve the last scene path
func get_last_scene() -> String:
	return last_scene_path

# Change scenes safely and track them
func change_scene(scene_path: String) -> void:
	# Load the new scene
	get_tree().change_scene_to_file(scene_path)
