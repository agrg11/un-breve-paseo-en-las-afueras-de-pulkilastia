class_name Joypad extends Control

@export var active: bool = false

@onready var line: Line2D = $Line

var start: Vector2 = Vector2.ZERO
var end: Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("touch"):
		$End.global_position = get_global_mouse_position()
	start = $Start.position
	end = $End.position
	line.points[0] = start
	line.points[1] = end
	visible = active
	Input.set("touch_input_vector", get_input_vector())


func _gui_input(event: InputEvent) -> void:
	pass


func get_input_vector() -> Vector2:
	return (end - start).normalized()
