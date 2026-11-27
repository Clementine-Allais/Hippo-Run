extends Node
class_name Health

@export var health : int

var animationController : AnimationController

func _ready() -> void:
	animationController = get_parent().get_node_or_null("AnimationController")
	print(animationController)
	
func get_damage(damage: Attack):
	health -= damage.attack_damage
	# print(get_parent().name, " health: ", health)
	
	if animationController:
		animationController.updateAnimation(AnimationController.animationState.HIT)
	
	if health <= 0:
		get_parent().queue_free() 
