extends Node2D

var ball = preload("res://scenes/ball.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_pressed("Space"):
		var ballInstance = ball.instantiate()
		add_child(ballInstance)
		ballInstance.apply_central_force(position.direction_to(get_global_mouse_position()) * 50000)
		#ballInstance.apply_central_force(Vector2(randi_range(-30000,30000),randi_range(-30000,30000)))
