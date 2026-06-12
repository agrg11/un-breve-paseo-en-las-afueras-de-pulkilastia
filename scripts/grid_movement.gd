extends Node2D

@export var self_node: Node2D
@export var speed: float = 0.1

@onready var raycast: RayCast2D = $RayCast

signal finished_moving

var moving_direction: Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	raycast.target_position = Vector2.DOWN * Constants.TILESIZE

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func move(direction: Vector2) -> void:
	if moving_direction.length() == 0. && direction.length() > 0.:
		var movement: Vector2 = Vector2.DOWN
		if direction.y > 0: movement = Vector2.DOWN
		elif direction.y < 0: movement = Vector2.UP
		elif direction.x > 0: movement = Vector2.RIGHT
		elif direction.x < 0: movement = Vector2.LEFT

		raycast.target_position = movement * Constants.TILESIZE
		raycast.force_raycast_update()

		if not raycast.is_colliding():
			moving_direction = movement

			var new_position: Vector2 = self_node.global_position + moving_direction * Constants.TILESIZE

			var tween: Tween = create_tween()
			tween.tween_property(self_node, "position", new_position, speed).set_trans(Tween.TRANS_LINEAR)
			tween.tween_callback(stop)


func stop() -> void:
	moving_direction = Vector2.ZERO
	finished_moving.emit()
