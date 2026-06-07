class_name StateMachine
extends Node

## Drag and drop the default starting state here in the Inspector.
@export var initial_state: State

var current_state: State
var states: Dictionary = {}

func _ready() -> void:
	# Wait for the parent node to completely initialize
	await get_parent().ready
	print("StateMachine's parent node is actually named: ", get_parent().name)
	# Scan all direct child nodes and register them dynamically
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.state_machine = self
			child.target_node = get_parent()
	
	# Fire up the engine using your chosen initial state
	if initial_state:
		initial_state.enter()
		current_state = initial_state

func transition_to(new_state_name: String) -> void:
	var target_state = states.get(new_state_name.to_lower())
	
	# Guard clause: Prevent transitioning to missing or already active states
	if not target_state or target_state == current_state:
		return
		
	current_state.exit()
	target_state.enter()
	current_state = target_state

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)
