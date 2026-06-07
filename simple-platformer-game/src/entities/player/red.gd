class_name Red
extends CharacterBody2D

@export_category("Movement Profiles")
@export var speed: float = 150.0
@export var acceleration: float = 800.0  # Smooths out starting to run
@export var friction: float = 1000.0     # Smooths out stopping
@export var jump_velocity: float = -300.0
@export var dash_speed: float = 400.0
@export var slam_speed: float = 500.0

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta: float) -> void:
	move_and_slide()

func get_input_direction() -> float:
	return Input.get_axis("move_left", "move_right")
