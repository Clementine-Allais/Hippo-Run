extends CharacterBody2D
class_name Player

@export var movement_component: MovementComponent

# VARS
var front_direction : Vector2

func _physics_process(delta: float) -> void:
	var input_direction = Input.get_vector("left", "right", "up","down")
	
	movement_component.move_and_rotate(delta, input_direction)
	move_and_slide()
	
	
