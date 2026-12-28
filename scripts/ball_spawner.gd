extends Node2D

@export var lunch_force = 7
var ball = preload("res://scenes/ball.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.spawn_ball.connect(spawn)

func spawn(count : int) -> void:
	for i in count:
		var ballInstance = ball.instantiate()
		#ballInstance.apply_central_force(position.direction_to(get_global_mouse_position()) * 50000)
		#ballInstance.apply_central_force(Vector2(randi_range(-60000,60000),randi_range(-60000,60000)))
		ballInstance.apply_central_force(Vector2.from_angle(randf_range(0.0, TAU))*lunch_force*10000)
		add_child.call_deferred(ballInstance)
