class_name UnitManager extends Node

@onready var unit_nav_points: Node2D = %UnitNavPoints
@onready var possible_event_nodes: Node2D = %PossibleEventNodes
@onready var church_nav_point: NavPoint = %ChurchNavPoint

func _ready() -> void:
	SignalBus.spawn_unit_request.connect(_spawn_unit)

func _spawn_unit(type: Global.UnitType) -> void:
	var nav_points := unit_nav_points.get_children()
	
	# Units will always spawn at the church
	var spawn_point: NavPoint = church_nav_point
	
	# TODO: Spawn the requested unit by adding a children to the scene (unit_doctor.tscn or preist) 
	#		and then setting the destination to the unit in code
