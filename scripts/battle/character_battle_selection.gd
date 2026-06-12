extends NinePatchRect

# Referencia(s) a subnodo(s) de la escena, se debe(n) definir en la escena en el editor
@export_group("Private")
@export var character_label: Label
@export var button: Button
@export var progress_bar: TextureProgressBar

# Referencias a recursos, también privadas
@export var texture_progress_full: Texture2D

# Para cada instancia
@export_category("Per instance")
@export var character_name: String
@export_range(0x01, 0xFF) var progress_bar_speed: int

# Privados
var texture_progress: Texture2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture_progress = progress_bar.texture_over
	character_label.text = character_name
	button.pressed.connect(prueba)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progress_bar.value += delta * float(progress_bar_speed)
	progress_bar.texture_over = texture_progress_full if progress_bar_full() else texture_progress
	pass


func prueba() -> void:
	if progress_bar_full():
		progress_bar.value = 0.


func progress_bar_full() -> bool:
	return progress_bar.value >= progress_bar.max_value
