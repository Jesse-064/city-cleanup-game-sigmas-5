extends Control

var fullscreen: bool = false
var mouse_sensitivity: float = 0.1

signal mouse_sensitivity_update(mouse_sensitivity: float)

func _ready() -> void:
	# Connect buttons
	$VBoxContainer/HBoxContainer2/Button.connect("pressed", Callable(self, "_on_fullscreen_button_pressed"))
	$VBoxContainer/Button.connect("pressed", Callable(self, "_on_main_menu_button_pressed"))
	$VBoxContainer/Button2.connect("pressed", Callable(self, "_on_escape_menu_button_pressed"))
	$VBoxContainer/Button3.connect("pressed", Callable(self, "_on_death_screen_button_pressed"))

	# Connect slider
	$VBoxContainer/HBoxContainer/HSlider.connect("value_changed", Callable(self, "_on_slider_value_changed"))
	$VBoxContainer/HBoxContainer/HSlider.min_value = 0.1
	$VBoxContainer/HBoxContainer/HSlider.max_value = 1.0
	$VBoxContainer/HBoxContainer/HSlider.step = 0.1
	$VBoxContainer/HBoxContainer/HSlider.value = mouse_sensitivity

	update_button_text()

# Fullscreen toggle
func _on_fullscreen_button_pressed() -> void:
	fullscreen = !fullscreen
	var mode := DisplayServer.window_get_mode()
	var is_window: bool = mode != DisplayServer.WINDOW_MODE_FULLSCREEN
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if is_window else DisplayServer.WINDOW_MODE_WINDOWED)
	update_button_text()
	print("Fullscreen:", fullscreen)

# Mouse sensitivity slider
func _on_slider_value_changed(value: float) -> void:
	mouse_sensitivity = value
	print("Mouse Sensitivity:", mouse_sensitivity)
	emit_signal("mouse_sensitivity_update", mouse_sensitivity)

# Buttons
func _on_main_menu_button_pressed() -> void:
	print("Main menu")
	SceneTracker.change_scene("res://scenes/ui/main_menu.tscn")

func _on_death_screen_button_pressed() -> void:
	print("Death Screen")
	SceneTracker.change_scene("res://scenes/ui/death_screen.tscn")

func _on_escape_menu_button_pressed() -> void:
	print("Escape menu")
	var menu_scene = preload("res://scenes/ui/escape_menu.tscn").instantiate()

	# Safe previous_scene assignment
	var current_scene_path: String = ""
	if get_tree().current_scene.has_meta("scene_path"):
		current_scene_path = get_tree().current_scene.get_meta("scene_path")
	else:
		# Fallback: manually set the path to the scene you know is currently running
		current_scene_path = "res://scenes/options.tscn"  # <-- update this to your current scene path

	menu_scene.previous_scene = current_scene_path
	add_child(menu_scene)

# Update fullscreen button text
func update_button_text() -> void:
	$VBoxContainer/HBoxContainer2/Button.text = "Enter Fullscreen" if not fullscreen else "Exit Fullscreen"
