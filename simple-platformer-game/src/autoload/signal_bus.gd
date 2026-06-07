extends Node

# Architectural event signals
signal player_health_changed(current: int, maximum: int)
signal score_updated(new_score: int)
signal level_completed
signal player_respawn_requested
signal room_changed(room_position: Vector2)
