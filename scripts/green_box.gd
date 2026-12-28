extends Area2D
@export var green_multi = 2
func _on_body_entered(body: Node2D) -> void:
	body.queue_free()
	EventBus.spawn_ball.emit(green_multi)
	$AudioStreamPlayer2D.play()
