extends Node

func _ready() -> void:
	process_mode = Node.ProcessMode.PROCESS_MODE_ALWAYS

# Info
var balls_count: int = 0

# Game Options
var paused: bool = false
var command_line: bool = false
var space_hold: bool = false # Spam spawn
var green_multi: int = 2
var mouse_aim: bool = false
var lunch_force: int = 70000
var sfx: bool = true

# Ball Options
var ball_size: float = 4.0
var bounce: float = 1
var multi_color: bool = true
var default_color: Color = "red"
var ball_material = preload("res://materials/ball_material.tres")
