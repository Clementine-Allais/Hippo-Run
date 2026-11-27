extends Node2D
class_name AnimationController

@export var sprite: AnimatedSprite2D
@export var gui: Control

enum animationState {IDLE, HIT}

func _ready() -> void:
	gui = $"../CanvasLayer/GUI"
	if not gui:
		print("Pas de GUI connecte")

func updateAnimation(state: animationState):
	if gui:
		pass
	
	match state:
		animationState.IDLE:
			updateStateToIdle()
		animationState.HIT:
			updateStateToHit()

func updateStateToIdle():
	pass

func updateStateToHit():
	pass
