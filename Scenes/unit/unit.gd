extends Node2D

#
# Copy pasted from the unit in the testing scene
#

@export var nav_point_container: Node2D
@export var possible_event_nodes: Node2D

@export var start_point: Marker2D
@export var target: NavPoint
@export var debug_line_2d: Line2D

var astar = AStar2D.new()
var path = []

func _input(_event) -> void:
	if Input.is_action_just_pressed("interact"):
		recalculate_path(get_global_mouse_position())

func _ready() -> void:
	global_position = start_point.global_position
	
	if nav_point_container:
		var all_points := nav_point_container.get_children()
		
		for child in possible_event_nodes.get_children():
			if child is NavPoint:
				all_points.push_back(child)
		
		var point_index: int = 0
		for point: NavPoint in all_points:
			point.set_point_index(point_index)
			astar.add_point(point.get_point_index(), point.global_position)
			point_index = astar.get_available_point_id()
		
		for point: NavPoint in all_points:
			for connection: NavPoint in point.connections:
				
				if connection.get_point_index() == -1:
					connection.set_point_index(point_index)
					astar.add_point(connection.get_point_index(), connection.global_position)
					point_index = astar.get_available_point_id()
				
				astar.connect_points(point.get_point_index(), connection.get_point_index())

func _process(delta: float) -> void:
	if !target:
		return
		
	if path.size() > 0:
		pass
	else:
		target = null

func recalculate_path(target_position: Vector2) -> void:
	path = astar.get_point_path(astar.get_closest_point(global_position), astar.get_closest_point(target_position))
	if Global.debug_mode:
		debug_line_2d.points = path
	elif debug_line_2d.points != PackedVector2Array([]):
		debug_line_2d.points = PackedVector2Array([])
