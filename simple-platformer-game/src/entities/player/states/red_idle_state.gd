extends State

var red: CharacterBody2D
var machine: StateMachine

func enter() -> void:
	machine = state_machine
	red = target_node
	
	# Optional: Play Red's idle animation here
	# red.get_node("AnimatedSprite2D").play("idle")

func physics_update(delta: float) -> void:
	# Apply friction to bring Red to a clean stop if he had momentum
	if red.velocity.x != 0:
		red.velocity.x = move_toward(red.velocity.x, 0, red.friction * delta)
	
	# --- TRANSITION TRIGGERS ---
	
	# If input is detected, start running
	if red.get_input_direction() != 0:
		machine.transition_to("run")
		return
		
	# If jump is pressed
	if Input.is_action_just_pressed("jump"):
		machine.transition_to("jump")
		return
		
	# If dash is pressed
	if Input.is_action_just_pressed("dash"):
		machine.transition_to("dash")
		return
		
	# If Red suddenly falls off a ledge without jumping
	if not red.is_on_floor():
		machine.transition_to("jump") 
		return
