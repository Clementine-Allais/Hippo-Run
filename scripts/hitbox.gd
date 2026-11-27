extends Area2D
class_name Hitbox

var parent : Node2D

func _ready() -> void:
	parent = get_parent()

func _on_body_entered(body: Node2D) -> void:
	if body is not player:
		return
	
	var player_health: Health = body.get_node_or_null("Health")
	var player_attack: Attack = body.get_node_or_null("Attack")
	if not (player_health or player_attack):
		push_error(body.name," doesn't have Health or Attack node!")
		return

	# Player Attack
	var entity_health: Health = parent.get_node_or_null("Health")
	if entity_health:
		entity_health.get_damage(player_attack)
		# print(parent.name," get ", player_attack.attack_damage , " damages by: ", body.name, " (current: ", entity_health.health ,")")
	else:
		print(parent.name," doesn't have Health node!")
		
	# Entity Attack
	var entity_attack: Attack = parent.get_node_or_null("Attack")
	if entity_attack:
		player_health.get_damage(entity_attack)
		# print(body.name," get ", entity_attack.attack_damage , " damages by: ", parent.name, " (current: ", player_health.health ,")")
	else:
		print(parent.name," doesn't have Attack node!")
