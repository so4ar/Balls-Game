extends Node

func _ready() -> void:
	process_mode = Node.ProcessMode.PROCESS_MODE_ALWAYS

var paused = false

var ball_size: float = 1
