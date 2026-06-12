extends Area2D

@export_flags("Up", "Down", "Left", "Right") var exit_directions_flags: int
@export var zone_playlist: AudioStreamPlaylist

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func set_shape_size(size: Vector2i) -> void:
	$Area.shape.size = Vector2(size)


func start_warp_sequence() -> void:
	PlayerData.data["zone_playlist"] = zone_playlist
	Global.game_controller.change_scene("battle_scenario", 1., "Fast Fade In", "Fast Fade Out")
	# Global.game_controller.change_scene("battle_scenario", 0.)
	pass


func get_exit_directions() -> Array[Vector2]:
	var directions: Array[Vector2] = []
	if exit_directions_flags & (1 << 0):
		directions.append(Vector2.UP)
	if exit_directions_flags & (1 << 1):
		directions.append(Vector2.DOWN)
	if exit_directions_flags & (1 << 2):
		directions.append(Vector2.LEFT)
	if exit_directions_flags & (1 << 3):
		directions.append(Vector2.RIGHT)
	return directions


func get_random_exit_direction() -> Vector2:
	var exit_directions: Array[Vector2] = get_exit_directions()
	return exit_directions[randi_range(0, exit_directions.size() - 1)]
