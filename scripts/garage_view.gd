extends Control

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	queue_redraw()

func _draw() -> void:
	var s := size
	if s.x <= 0.0 or s.y <= 0.0:
		return
	draw_rect(Rect2(Vector2.ZERO, s), Color("#101d28"))
	var center := Vector2(s.x * 0.50, s.y * 0.48)
	var floor := PackedVector2Array([
		center + Vector2(0, -s.y * 0.22),
		center + Vector2(s.x * 0.43, -s.y * 0.02),
		center + Vector2(0, s.y * 0.22),
		center + Vector2(-s.x * 0.43, -s.y * 0.02)
	])
	draw_colored_polygon(floor, Color("#59616a"))
	draw_polyline(PackedVector2Array([floor[0], floor[1], floor[2], floor[3], floor[0]]), Color("#aab0b5"), 4.0, true)
	# Rear brick walls, kept deliberately subdued until final art assets arrive.
	draw_colored_polygon(PackedVector2Array([floor[3], floor[0], floor[0] + Vector2(0, -s.y * 0.34), floor[3] + Vector2(0, -s.y * 0.34)]), Color("#69483f"))
	draw_colored_polygon(PackedVector2Array([floor[0], floor[1], floor[1] + Vector2(0, -s.y * 0.34), floor[0] + Vector2(0, -s.y * 0.34)]), Color("#785247"))
	# Work desk and monitor.
	_draw_desk(center + Vector2(-s.x * 0.17, -s.y * 0.02), s)
	_draw_shelf(center + Vector2(s.x * 0.19, -s.y * 0.12), s)
	_draw_plant(center + Vector2(s.x * 0.27, s.y * 0.10), s)
	# Founder/Elias stand-in silhouettes are temporary, not final character art.
	draw_circle(center + Vector2(0, s.y * 0.02), minf(s.x, s.y) * 0.035, Color("#d1a17d"))
	draw_rect(Rect2(center + Vector2(-s.x * 0.035, s.y * 0.05), Vector2(s.x * 0.07, s.y * 0.13)), Color("#263b4c"))

func _draw_desk(pos: Vector2, s: Vector2) -> void:
	var points := PackedVector2Array([pos, pos + Vector2(s.x * 0.16, s.y * 0.07), pos + Vector2(0, s.y * 0.13), pos + Vector2(-s.x * 0.16, s.y * 0.06)])
	draw_colored_polygon(points, Color("#a47b56"))
	draw_line(pos + Vector2(-s.x * 0.12, s.y * 0.06), pos + Vector2(-s.x * 0.12, s.y * 0.16), Color("#473c36"), 5.0)
	draw_line(pos + Vector2(s.x * 0.12, s.y * 0.07), pos + Vector2(s.x * 0.12, s.y * 0.17), Color("#473c36"), 5.0)
	draw_rect(Rect2(pos + Vector2(-s.x * 0.055, -s.y * 0.065), Vector2(s.x * 0.07, s.y * 0.055)), Color("#202b35"))
	draw_rect(Rect2(pos + Vector2(-s.x * 0.047, -s.y * 0.057), Vector2(s.x * 0.054, s.y * 0.04)), Color("#59717e"))

func _draw_shelf(pos: Vector2, s: Vector2) -> void:
	draw_rect(Rect2(pos, Vector2(s.x * 0.12, s.y * 0.18)), Color("#39454e"), false, 4.0)
	for i in range(1, 4):
		draw_line(pos + Vector2(0, s.y * 0.045 * i), pos + Vector2(s.x * 0.12, s.y * 0.045 * i), Color("#9a9b94"), 3.0)

func _draw_plant(pos: Vector2, s: Vector2) -> void:
	draw_colored_polygon(PackedVector2Array([pos, pos + Vector2(s.x * 0.045, 0), pos + Vector2(s.x * 0.035, s.y * 0.035), pos + Vector2(s.x * 0.01, s.y * 0.04)]), Color("#8b6247"))
	for i in range(4):
		var offset := Vector2((i - 1.5) * s.x * 0.012, -s.y * (0.035 + float(i % 2) * 0.018))
		draw_line(pos + Vector2(s.x * 0.02, 0), pos + Vector2(s.x * 0.02, 0) + offset, Color("#6b9a76"), 5.0)
