extends Area2D
class_name Hitbox

@onready var root: Node = owner
@export var attack: Attack

func _on_body_entered(body: Node2D) -> void:
	var entity_components: Components = body.get_node_or_null("Components")
	if not is_instance_valid(entity_components):
		push_error(body.name," doesn't have \"Components\" node!")
		return
		
	var entity_health: Health = entity_components.getComponent("Health")
	
	if is_instance_valid(entity_health):
		entity_health.get_damage(attack)
		print(body.name," get ", attack.attack_damage , " damages by: ", root.name, " (current: ", entity_health.health ,")")
