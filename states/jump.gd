class_name PlayerStateJump extends PlayerState


func init() -> void:
	pass 

func exit() -> void:
	player.add_jump_indicator(Color.YELLOW)
	pass

func enter() -> void:
	#print("enter jump state")
	player.add_jump_indicator(Color.BLUE)
	player.animated_sprite.play("jump")
	player.velocity.y = player.jump_velocity
	pass

func handle_input(event: InputEvent) -> PlayerState:
	#print("jump handle_input")
	if event.is_action_released("jump"):
		player.velocity.y *= 0.5
		return fall
	return next_state

func process(_delta: float) -> PlayerState:
	if player.direction.y == 0 and player.is_on_floor():
		print("is on floor ? ", player.is_on_floor())
		return idle
	
	return next_state

func physics_process(_delta: float) -> PlayerState:
	
	if player.velocity.y >= 0:
		return fall
	
	
	player.velocity.x = player.direction.x * player.speed
	return next_state


# check hit_box error when landing
