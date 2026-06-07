extends Camera2D

# Match this to the size of one "room" on your level (width x height in pixels).
# If your viewport is 640x360, use that. If it's different, change it.
@export var grid_size: Vector2 = Vector2(640, 360)

var current_room := Vector2.ZERO


func _ready() -> void:
	# Set the offset so position (0,0) shows the top-left corner of room 0.
	# offset must equal half your viewport resolution.
	offset = grid_size / 2

	# Snap camera to its starting room on load
	current_room = ((get_global_position() - offset) / grid_size).round()

	# Listen for room change events
	SignalBus.room_changed.connect(_on_room_changed)


func _on_room_changed(room_position: Vector2) -> void:
	var room_target: Vector2 = ((room_position - offset) / grid_size).round()
	if room_target != current_room:
		current_room = room_target
		var tween: Tween = create_tween()
		tween.tween_property(self, ^"global_position", room_target * grid_size, 1.1)
