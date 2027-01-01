extends Node2D

var color: Color = Global.default_color

func _ready() -> void:
	EventBus.ball_redraw.connect(queue_redraw)

func _draw() -> void:
	if Global.multi_color:
		color = Color.from_hsv(randf(),1,1)
	draw_circle(Vector2(0, 0), Global.ball_size, color)
