extends Control

@onready var mode_button: Button = $VBoxContainer/ModeButton
@onready var music_button: Button = $VBoxContainer/MusicButton

func _ready() -> void:
	# Initialize both texts when opening the menu
	update_mode_text()
	update_music_text()
func _on_mode_button_pressed() -> void:
	if is_equal_approx(Global.dificulty, 1.0):
		Global.dificulty = 0.85
	elif is_equal_approx(Global.dificulty, 0.85):
		Global.dificulty = 0.75
	else:
		Global.dificulty = 1.0
		
	update_mode_text() # Only updates mode

func _on_music_button_pressed() -> void:
	Global.music_enabled = !Global.music_enabled
	update_music_text() # Only updates music

func update_mode_text() -> void:
	if is_equal_approx(Global.dificulty, 1.0):
		mode_button.text = "Mode: Easy"
	elif is_equal_approx(Global.dificulty, 0.85):
		mode_button.text = "Mode: Medium"
	else:
		mode_button.text = "Mode: Hard"

func update_music_text() -> void:
	if Global.music_enabled:
		music_button.text = "Music: On"
	else:
		music_button.text = "Music: Off"


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/title_scene.tscn")
