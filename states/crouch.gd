class_name PlayerStateCrouch extends PlayerState


func init() -> void:
	pass 

func exit() -> void:
	player.animated_sprite.position.y -= 5.0 
	pass

func enter() -> void:
	player.animated_sprite.play("crouch")
	player.animated_sprite.position.y += 5.0
	pass

func handle_input(event: InputEvent) -> PlayerState:
	if event.is_action_pressed("crouch"):
		print("down")

	return next_state

func process(_delta: float) -> PlayerState:
	if player.direction.y == 0: 
		return idle

	return next_state

func physics_process(_delta: float) -> PlayerState:
	
	return next_state
