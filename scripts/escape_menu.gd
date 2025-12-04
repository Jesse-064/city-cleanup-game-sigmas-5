extends Control

signal switch_to_death_screen

func _ready() -> void:
	# Connect the button's "pressed" signal to the handler
	#$VBoxContainer/Button.connect("pressed", Callable(self, "_on_main_menu_button_pressed"))
	$VBoxContainer/Button.connect("pressed", Callable(self, "_on_options_button_pressed"))
	$VBoxContainer/Button2.connect("pressed", Callable(self, "_test"))

func _test() -> void:
	print("DIE")
	emit_signal("switch_to_death_screen")

func _on_options_button_pressed() -> void:
	print("Options")
	SceneTracker.change_scene("res://scenes/ui/options.tscn")

func _on_main_menu_button_pressed() -> void:
	print("To Main Menu")
	SceneTracker.change_scene("res://scenes/ui/main_menu.tscn")
