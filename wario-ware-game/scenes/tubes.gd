extends Node2D

var speed : float = 250
signal hit_tube

func _physics_process(delta: float) -> void:
	position.x -= speed * delta


func _on_area_2d_body_entered(_body: Node2D) -> void:
	emit_signal("hit_tube")
