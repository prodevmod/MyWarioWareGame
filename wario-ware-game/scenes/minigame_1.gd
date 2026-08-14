extends Node2D

@onready var themed_timer: Node2D = $ThemedTimer
var battery_collected = 0 # keeping track of battery collected
var timer_end = false # boolean stating whether the timer ended

func _ready() -> void:
	await themed_timer.Timer(10.0 * Global.dificulty) # accessing the function from the timer node
	timer_end = true # timer ran out of time

func _process(_delta: float) -> void:
	if battery_collected == 3:
		if Global.minigames_done >= 3:
			get_tree().change_scene_to_file("res://scenes/done_screen.tscn") 
		else:
			get_tree().change_scene_to_file("res://scenes/timer_screen.tscn") 
	
	if timer_end:
		Global.minigames_done -= 1
		Global.lives -= 1
		get_tree().change_scene_to_file("res://scenes/timer_screen.tscn") 

func battery_collect() -> void: 
	battery_collected = battery_collected + 1
	return

func _on_battery_1_battery_collected() -> void:
	battery_collect()

func _on_battery_2_battery_collected() -> void:
	battery_collect()

func _on_battery_3_battery_collected() -> void:
	battery_collect()
