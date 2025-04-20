class_name TESTUnitManager extends Node2D

@export var nav_point_container: Node2D

func _ready() -> void:
	SignalBus.spawn_unit_request.connect(_spawn_unit)

func _spawn_unit(type: Global.UnitType) -> void:
	var nav_points := nav_point_container.get_children()
	
	var random_point: int = Global.rng.randi_range(0, nav_points.size())
	
	var spawn_point: NavPoint = nav_points[random_point]
	
	# === TEMP===
	var tmp_unit := Sprite2D.new()
	tmp_unit.texture = preload("res://Assets/sprites/DEBUG/icon.svg")
	spawn_point.add_child(tmp_unit)
	# === TEMP===
