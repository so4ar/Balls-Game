extends Node2D

var ball = preload("res://scenes/ball.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.spawn_ball.connect(spawn)

func spawn(count : int) -> void:
	for i in count:
		var ballInstance = ball.instantiate()
		ballInstance.apply_central_force(position.direction_to(get_global_mouse_position()) * 50000)
		add_child.call_deferred(ballInstance)
		#ballInstance.apply_central_force(Vector2(randi_range(-30000,30000),randi_range(-30000,30000)))
