extends Control

func _ready() -> void:
	# Connect the button's "pressed" signal to the handler
	$VBoxContainer/Button.connect("pressed", Callable(self, "_on_main_menu_button_pressed"))
	$VBoxContainer/Button2.connect("pressed", Callable(self, "_on_options_button_pressed"))

func _on_options_button_pressed() -> void:
	print("Options")
	SceneTracker.change_scene("res://scenes/ui/options.tscn")

func _on_main_menu_button_pressed() -> void:
	print("Escape")
	SceneTracker.change_scene("res://scenes/ui/main_menu.tscn")
