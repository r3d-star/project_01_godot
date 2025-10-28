class_name PlayerStateFall extends PlayerState

@export var coyote_time : float = .13
@export var jump_buffer_time : float = .125
@export var fall_gravity_multiplier : float = 1.165

var coyote_timer : float = 0
var jump_buffer_timer : float = 0

func init() -> void:
	pass 

func exit() -> void:
	
	pass

func enter() -> void:
	player.animated_sprite.play("fall")
	player.gravity_multiplier = fall_gravity_multiplier
	
	if player.previous_state != jump:
		coyote_timer = coyote_time
		return
	pass

func handle_input(event: InputEvent) -> PlayerState:
	if event.is_action_pressed("jump"):
		jump_buffer_timer = jump_buffer_time
		
		if coyote_timer > 0:
			coyote_timer = 0
			return jump
	return next_state

func process(_delta: float) -> PlayerState:
	if jump_buffer_timer > 0:
		jump_buffer_timer -= _delta
	coyote_timer -= _delta
	return next_state

func physics_process(_delta: float) -> PlayerState:
	
	if player.is_on_floor():
		player.add_jump_indicator(Color.RED)
		
		if jump_buffer_timer > 0:
			jump_buffer_timer = 0
			print("jump buffer")
			return jump
		
		return idle
	
	player.velocity.x = player.direction.x * player.speed
	return next_state
