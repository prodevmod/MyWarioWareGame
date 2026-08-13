extends Node2D

@onready var player: CharacterBody2D = $"../Player" # grabs the parent node
@onready var self_area = $Area2D
@onready var player_area = $"../Player/Area2D"
@onready var animation_player: AnimationPlayer = $animation # references the AnimationPlayer child

# Signal for collection
signal battery_collected

func _ready() -> void:
	# Checks the name of the current node and plays its specific animation
	match name:
		"Battery1":
			animation_player.play("floating")
		"Battery2":
			animation_player.play("floating2")
		"Battery3":
			animation_player.play("floating3")

func _process(_delta: float) -> void:
	if player_area.overlaps_area(self_area): # checks if overlapping
		if self.visible:
			emit_signal("battery_collected") # signal broadcast
			self.hide() # removed from player sight; collected
