extends RigidBody2D

@onready var sprite = $Sprite
@onready var hitbox = $CollisionShape

func _ready() -> void:
	EventBus.change_balls_size.connect(on_change_balls_size)
	EventBus.die.connect(kill_ball)
	
	sync_stats_with_global()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	
func kill_ball() -> void:
	queue_free()

# Ustawia rozmiar kulki na taki jaki jest ustawiony globalnie
func sync_stats_with_global():
	on_change_balls_size()

func on_change_balls_size():
	sprite.queue_redraw()
	hitbox.shape.radius = Global.ball_size


func _on_tree_entered() -> void:
	Global.balls_count += 1


func _on_tree_exiting() -> void:
	Global.balls_count -= 1
