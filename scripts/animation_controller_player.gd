extends AnimationController

var animatedSprite : AnimatedSprite2D
var guiState = guiAnimationState.DEFAULT

enum guiAnimationState {DEFAULT, HIT1, HIT2, HIT3}

func _ready() -> void:
	super()
	animatedSprite = gui.get_node_or_null("Control/AnimatedSprite2D")
	if not animatedSprite:
		print("Pas de AnimatedSprite connecte")

func updateStateToHit():
	print("Change sprite frame")
	
	# Set GUI
	match guiState:
		guiAnimationState.DEFAULT:
			animatedSprite.animation = "hit1"
			guiState = guiAnimationState.HIT1
		guiAnimationState.HIT1:
			animatedSprite.animation = "hit2"
			guiState = guiAnimationState.HIT2
		guiAnimationState.HIT2:
			animatedSprite.animation = "hit3"
			guiState = guiAnimationState.HIT3
		guiAnimationState.HIT3:
			pass
