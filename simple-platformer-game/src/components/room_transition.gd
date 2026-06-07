extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body is not Red:  # swap Red for your player class name
		return
	SignalBus.room_changed.emit(global_position)
