extends Node3D

@export var audio_stream_player: AudioStreamPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var selected_playlist: AudioStreamPlaylist = PlayerData.data.get("zone_playlist")
	if selected_playlist:
		audio_stream_player.stream = selected_playlist
		audio_stream_player.play()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_exit_button_down() -> void:
	Global.game_controller.change_scene("overworld_m7", 1., "Fast Fade In", "Fast Fade Out")
	# Global.game_controller.change_scene("overworld_m7", 0.)
