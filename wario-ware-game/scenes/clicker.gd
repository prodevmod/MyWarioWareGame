extends TextureButton

@onready var parent = $".." # Points to your Main Node2D script

func _ready() -> void:
	# Automatically connects the click signal via code (no editor setup needed!)
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	# 1. Disable and hide immediately so it cannot be clicked again
	self.disabled = true
	self.visible = false
	
	# 2. Tell the main script a button was successfully clicked
	if parent and parent.has_method("register_button_press"):
		parent.register_button_press()
