extends Control

func _ready() -> void:
	# Connect the button's "pressed" signal to the handler
	$VBoxContainer/Button.connect("pressed", Callable(self, "_on_start_button_pressed"))
	$VBoxContainer/Button2.connect("pressed", Callable(self, "_on_options_button_pressed"))
	$VBoxContainer/Button3.connect("pressed", Callable(self, "_on_escape_button_pressed"))
	self.set_meta("scene_path", "res://scenes/ui/options.tscn")  # update for this scene

func _on_options_button_pressed() -> void:
	print("Options")
	SceneTracker.change_scene("res://scenes/ui/options.tscn")

func _on_start_button_pressed() -> void:
	print("Start Game")
	SceneTracker.change_scene("res://scenes/main.tscn")

func _on_escape_button_pressed() -> void:
	print("Quit Game")
	get_tree().quit()
