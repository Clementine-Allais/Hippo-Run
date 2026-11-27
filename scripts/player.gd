extends CharacterBody2D
class_name player

# EXPORTS VARS
@export_range(1000, 10000, 10) var MOVE_SPEED = 8000
@export_range(0, 360, 5) var ROTATION_SPEED = 180
@export_range(0, 5, 0.1) var STOP_SPEED = 2

# VARS
var direction : Vector2
var front_direction : Vector2

func _physics_process(delta: float) -> void:
	direction = Input.get_vector("left", "right", "up","down")
	front_direction = Vector2(cos(rotation), sin(rotation))
	
	movement_and_rotation(delta)
	move_and_slide()
	
	

func movement_and_rotation(delta: float):
	# Movement
	if direction.y < 0:
		velocity = front_direction * delta * MOVE_SPEED
	else :
		velocity /= 1 + (delta * STOP_SPEED)
	
	# Rotation
	if direction.x > 0:
		rotation_degrees += ROTATION_SPEED * delta
	if direction.x < 0:
		rotation_degrees -= ROTATION_SPEED * delta
