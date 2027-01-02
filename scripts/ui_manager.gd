extends CanvasLayer

@onready var balls_count_lable = $BallCount
@onready var fps_lable = $FPS

func _ready() -> void:
	EventBus.toggle_pause.connect(on_toggle_pause)
	EventBus.toggle_command.connect(on_toggle_command)

func _process(_delta: float) -> void:
	balls_count_lable.text = str(Global.balls_count)
	fps_lable.text = str("FPS: ", Engine.get_frames_per_second())

# Wysyla sygnal pauzy jak kliknieto przycisk pauzy w UI	
func _on_pause_button_pressed() -> void:
	EventBus.toggle_pause.emit()

func on_toggle_pause() -> void:
	Global.paused = !Global.paused
	print("Pause: ", Global.paused)
	
	get_tree().paused = Global.paused
	$PauseButton.visible = !Global.paused
	$PauseMenu.visible = Global.paused

func on_toggle_command():
	$CommandLine.visible = !$CommandLine.visible
	Global.command_line = $CommandLine.visible
	
	if $CommandLine.visible:
		print("Command Line: Show")
		$CommandLine.clear()
		$CommandLine.grab_focus()
	else:
		print("Command Line: Hide")
