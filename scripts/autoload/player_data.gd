extends Node

var data: Dictionary[String, Variant] = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func save_player_overworld_data(player: Node2D) -> void:
	data["player_spawner_position"] = player.position


func load_player_overworld_data(player_spawner: Node2D) -> void:
	player_spawner.position = data.get("player_spawner_position", player_spawner.position)
