extends Node

func _ready() -> void:
	EventBus.toggle_pause.connect(on_toggle_pause)
	
func on_toggle_pause() -> void:
	Global.paused = !Global.paused
	print("Pause: ", Global.paused)
	get_tree().paused = Global.paused
