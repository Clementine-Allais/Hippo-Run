extends Node
class_name MovementComponent

@export var body: CharacterBody2D

# EXPORTS VARS
@export_range(10, 1000, 1) var MOVE_SPEED = 80
@export_range(0, 360, 5) var ROTATION_SPEED = 180
@export_range(0, 5, 0.1) var STOP_SPEED = 2.0

func move_and_rotate(delta: float, direction: Vector2):
	var front_direction = Vector2(cos(body.rotation), sin(body.rotation))

	if direction.y < 0:
		body.velocity = front_direction * MOVE_SPEED
	else :
		body.velocity /= 1 + (delta * STOP_SPEED)

	if direction.x > 0:
		body.rotation_degrees += ROTATION_SPEED * delta
	if direction.x < 0:
		body.rotation_degrees -= ROTATION_SPEED * delta
