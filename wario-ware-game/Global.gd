extends Node

var dificulty: float = 1.0 

# Music toggle state
var music_enabled: bool = true:
	set(value):
		music_enabled = value
		apply_music_state()

var minigames_done: int = 0:
	set(value):
		minigames_done = value
		if minigames_done >= 4:
			play_music(winner_audio)
			get_tree().call_deferred("change_scene_to_file", "res://scenes/winner_screen.tscn")

var lives: int = 5:
	set(value):
		lives = value
		if lives <= 0:
			play_music(game_over_audio)
			get_tree().call_deferred("change_scene_to_file", "res://scenes/game_over.tscn")

# Audio Player and Tracks
var music_player: AudioStreamPlayer
var game_audio = preload("res://assets/game_music.ogg")     
var winner_audio = preload("res://assets/winner_music.ogg")  
var game_over_audio = preload("res://assets/game_over.ogg")   

func _ready() -> void:
	# Create and configure the global music player
	music_player = AudioStreamPlayer.new()
	add_child(music_player)
	
	# Connect the finished signal so it loops automatically
	music_player.finished.connect(_on_music_finished)
	
	# Start playing the main game loop music on launch
	play_music(game_audio)

func _on_music_finished() -> void:
	# If music is allowed to play and a stream is loaded, replay it
	if music_enabled and music_player.stream:
		music_player.play()

func play_music(stream: AudioStream) -> void:
	music_player.stream = stream
	if music_enabled:
		music_player.play()

func apply_music_state() -> void:
	if music_enabled:
		if not music_player.playing:
			music_player.play()
	else:
		music_player.stop()
