extends AnimatedSprite2D

@export var camera_zoom: float = 3.
@export var grid_movement_component: Node2D

@onready var camera: Camera2D = $Camera

signal finished_moving

var manager: Node3D
var iposition: Vector2i
var grid_position: Vector2i
var tilesize: Vector2i

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	camera.zoom = Vector2(camera_zoom, camera_zoom)

	# var input_direction = Input.get_vector("left", "right", "up", "down")
	var input_direction: Vector2 = Vector2(
		Input.get_axis("left", "right"),
		Input.get_axis("up", "down")
	)
	input_direction = Utils.strongest_axis(input_direction)
	move(input_direction)

	if manager != null:
		manager.set_sprite(animation, frame, sprite_frames, flip_h, camera_zoom)


func move(input_direction: Vector2) -> void:
	grid_movement_component.move(input_direction)
	iposition = Vector2i(position)
	moving_animation(input_direction)


func moving_animation(input_direction: Vector2) -> void:
	var animation_state: StringName = animation
	var moving_direction: Vector2 = grid_movement_component.moving_direction
	var vector_direction: String = vector2Direction(moving_direction)

	if moving_direction.length() > 0:
		animation_state = "moving_" + vector_direction
	else:
		vector_direction = vector2Direction(input_direction) if input_direction.length() > 0 else animation_state.get_slice("_", 1)
		animation_state = "idle_" + vector_direction

	play(animation_state)


func vector2Direction(vec: Vector2) -> String:
	var direction: String = "down"
	if vec.y > 0:
		direction = "down"
		flip_h = false
	elif vec.y < 0:
		direction = "up"
		flip_h = false
	else:
		direction = "horizontal"
		if vec.x > 0: flip_h = false
		elif vec.x < 0: flip_h = true

	return direction


func set_sprite_manager(sprite_manager: Node3D) -> void:
	manager = sprite_manager


func set_grid_position(gp: Vector2i) -> void:
	grid_position = gp


func set_tilesize(ts: Vector2i) -> void:
	tilesize = ts


func _on_grid_movement_finished_moving() -> void:
	finished_moving.emit()
