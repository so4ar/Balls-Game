extends CanvasLayer

func _ready() -> void:
	EventBus.toggle_pause.connect(on_toggle_pause)

# Wysyla sygnal pauzy jak kliknieto przycisk pauzy w UI	
func _on_pause_button_pressed() -> void:
	EventBus.toggle_pause.emit()

func on_toggle_pause() -> void:
	Global.paused = !Global.paused
	print("Pause: ", Global.paused)
	
	get_tree().paused = Global.paused
	$PauseButton.visible = !Global.paused
	$PauseMenu.visible = Global.paused
