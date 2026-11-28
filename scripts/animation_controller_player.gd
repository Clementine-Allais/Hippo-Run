extends AnimationController

@onready var player: Player = owner

var gui_animatedSprite : AnimatedSprite2D
var guiState = guiAnimationState.DEFAULT

enum guiAnimationState {DEFAULT, HIT1, HIT2, HIT3}

func _process(delta: float) -> void:
	print("anim: ", animationPlayer.current_animation, " | pos: ", animationPlayer.current_animation_position, " | playing: ", animationPlayer.is_playing())
	if player.velocity.length() > 5.0:
		_play_if_not_playing("Hippo_walk")
	else:
		_play_if_not_playing("Hippo_idle")
	
func _play_if_not_playing(anim_name: String) -> void:
	if animationPlayer.current_animation != anim_name:
		animationPlayer.play(anim_name)
		
func updateStateToHit():
	print("Change sprite frame")
	
	# Set GUI
	match guiState:
		guiAnimationState.DEFAULT:
			gui_animatedSprite.animation = "hit1"
			guiState = guiAnimationState.HIT1
		guiAnimationState.HIT1:
			gui_animatedSprite.animation = "hit2"
			guiState = guiAnimationState.HIT2
		guiAnimationState.HIT2:
			gui_animatedSprite.animation = "hit3"
			guiState = guiAnimationState.HIT3
		guiAnimationState.HIT3:
			pass
