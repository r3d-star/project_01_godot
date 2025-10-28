class_name PlayerStateRun extends PlayerState

func init() -> void:
	pass 

func exit() -> void:
	pass

func enter() -> void:
	#print("enter ", name)
	player.animated_sprite.play("run")
	pass

func handle_input(event: InputEvent) -> PlayerState:
	if event.is_action_pressed("jump"):
		return jump
	elif event.is_action_pressed("crouch"):
		return crouch
	return next_state

func process(_delta: float) -> PlayerState:
	if player.direction.x == 0 and player.direction.y == 0:
		return idle
	return next_state

func physics_process(_delta: float) -> PlayerState:
	player.velocity.x = player.direction.x * player.speed
	if player.velocity.y >= 0 and player.is_on_floor() == false:
		return fall
	return next_state
