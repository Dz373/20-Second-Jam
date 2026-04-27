extends Node2D

var start :Vector2
var end :Vector2
var max_dist

func _ready() -> void:
	start = Vector2.ZERO
	end = Vector2.ZERO

func update_line(end_pos:Vector2):
	end = end_pos
	queue_redraw()

func _draw() -> void:
	var dist = start.distance_to(end)
	if dist > max_dist:
		draw_line(start, end.normalized()*max_dist, Color.BLACK)
	else:
		draw_line(start, end, Color.BLACK)
