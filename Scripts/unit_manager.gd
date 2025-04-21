class_name UnitManager extends Node

@onready var unit_nav_points: Node2D = %UnitNavPoints
@onready var possible_event_nodes: Node2D = %PossibleEventNodes
@onready var church_nav_point: Node2D = %ChurchNavPoint

var DOCTOR_UNIT = load("res://Scenes/unit/unit_doctor.tscn")
var PRIEST_UNIT = load("res://Scenes/unit/unit_preist.tscn")

var astar = AStar2D.new()

func _ready() -> void:
	setup_astar()
	SignalBus.spawn_unit_request.connect(_spawn_unit)

func _spawn_unit(type: Global.UnitType, target_location: Vector2, was_correct: bool) -> void:
	
	# Units will always spawn at the church
	var spawn_point: NavPoint = church_nav_point
	
	var unit: Unit
	
	if type == Global.UnitType.DOCTOR:
		unit = DOCTOR_UNIT.instantiate()
	else:
		unit = PRIEST_UNIT.instantiate()
	
	# Spawn at church
	unit.global_position = spawn_point.global_position
	
	# Get Path to target
	unit.path = calculate_path(target_location)
	
	# Create copy of path in reverse to traveling back to church
	unit.reverse_path = calculate_path(target_location)
	unit.reverse_path.reverse()
	
	# Store value of question for modifying points later
	# Moving state around like this isn't really good but it's fine for now
	unit.was_correct = was_correct
	
	Global.remove_unit(unit.unit_type)
	add_child(unit)
	SignalBus.play_door.emit()


func setup_astar() -> void:
	var nav_points := unit_nav_points.get_children()
	
	for child in possible_event_nodes.get_children():
		if child is NavPoint:
			nav_points.push_back(child)
		
	var point_index: int = 0
	for point: Marker2D in nav_points:
		point.set_point_index(point_index)
		astar.add_point(point.get_point_index(), point.global_position)
		point_index = astar.get_available_point_id()
		
	for point: NavPoint in nav_points:
		for connection: Marker2D in point.connections:
			
			if connection.get_point_index() == -1:
				connection.set_point_index(point_index)
				astar.add_point(connection.get_point_index(), connection.global_position)
				point_index = astar.get_available_point_id()
				
			astar.connect_points(point.get_point_index(), connection.get_point_index())

func calculate_path(target_position: Vector2) -> PackedVector2Array:
	return astar.get_point_path(astar.get_closest_point(church_nav_point.global_position), astar.get_closest_point(target_position))
