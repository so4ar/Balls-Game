extends Control

var ball_material = preload("res://materials/ball_material.tres")

@onready var ball_size_UI = $GridContainer/BallsSize
@onready var bounce_UI = $GridContainer/Bounce
@onready var spawn_multi_UI = $GridContainer/SpawnMulti

func _ready() -> void:
	EventBus.toggle_pause.connect(sync_menu_with_global)
	sync_menu_with_global()

func sync_menu_with_global():
	ball_size_UI.set_value_no_signal(Global.ball_size)
	bounce_UI.set_value_no_signal(Global.bounce)
	spawn_multi_UI.set_value_no_signal(Global.green_multi)

func _on_back_button_pressed() -> void:
	EventBus.toggle_pause.emit()

func _on_balls_size_value_changed(value: float) -> void:
	EventBus.change_balls_size.emit(value)

func _on_bounce_value_changed(value: float) -> void:
	Global.bounce = value
	ball_material.bounce = value
	print("Ball Bounce: ", Global.bounce)

func _on_fake_toggle_button_button_toggled(state: bool) -> void:
	Global.space_hold = state
	print("Space Hold: ", Global.space_hold)

func _on_kill_balls_button_pressed() -> void:
	EventBus.die.emit()

func _on_spawn_multi_value_changed(value: float) -> void:
	Global.green_multi = int(value)
	print("Spawn Multi: ", Global.green_multi)

func _on_mouse_aim_fake_toggle_button_button_toggled(state: bool) -> void:
	Global.mouse_aim = state
	print("Mouse Aim: ", Global.mouse_aim)
