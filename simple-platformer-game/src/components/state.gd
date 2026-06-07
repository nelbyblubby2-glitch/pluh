class_name State
extends Node

## The parent character/entity node controlled by this state.
var target_node: Node

## CHANGED: Set to Node instead of StateMachine to prevent compiler lock
var state_machine: Node

func enter() -> void:
	pass

func exit() -> void:
	pass

func update(_delta: float) -> void:
	pass

func physics_update(_delta: float) -> void:
	pass
