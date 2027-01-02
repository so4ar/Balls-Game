extends Node

func _ready() -> void:
	process_mode = Node.ProcessMode.PROCESS_MODE_ALWAYS

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("CommandLine"):
		EventBus.toggle_command.emit()

# Pod tym cały input ktory ma byc ignorowany podczas wpisywania komend
	if Global.command_line:
		return
	
	if Input.is_action_just_pressed("Pause"):
		EventBus.toggle_pause.emit()

	if Input.is_action_just_pressed("Clear"):
		EventBus.die.emit()

	# Pod tym caly input ktory ma byc ignorowany podczas pauzy
	if Global.paused:
		return
	
	if Global.space_hold:
		if Input.is_action_pressed("Space"):
			EventBus.spawn_ball.emit(1)
	else:
		if Input.is_action_just_pressed("Space"):
			EventBus.spawn_ball.emit(1)
	
