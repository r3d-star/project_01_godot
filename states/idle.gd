class_name PlayerStateIdle extends PlayerState


func init() -> void:
	pass 

func exit() -> void:
	pass

func enter() -> void:
	player.animated_sprite.play("idle")
	pass

func handle_input(event: InputEvent) -> PlayerState:
	if event.is_action_pressed("jump"):
		return jump
	elif event.is_action_pressed("crouch"):
		return crouch
	return next_state

func process(_delta: float) -> PlayerState:
	if player.direction.x != 0:
		return run
	elif not player.is_on_floor():
		return fall
	return next_state

func physics_process(_delta: float) -> PlayerState:
	player.velocity.x = 0
	if player.is_on_floor() == false:
		return fall
	return next_state
