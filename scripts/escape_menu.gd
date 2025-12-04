extends Control

signal switch_to_death_screen
signal switch_to_options

func _ready() -> void:
	# Connect the button's "pressed" signal to the handler
	$VBoxContainer/Button.connect("pressed", Callable(self, "_on_options_button_pressed"))
	$VBoxContainer/Button2.connect("pressed", Callable(self, "_on_main_menu_button_pressed"))
	$VBoxContainer/Button3.connect("pressed", Callable(self, "_on_death_screen_button_pressed"))

func _on_options_button_pressed() -> void:
	print("Options")
	emit_signal("switch_to_options")
	#SceneTracker.change_scene("res://scenes/ui/options.tscn")

func _on_main_menu_button_pressed() -> void:
	print("To Main Menu")
	SceneTracker.change_scene("res://scenes/ui/main_menu.tscn")

func _on_death_screen_button_pressed() -> void:
	print("Death Screen")
	emit_signal("switch_to_death_screen")
