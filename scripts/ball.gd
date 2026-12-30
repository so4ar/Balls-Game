extends RigidBody2D

func _ready() -> void:
	EventBus.change_balls_size.connect(set_size)
	sync_stats_with_global()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

# Ustawia rozmiar kulki na taki jaki jest ustawiony globalnie
func sync_stats_with_global():
	set_size(Vector2(Global.ball_size,Global.ball_size))

func set_size(size: Vector2):
	$Sprite.scale = size
	$CollisionShape.scale = size
