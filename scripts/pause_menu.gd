extends Control


func _on_back_button_pressed() -> void:
	EventBus.toggle_pause.emit()
