extends Node

enum LogLevel { INFO, DEBUG, WARNING, ERROR, FATAL }

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func remove_all_children(node: Node) -> void:
	for child: Node in node.get_children(): node.remove_child(child)


func strongest_axis(v: Vector2) -> Vector2:
	var sv: Vector2 = v.sign()
	return Vector2(sv.x, 0.) if v.abs().aspect() >= 1. else Vector2(0., sv.y)


func vmax(v: Vector2) -> float:
	return maxf(v.x, v.y)


func vmin(v: Vector2) -> float:
	return minf(v.x, v.y)


func iota(arr: Array) -> Array[int]:
	var ι: Array[int]
	for i: int in arr.size():
		ι.append(i)
	return ι


func log(level: LogLevel, msg: String) -> void:
	var clr: String
	match level:
		LogLevel.INFO: clr = "white"
		LogLevel.DEBUG: clr = "gray"
		LogLevel.WARNING: clr = "yellow"
		LogLevel.ERROR: clr = "red"
		LogLevel.FATAL: clr = "red"
	print_rich("[%s] [color=%s]%s[/color]" % [Time.get_time_string_from_system(), clr, msg])


func info(msg: String) -> void:
	self.log(LogLevel.INFO, msg)

func debug(msg: String) -> void:
	self.log(LogLevel.DEBUG, msg)

func warning(msg: String) -> void:
	self.log(LogLevel.WARNING, msg)

func error(msg: String) -> void:
	self.log(LogLevel.ERROR, msg)

func fatal(msg: String) -> void:
	self.log(LogLevel.FATAL, msg)
