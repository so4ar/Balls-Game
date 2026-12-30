extends Node

func _ready() -> void:
	process_mode = Node.ProcessMode.PROCESS_MODE_ALWAYS

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Pause"):
		EventBus.toggle_pause.emit()
	
	# Pod tym caly input ktory ma byc ignorowany podczas pauzy
	elif Global.paused:
		return
	
	elif Input.is_action_just_pressed("Space"):
		EventBus.spawn_ball.emit(1)
	
