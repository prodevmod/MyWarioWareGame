extends Node2D

@onready var themed_timer: Node2D = $ThemedTimer

var buttons_pressed := 0
var is_game_over := false

func _ready() -> void:
	await themed_timer.Timer(7.0 * Global.dificulty)
	if not is_game_over:
		_on_timer_end()

func _on_timer_end() -> void:
	is_game_over = true
	Global.lives -= 1
	Global.minigames_done -= 1
	get_tree().change_scene_to_file("res://scenes/timer_screen.tscn")

# This is called automatically by each button when clicked
func register_button_press() -> void:
	if is_game_over: 
		return
		
	buttons_pressed += 1
	
	if buttons_pressed == 4:
		is_game_over = true
		if Global.minigames_done >= 3:
			get_tree().change_scene_to_file("res://scenes/done_screen.tscn")
		else:
			get_tree().change_scene_to_file("res://scenes/timer_screen.tscn")
