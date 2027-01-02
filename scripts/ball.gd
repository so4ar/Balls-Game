extends RigidBody2D

@onready var sprite = $Sprite
@onready var hitbox = $CollisionShape

func _ready() -> void:
	EventBus.change_balls_size.connect(on_change_balls_size)
	EventBus.die.connect(kill_ball)
	
	on_change_balls_size(Global.ball_size)
	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	EventBus.spawn_ball.emit(1)
	
func kill_ball() -> void:
	queue_free()


func on_change_balls_size(size: float):
	Global.ball_size = size
	sprite.queue_redraw()
	hitbox.shape.radius = size
	#print("Ball Size: ", Global.ball_size)


func _on_tree_entered() -> void:
	Global.balls_count += 1


func _on_tree_exiting() -> void:
	Global.balls_count -= 1
