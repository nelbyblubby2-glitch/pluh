extends State

var red: CharacterBody2D
var machine: StateMachine

func enter() -> void:
	machine = state_machine
	red = target_node
	# red.get_node("AnimatedSprite2D").play("run")

func physics_update(delta: float) -> void:
	var direction = red.get_input_direction()
	
	# Flip the sprite based on the way Red is running
	if direction > 0:
		red.get_node("Sprite2D").flip_h = false
	elif direction < 0:
		red.get_node("Sprite2D").flip_h = true

	# Smoothly accelerate toward max speed
	red.velocity.x = move_toward(red.velocity.x, direction * red.speed, red.acceleration * delta)
	
	# --- TRANSITION TRIGGERS ---
	
	# If player stops pressing buttons, go back to Idle
	if direction == 0 and red.velocity.x == 0:
		machine.transition_to("idle")
		return
		
	if Input.is_action_just_pressed("jump"):
		machine.transition_to("jump")
		return
		
	if Input.is_action_just_pressed("dash"):
		machine.transition_to("dash")
		return
		
	# If Red runs off a cliff edge
	if not red.is_on_floor():
		machine.transition_to("jump")
		return
