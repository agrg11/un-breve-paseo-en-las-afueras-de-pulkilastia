class_name GameController extends Node

enum WhatToDoWithScene { NOTHING, DELETE, KEEP_RUNNING }

@export var gui: Control
@export var transition_controller: SceneTransitionController
@export var current_scene: Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.game_controller = self


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func change_scene(
	new_scene_name: String,
	seconds: float = 1.,
	transition_in: String = "Fade In",
	transition_out: String = "Fade Out",
	what_to_do_with_current_scene: WhatToDoWithScene = WhatToDoWithScene.NOTHING
) -> void:
	# var scene_tree: SceneTree = get_tree()
	# scene_tree.paused = true
	# await ScreenEffects.fade(true)
	# ScreenEffects.fade(false)
	# scene_tree.paused = false
	# scene_tree.change_scene_to_file("res://scenes/" + new_scene_name + ".tscn")




	if current_scene != null:
		current_scene.process_mode = Node.PROCESS_MODE_DISABLED
	if transition_out != "":
		transition_controller.transition(transition_out, seconds)
		await transition_controller.animation_player.animation_finished
	if current_scene != null:
		match what_to_do_with_current_scene:
			WhatToDoWithScene.NOTHING: remove_child(current_scene)
			WhatToDoWithScene.DELETE: current_scene.queue_free()
			WhatToDoWithScene.KEEP_RUNNING: current_scene.visible = false
	new_scene_name = "res://scenes/" + new_scene_name + ".tscn"
	var new_scene: Node = load(new_scene_name).instantiate()
	add_child(new_scene)
	current_scene = new_scene
	if transition_in != "":
		transition_controller.transition(transition_in, seconds)
