extends Node2D

@export var gesture_templates: Array[GestureTemplate]

var templates: Array[PointCloud]

# Input
var is_drawing: bool = false
var finished_drawing: bool = false
var current_line: Line2D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	templates = []
	for gt: GestureTemplate in gesture_templates:
		gt.deserialize()
		templates.append(gt.point_cloud)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			if finished_drawing:
				Utils.remove_all_children(self)
				finished_drawing = false
			is_drawing = true
			current_line = Line2D.new()
			add_child(current_line)
			current_line.add_point(event.position)
		else:
			is_drawing = false
			current_line = null # Probablemente innecesario
	elif event is InputEventScreenDrag and is_drawing:
		current_line.add_point(event.position)

	# TODO: hacer equivalente para ratón si por lo que sea no funciona con lo de emular el touch o ratón o lo que sea que haya puesto
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		Utils.remove_all_children(self)

	if Input.is_key_pressed(KEY_P): analyse()


func analyse() -> void:
	Utils.debug("Bruh...")
	var points: Array[QPoint] = []
	var strokes: Array[Node] = get_children()
	if strokes.size() == 0: return
	for i: int in strokes.size():
		var stroke: Line2D = strokes[i] as Line2D
		for p: Vector2 in stroke.points:
			points.append(QPoint.new(p, i + 1))
	var result: QDollarUtils.Result = q_recogniser(points)
	print(result)
	finished_drawing = true


func q_recogniser(points: Array[QPoint]) -> QDollarUtils.Result:
	var time_spent: float = Time.get_unix_time_from_system()
	var index: int = -1
	var score: float = INF
	var candidate: PointCloud = PointCloud.new(points)
	for i: int in templates.size():
		var d: float = cloud_match(candidate, templates[i], score)
		if d < score:
			score = d
			index = i
	time_spent = Time.get_unix_time_from_system() - time_spent
	return QDollarUtils.Result.new(
		1. / score if score > 1. else 1.,
		time_spent,
		templates[index].gesture_name
	) if index != -1 else QDollarUtils.Result.new(0., time_spent)


func cloud_match(candidate: PointCloud, template: PointCloud, msf: float) -> float:
	var n: int = candidate.points.size()
	var step: int = floori(n ** 0.5)
	var lb1: PackedFloat32Array = compute_lower_bound(candidate.points, template.points, step, template.lut)
	var lb2: PackedFloat32Array = compute_lower_bound(template.points, candidate.points, step, candidate.lut)
	for i: int in range(0, n, step):
		var j: int = i / step
		if lb1[j] < msf:
			msf = minf(msf, cloud_distance(candidate.points, template.points, i, msf))
		if lb2[j] < msf:
			msf = minf(msf, cloud_distance(template.points, candidate.points, i, msf))
	return msf


func cloud_distance(
	points: Array[QPoint],
	template: Array[QPoint],
	start: int,
	msf: float
) -> float:
	var n: int = points.size()
	var unmatched: Array[int] = Utils.iota(template)
	var i: int = start
	var weight: int = n
	var sum: float = 0.
	while true:
		var index: int = -1
		var b: float = INF
		for j: int in unmatched.size():
			var d: float = points[i].distance_squared_to(template[unmatched[j]])
			if d < b:
				b = d
				index = j
		unmatched.remove_at(index)
		sum += weight * b
		if sum >= msf: return sum
		weight -= 1
		i = posmod(i + 1, n)
		if i == start: break
	return sum


func compute_lower_bound(
	points: Array[QPoint],
	template: Array[QPoint],
	step: int,
	some_lut: PackedInt32Array
) -> PackedFloat32Array:
	var n: int = points.size()
	var lb: PackedFloat32Array = []
	lb.resize(n / step + 1)
	var sat: PackedFloat32Array
	sat.resize(n)
	lb[0] = 0.
	for i: int in n:
		var xy: Vector2i = Vector2i((points[i].int_pos / QDollarUtils.LUT_SCALE_FACTOR).round())
		var d: float = points[i].distance_squared_to(template[some_lut[xy.x * QDollarUtils.LUT_SIZE + xy.y]])
		sat[i] = d if i == 0 else d + sat[i - 1]
		# sat[i] = d + sat.get(i - 1) # PackedFloat32Array.get devuelve 0.0 si el índice es negativo, así me ahorro una condición
		lb[0] += (n - i) * d
	for i: int in range(step, n, step):
		lb[i / step] = lb[0] + i * sat[n - 1] - n * sat[i - 1]
	return lb
