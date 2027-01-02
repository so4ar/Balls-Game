extends LineEdit


func _on_text_submitted(new_text: String) -> void:
	var command = new_text.to_lower().split(" ", false)
	
	# One word commands
	match command[0]:
		"clear":
			EventBus.die.emit()
		"quit", "exit":
			get_tree().quit()

	if command.size() >= 2 and command[1].is_valid_float():
		match command[0]:
			"size":
				EventBus.change_balls_size.emit(command[1].to_float())
		 
	print("Command Line: ", command[0])
	EventBus.toggle_command.emit()
