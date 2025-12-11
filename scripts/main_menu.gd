extends Control

@onready var options = $Options
@onready var main_menu = $VBoxContainer

func _ready() -> void:
	# Connect the button's "pressed" signal to the handler
	$VBoxContainer/Button.connect("pressed", Callable(self, "_on_start_button_pressed"))
	$VBoxContainer/Button2.connect("pressed", Callable(self, "_on_options_button_pressed"))
	$VBoxContainer/Button3.connect("pressed", Callable(self, "_on_escape_button_pressed"))
	self.set_meta("scene_path", "res://scenes/ui/options.tscn")  # update for this scene

func _on_options_button_pressed() -> void:
	options.visible = true
	main_menu.visible = false

func _on_start_button_pressed() -> void:
	print("Start Game")
	SceneTracker.change_scene("res://scenes/main.tscn")

func _on_escape_button_pressed() -> void:
	print("Quit Game")
	get_tree().quit()

func _on_options_switch_back() -> void:
	options.visible = false
	main_menu.visible = true
