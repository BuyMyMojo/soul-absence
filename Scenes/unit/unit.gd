extends Node2D

#
# Copy pasted from the unit in the testing scene
#

@export var nav_point_container: Node2D

@export var start_point: Marker2D
@export var target: NavPoint
@onready var line_2d: Line2D = $"../Line2D"

var astar = AStar2D.new()
var path = []

func _input(_event) -> void:
	if Input.is_action_just_pressed("interact"):
		recalculate_path(get_global_mouse_position())

func _ready() -> void:
	global_position = start_point.global_position
	
	if nav_point_container:
		var all_points := nav_point_container.get_children()
		
		for point: NavPoint in all_points:
			astar.add_point(point.get_index(), point.global_position)
		
		for point: NavPoint in all_points:
			for connection: NavPoint in point.connections:
				if connection:
					astar.connect_points(point.get_index(), connection.get_index())

func _process(delta: float) -> void:
	if path.size() > 0:
		pass

func recalculate_path(target_position: Vector2) -> void:
	path = astar.get_point_path(astar.get_closest_point(global_position), astar.get_closest_point(target_position))
	line_2d.points = path
