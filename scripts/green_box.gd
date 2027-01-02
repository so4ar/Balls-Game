extends Area2D

func _on_body_entered(body: Node2D) -> void:
	body.queue_free()
	EventBus.spawn_ball.emit(Global.green_multi)
	if Global.sfx:
		$AudioStreamPlayer2D.play()
