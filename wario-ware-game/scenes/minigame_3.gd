extends Node2D

@onready var tubes :PackedScene = preload("res://scenes/Tubes.tscn")
@onready var themed_timer: Node2D = $ThemedTimer 
var timer_end = false # boolean stating whether the timer ended

func _ready() -> void:
	await themed_timer.Timer(10.0 + 5 / Global.dificulty) # accessing the function from the timer node
	timer_end = true # timer ran out of time

func _process(_delta: float) -> void: 
	if timer_end:
		# Check if the player won (completed 3 or more minigames)
		if Global.minigames_done >= 3:
			Global.play_music(Global.winner_audio)
			get_tree().call_deferred("change_scene_to_file", "res://scenes/winner_screen.tscn") 
		else:
			get_tree().call_deferred("change_scene_to_file", "res://scenes/timer_screen.tscn")
	


func _on_tubes_hit_tube() -> void:
	Global.lives -= 1
	Global.minigames_done -= 1
	
	# Only switch to the timer screen if the player still has lives left!
	if Global.lives > 0:
		get_tree().call_deferred("change_scene_to_file", "res://scenes/timer_screen.tscn")


func _on_timer_timeout() -> void:
	var tubesInstance = tubes.instantiate()
	tubesInstance.position.x = 1152
	tubesInstance.position.y = randi_range(100, 550)
	tubesInstance.hit_tube.connect(_on_tubes_hit_tube)
	add_child(tubesInstance)
	$Timer.start()
	


func _on_area_2d_body_entered(_body: Node2D) -> void:
	_on_tubes_hit_tube()
