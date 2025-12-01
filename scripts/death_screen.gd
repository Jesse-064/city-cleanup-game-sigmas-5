extends Control

func _ready() -> void:
	# Connect the button's "pressed" signal to the handler
	$VBoxContainer/Button.connect("pressed", Callable(self, "_on_restart_button_pressed"))
	$VBoxContainer/Button2.connect("pressed", Callable(self, "_on_quit_game_button_pressed"))

func _on_quit_game_button_pressed() -> void:
	print("Quit Game")
	get_tree().quit()

func _on_restart_button_pressed() -> void:
	print("Restart")
	SceneTracker.change_scene("res://scenes/main.tscn")
