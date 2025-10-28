extends Node2D

@export var grid_cell_size : int = 16

var grid_color : Color = Color(0.223, 0.464, 0.728, 0.659)
var grid_line_size : float = 1.0



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 


func _draw() -> void:
	var viewport_width : float = get_viewport_rect().size.x
	var viewport_height : float = get_viewport_rect().size.y

	# Draw vertical lines
	for x in range(0, viewport_width, grid_cell_size):
		draw_line(Vector2(x, 0), Vector2(x, viewport_height), grid_color, grid_line_size)
		
	# Draw horizontal lines
	for y in range(0, viewport_height, grid_cell_size):
		draw_line(Vector2(0, y), Vector2(viewport_width, y), grid_color, grid_line_size)
	
	return
