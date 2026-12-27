extends CharacterBody2D

const BOOS_POWER = 35
var speed = 0
@export var fricton = BOOS_POWER * 0.018

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Space"):
		look_at(get_global_mouse_position())
		
		speed = BOOS_POWER
		velocity = transform.x * speed

func _physics_process(delta: float) -> void:
	print(speed)
	if speed > fricton:
		speed -= fricton
	else:
		speed = 0

	var collision_info = move_and_collide(velocity * speed * delta)
	if collision_info:
		velocity = velocity.bounce(collision_info.get_normal()) + collision_info.get_collider_velocity()
