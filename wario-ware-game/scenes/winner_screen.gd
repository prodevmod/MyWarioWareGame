extends Node2D

@onready var message_label: Label = $VBoxContainer/Label # Adjust path if your label is placed elsewhere
@onready var main_button: Button = $VBoxContainer/Main
@onready var quit_button: Button = $VBoxContainer/Quit

func _ready() -> void:
	# 1. Set the dynamic difficulty text
	var mode_name: String = "Easy"
	if is_equal_approx(Global.dificulty, 0.85):
		mode_name = "Medium"
	elif is_equal_approx(Global.dificulty, 0.75):
		mode_name = "Hard"
	
	message_label.text = "You completed the " + mode_name + " mode!"

	# 2. Connect buttons safely via code
	if not main_button.pressed.is_connected(_on_main_pressed):
		main_button.pressed.connect(_on_main_pressed)
		
	if not quit_button.pressed.is_connected(_on_quit_pressed):
		quit_button.pressed.connect(_on_quit_pressed)

func _on_main_pressed() -> void:
	# Reset global stats for a fresh playthrough
	Global.lives = 5
	Global.minigames_done = 0
	
	# Switch music back to the standard game track
	Global.play_music(Global.game_audio)
	
	# Return to main menu
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
