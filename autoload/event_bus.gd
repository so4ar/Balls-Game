extends Node

func _ready() -> void:
	process_mode = Node.ProcessMode.PROCESS_MODE_ALWAYS

signal spawn_ball(count: int)
signal toggle_pause()

signal change_balls_size(size: Vector2)
signal die()
signal ball_redraw()
