extends Node
class_name Health

@export var health : int

func get_damage(damage: Attack):
	health -= damage.attack_damage
	# print(get_parent().name, " health: ", health)
	
	if health <= 0:
		owner.queue_free() 
