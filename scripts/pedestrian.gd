extends AnimatableBody2D

var SPEED = 10
var direction = 1

@onready var ray_castleft: RayCast2D = $RayCastleft
@onready var ray_castright: RayCast2D = $RayCastright
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _process(delta):
	if ray_castright.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	if ray_castleft.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
	position.x += direction * SPEED * delta

func touchByPlayer():
	print("Touché")
	
#func collision(delta):
	# if player.is_colliding():
		# si collision avec le player le piéton part en courant
		# var SPEED = 100
		# direction = get_direction().player + 90
		# position = SPEED * delta * direction
