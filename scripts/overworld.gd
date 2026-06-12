extends Node2D

@onready var player: AnimatedSprite2D = $Player
@onready var map: TileMapLayer = $Map

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	map.spawn_at_start_pos(player)
	player.set_tilesize(map.tile_set.tile_size)
	process_mode = Node.PROCESS_MODE_DISABLED
	await get_tree().create_timer(0.2).timeout
	process_mode = Node.PROCESS_MODE_INHERIT
	player.move(PlayerData.data.get("exit_direction", Vector2.ZERO))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func set_sprite_manager(sprite_manager: Node3D) -> void:
	player.set_sprite_manager(sprite_manager)


func _on_player_finished_moving() -> void:
	var player_grid_pos: Vector2i = map.local_to_map(player.position)
	player.set_grid_position(player_grid_pos)
	var warp: Node2D = map.warps.get(player_grid_pos)
	if warp != null:
		map.player_spawner.position = player.position
		PlayerData.save_player_overworld_data(player)
		PlayerData.data["exit_direction"] = warp.get_random_exit_direction()
		warp.start_warp_sequence()
	pass # Replace with function body.
