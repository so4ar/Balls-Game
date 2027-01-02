extends LineEdit


func _on_text_submitted(new_text: String) -> void:
	var command = new_text.to_lower().split(" ", false)
	
	# One word commands
	match command[0]:
		"clear":
			EventBus.die.emit()
		"quit", "exit":
			get_tree().quit()
		"pause":
			EventBus.toggle_pause.emit()

	# One word and float
	if command.size() >= 2 and command[1].is_valid_float():
		var value: float = command[1].to_float()
		match command[0]:
			"change_balls_size", "size":
				EventBus.change_balls_size.emit(value)
			"bounce":
				Global.bounce = value
				Global.ball_material.bounce = value
			"mouse_aim", "aim":
				Global.mouse_aim = bool(value)
			"space_hold", "hold":
				Global.space_hold = bool(value)
			"spawn_ball", "spawn":
				EventBus.spawn_ball.emit(int(value))
			"sfx":
				Global.sfx = bool(value)
			"green_multi", "multi":
				Global.green_multi = int(value)
			"lunch_force", "force":
				Global.lunch_force = int(value)
			"multi_color", "color":
				Global.multi_color = bool(value)
	
	print("Command Line: ", new_text)
	EventBus.toggle_command.emit()
