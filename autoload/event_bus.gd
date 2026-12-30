extends Node

func _ready() -> void:
	process_mode = Node.ProcessMode.PROCESS_MODE_ALWAYS

signal spawn_ball(count: int)
signal toggle_pause()
