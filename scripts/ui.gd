extends Control

@onready var joypad: Joypad = $Joypad

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# if joypad.active:
	# 	Log.debug("Input vector: %v" % joypad.get_input_vector())
	pass


func _gui_input(event: InputEvent) -> void:
	# if Input.is_action_just_pressed("touch") and not joypad.visible:
	# 	joypad.active = true
	# 	joypad.position = event.position
	# elif Input.is_action_just_released("touch") and joypad.visible:
	# 	joypad.active = false
	pass
