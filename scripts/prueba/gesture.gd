extends Node2D

class TechPattern:
	var points: Array[Vector2] = []:
		get: return points

var is_drawing: bool = false
var points: Array[Vector2] = []
var curve: Curve2D = Curve2D.new()
var patterns: Array[TechPattern] = []

const BEST_DISTANCE_THRESHOLD: float = 1.
const N_SEGMENTS: int = 32

enum SimpleGesture { NONE, LEFT, RIGHT, UP, DOWN }

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func _draw() -> void:
	if curve.point_count > 1:
		var dist: float = 0.
		var p0: Vector2 = curve.get_point_position(0)
		for i: int in curve.point_count - 1:
			var p1: Vector2 = curve.get_point_position(i + 1)
			dist += p0.distance_to(p1)
			p0 = p1
		dist /= N_SEGMENTS

		var tessellated: PackedVector2Array = curve.tessellate_even_length(5, dist)
		draw_polyline(tessellated, Color.WHITE, 4.)
		for p: Vector2 in tessellated:
			draw_circle(p, 5., Color.RED)
	# if points.size() > 2:
	# 	var normalized: Array[Vector2] = normalize_points()
	# 	assert(normalized.size() == N_SEGMENTS + 1)
	# 	draw_polyline(normalized, Color.WHITE, 4.)
	# 	for p: Vector2 in normalized:
	# 		draw_circle(p, 5., Color.RED)


func evaluate_gesture() -> void:
	var input_norm: Array[Vector2] = normalize_points()
	if input_norm.size() == 0: return

	var best_pattern: int = -1
	var best_dist: float = INF

	for i: int in patterns.size():
		var d: float = squared_distance(input_norm, patterns[i].points)
		if d < best_dist:
			best_dist = d
			best_pattern = i

		if best_dist < BEST_DISTANCE_THRESHOLD:
			bruh(best_pattern)
	pass


func normalize_points(p: Array[Vector2] = points, n: int = N_SEGMENTS) -> Array[Vector2]:
	var n_points: int = p.size()
	match n_points:
		0: return []
		1: return [p[0]]
		2: return [p[0], p[1]]
		_: pass

	var dist: float = 0.
	for i: int in n_points - 1:
		dist += p[i].distance_to(p[i + 1])
	dist /= n

	var resampled: Array[Vector2] = [p[0]]
	var d: float = dist
	for i: int in n_points - 1:
		var p0: Vector2 = p[i]
		var p1: Vector2 = p[i + 1]
		var d0: float = p0.distance_to(p1)
		while d <= d0:
			var t: float = d / d0;
			resampled.append(p0 * (1. - t) + p1 * t)
			p0 = resampled[-1]
			d0 -= d
			d = dist
		d -= d0

	return resampled


func recognize_direction(p: Array[Vector2]) -> int:
	if p.size() < 2: return SimpleGesture.NONE

	var delta: Vector2 = p[-1] - p[0]
	if abs(delta.x) > abs(delta.y):
		return SimpleGesture.RIGHT if delta.x > 0. else SimpleGesture.LEFT
	else:
		return SimpleGesture.DOWN if delta.y > 0. else SimpleGesture.UP


func squared_distance(a: Array[Vector2], b: Array[Vector2]) -> float:
	var sum: float = 0.
	for i: int in a.size():
		sum += a[i].distance_squared_to(b[i])

	return sum


func bruh(pattern_idx: int) -> void:
	pass
