extends State

@export var dash_duration: float = 0.2
var dash_timer: float = 0.0
var dash_direction: float = 1.0

var red: CharacterBody2D
var machine: StateMachine

func enter() -> void:
	machine = state_machine as StateMachine
	red = target_node
	dash_timer = dash_duration
	
	# Figure out which way we are facing/moving
	var input_dir = red.get_input_direction()
	if input_dir != 0:
		dash_direction = sign(input_dir)
	else:
		dash_direction = -1.0 if red.get_node("Sprite2D").flip_h else 1.0
	
	# Kill vertical momentum entirely during a dash
	red.velocity.y = 0

func physics_update(delta: float) -> void:
	dash_timer -= delta
	
	# Maintain hard forward velocity during dash
	red.velocity.x = dash_direction * red.dash_speed
	red.velocity.y = 0 
	
	if dash_timer <= 0:
		if red.is_on_floor():
			machine.transition_to("idle")
		else:
			machine.transition_to("jump")
