extends Node2D

@onready var message_label: Label = $Label # Adjust path if your label is placed elsewhere
@onready var main_button: Button = $VBoxContainer/Main
@onready var quit_button: Button = $VBoxContainer/Quit

func _ready() -> void:
	# 1. Set the dynamic difficulty loss text
	var mode_name: String = "Easy"
	if is_equal_approx(Global.dificulty, 0.85):
		mode_name = "Medium"
	elif is_equal_approx(Global.dificulty, 0.75):
		mode_name = "Hard"
	
	message_label.text = "You couldn't even win the " + mode_name + " mode!"

	# 2. Connect buttons safely via code
	if not main_button.pressed.is_connected(_on_main_pressed):
		main_button.pressed.connect(_on_main_pressed)
		
	if not quit_button.pressed.is_connected(_on_quit_pressed):
		quit_button.pressed.connect(_on_quit_pressed)

func _on_main_pressed() -> void:
	# Reset global stats so a new game starts fresh
	Global.lives = 5
	Global.minigames_done = 0
	
	# Switch music back to the standard game track
	Global.play_music(Global.game_audio)
	
	# Change to your main menu scene
	get_tree().change_scene_to_file("res://scenes/title_scene.tscn".tscn")

func _on_quit_pressed() -> void:
	# Quits the game application
	get_tree().quit()
