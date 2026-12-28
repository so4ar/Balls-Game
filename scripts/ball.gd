extends RigidBody2D

#func _ready() -> void:
#	contact_monitor = true
#	max_contacts_reported = 1

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

#func _on_body_entered(body: Node) -> void:
	#$AudioStreamPlayer2D.play()
	#print("Kontakt")
