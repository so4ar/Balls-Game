extends Button

signal button_toggled(state: bool)

var state: bool

func _ready() -> void:
	# Start state
	state = Global.space_hold

func _on_pressed() -> void:
	state = !state
	update_button()
	button_toggled.emit(state)
	
func update_button() -> void:
	if state:
		text = "X"
	else:
		text = ""
