extends TileMapLayer

@export var player_spawner: Node2D

@onready var tilesize: Vector2i = tile_set.tile_size

var spawn_position: Vector2
var warps: Dictionary[Vector2i, Node2D]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerData.load_player_overworld_data(player_spawner)
	snap(player_spawner)
	spawn_position = Vector2(local_to_map(player_spawner.position) * tilesize)
	for child: Node2D in $Exits.get_children():
		child.set_shape_size(tile_set.tile_size)
		snap(child)
		warps[local_to_map(child.position)] = child


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func spawn_at_start_pos(node: Node2D) -> void:
	node.position = spawn_position
	snap(node)


func snap(node: Node2D) -> void:
	node.position = Vector2(local_to_map(node.position) * tilesize) + Vector2.ONE * Vector2(tilesize) / 2.
	pass
