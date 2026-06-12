class_name SceneTransitionController extends Control

@export var background: ColorRect
@export var animation_player: AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func transition(animation: StringName, seconds: float) -> void:
	animation_player.play(animation, -1., 1. / seconds)
