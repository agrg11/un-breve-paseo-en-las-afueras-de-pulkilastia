extends Node3D

# @onready var sprite: AnimatedSprite3D = $Player
@onready var sprite: Sprite3D = $Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func set_sprite(
	animation_name: StringName,
	animation_frame: int,
	sprite_frames: SpriteFrames,
	flipped: bool,
	camera_zoom: float
) -> void:
	var track_scale: float = $"../ViewportTexture".pixel_size
	sprite.pixel_size = track_scale * camera_zoom
	sprite.texture = sprite_frames.get_frame_texture(animation_name, animation_frame)
	sprite.flip_h = flipped
