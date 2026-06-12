extends Node2D

@export var path: Path2D
@export var path_follow: PathFollow2D
@export var touch_button: TouchScreenButton
@export var touch_button_sprite: Sprite2D

@export var touch_button_texture_nonpressed: Texture2D
@export var touch_button_texture_pressed_inside: Texture2D
@export var touch_button_texture_pressed_outside: Texture2D

@export var path_speed: float = 0.
@export var path_curve: Curve2D

enum TouchButtonPressedState { NONPRESSED, INSIDE, OUTSIDE }

@onready var touch_button_texture_pressed: Dictionary = {
	TouchButtonPressedState.NONPRESSED: touch_button_texture_nonpressed,
	TouchButtonPressedState.INSIDE: touch_button_texture_pressed_inside,
	TouchButtonPressedState.OUTSIDE: touch_button_texture_pressed_outside,
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	path.curve = path_curve
	touch_button_sprite.texture = touch_button_texture_pressed[TouchButtonPressedState.NONPRESSED]
	touch_button.shape.radius = Utils.vmax(touch_button_sprite.texture.get_size())
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	path_follow.progress += delta * path_speed
	if touch_button.is_pressed(): on_touch_button_pressed()
	else: change_touch_button_texture(TouchButtonPressedState.NONPRESSED)
	pass


func on_touch_button_pressed() -> void:
	change_touch_button_texture(TouchButtonPressedState.INSIDE if get_global_mouse_position().distance_squared_to(touch_button.global_position) <= touch_button.shape.radius ** 2. else TouchButtonPressedState.OUTSIDE)


func change_touch_button_texture(pressed_state: TouchButtonPressedState) -> void:
	touch_button_sprite.texture = touch_button_texture_pressed[pressed_state]
