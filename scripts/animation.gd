extends Node2D
class_name AnimationController

@export var animationPlayer: AnimationPlayer
@export var gui: Control

enum animationState {IDLE, HIT}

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
