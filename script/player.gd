class_name Player extends CharacterBody2D
# State Machine Management
@onready var state_label :Label = $StateLabel
@onready var animated_sprited : AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

const JUMP_INDICATOR = preload("uid://ct7q4m47m0vbp")



#region - StateMachine variables
var states : Array[PlayerState]
var current_state : PlayerState :
	get : return states.front() 
var previous_state : PlayerState :
	get : return states[1]
#endregion

#region - Standard & Exports variables
var acceleration : float = 3
var friction : float = 5000
var direction : Vector2 = Vector2.ZERO
var gravity_multiplier : float = 1

@export var speed : float = 200
@export var jump_velocity : float = -300
@export var gravity : float = 980
#endregion

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	initialize_states()
	pass

func _unhandled_input(event: InputEvent) -> void:
	change_state(current_state.handle_input(event))
	pass

func _process(_delta: float) -> void:
	update_direction()
	change_flip(direction)
	change_state(current_state.process(_delta))
	pass

func _physics_process(_delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * _delta * gravity_multiplier
		
	change_state(current_state.physics_process(_delta))
	
	move_and_slide()

func initialize_states() -> void:
	states = []
	
	for child in $States.get_children():
		if child is PlayerState:
			states.append(child)
			child.player = self
		pass
	
	if states.size() == 0:
		return
	
	for state in states:
		state.init()
		pass
	print("first state ", current_state.name)
	change_state(current_state)
	current_state.enter()
	pass

func change_state(new_state: PlayerState) -> void:
	#print("current state" , current_state.name)
	if new_state == null:
		return
	elif new_state == current_state:
		update_statelabel()
		return
	
	if current_state :
		current_state.exit()

	states.push_front(new_state)
	current_state.enter()
	states.resize(3)
	
	update_statelabel()
	#print("new state" , current_state.name)
	pass

func update_direction() -> void:
	var x_axis : float = Input.get_axis("move_left", "move_right")
	var y_axis : float = Input.get_axis("jump", "move_down")
	direction = Vector2(x_axis, y_axis)
	
	pass

func change_flip(dir: Vector2) -> void:
	if dir.x < 0:
		animated_sprite.flip_h = true
	elif dir.x > 0:
		animated_sprite.flip_h = false
	
func update_statelabel() -> void:
	if current_state == null:
		return
	else:
		state_label.text = current_state.name

func add_jump_indicator(color : Color = Color.RED) -> void:
	var jump_indicator_instant : Node2D = JUMP_INDICATOR.instantiate()
	var scene_root : SceneTree = get_tree()
	scene_root.root.add_child(jump_indicator_instant)
	jump_indicator_instant.modulate = color
	jump_indicator_instant.global_position = global_position
	
	await scene_root.create_timer(3.0).timeout
	jump_indicator_instant.queue_free()
