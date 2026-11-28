extends Area2D
class_name HurtBox

@onready var root: Node = owner
@export var health: Health

func _on_body_entered(body: Node2D) -> void:
	var entity_components: Components = body.get_node_or_null("Components")
	if not is_instance_valid(entity_components):
		push_error(body.name," doesn't have \"Components\" node!")
		return
		
	var entity_attack: Attack = entity_components.getComponent("Attack")

	if is_instance_valid(entity_attack):
		health.get_damage(entity_attack)
		print(root.name," get ", entity_attack.attack_damage , " damages by: ", body.name, " (current: ", health.health ,")")
