extends Control

@onready var ball_size_UI = $Items/BallsSizeContainer/BallsSize

func _ready() -> void:
	ball_size_UI.set_value_no_signal(Global.ball_size)

func _on_back_button_pressed() -> void:
	EventBus.toggle_pause.emit()

func _on_balls_size_value_changed(value: float) -> void:
	Global.ball_size = value
	EventBus.change_balls_size.emit(Vector2(value,value))
	print("Ball Size: ", Global.ball_size)
