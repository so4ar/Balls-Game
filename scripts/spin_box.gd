extends StaticBody2D

@export var spin_speed = 250

func _process(delta: float) -> void:
	rotate(deg_to_rad(spin_speed*delta))
