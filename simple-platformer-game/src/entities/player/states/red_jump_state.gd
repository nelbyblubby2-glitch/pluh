extends State

var red: CharacterBody2D
var machine: StateMachine

func enter() -> void:
	machine = state_machine as StateMachine
	red = target_node
	
	# If we entered this state because of a jump button press, apply velocity
	if Input.is_action_just_pressed("jump") and red.is_on_floor():
		red.velocity.y = red.jump_velocity

func physics_update(delta: float) -> void:
	# Apply gravity while in the air
	if not red.is_on_floor():
		red.velocity.y += red.gravity * delta
	
	# Horizontal control mid-air
	var direction = red.get_input_direction()
	red.velocity.x = direction * red.speed
	
	# --- TRANSITION TRIGGERS ---
	if Input.is_action_just_pressed("dash"):
		machine.transition_to("dash")
		return
		
	if Input.is_action_just_pressed("slam"):
		machine.transition_to("slam")
		return

	if red.is_on_floor():
		if direction != 0:
			machine.transition_to("run")
		else:
			machine.transition_to("idle")
