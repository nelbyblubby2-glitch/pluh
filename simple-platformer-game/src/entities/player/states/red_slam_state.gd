extends State

var red: CharacterBody2D
var machine: StateMachine

func enter() -> void:
	machine = state_machine as StateMachine
	red = target_node
	
	# Pause horizontally, charge straight downward
	red.velocity.x = 0
	red.velocity.y = red.slam_speed

func physics_update(_delta: float) -> void:
	# Force downward speed
	red.velocity.y = red.slam_speed
	
	# Check if we struck the ground
	if red.is_on_floor():
		machine.transition_to("idle")
