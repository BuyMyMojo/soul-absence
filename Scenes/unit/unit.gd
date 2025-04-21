extends Node2D
class_name Unit

#
# Copy pasted from the unit in the testing scene
#
@export var move_speed: float = 200.0
@export var treatment_time: float = 5
@export var unit_type: Global.UnitType

var was_correct: bool

var path: PackedVector2Array = []
var reverse_path = []

var reached_target: bool = false
var treated_patient: bool = false

func _process(delta: float) -> void:
	# if not reached target then follow path, do nothing while patient isn't treated and then follow path in reverse
	if !reached_target:
		follow_path(delta)
	else:
		if treated_patient:
			follow_reverse_path(delta)
	

func follow_path(delta: float) -> void:
	if path.size() > 0:
		var current_pos: Vector2 = global_position
		var next_path_position: Vector2 = path.get(0)
	
		var next_pos = current_pos + (current_pos.direction_to(next_path_position) * move_speed * delta)
		if next_path_position.distance_to(next_pos) < 10:
			path.remove_at(0)
		position = next_pos
	else:
		reached_target = true
		get_tree().create_timer(treatment_time).timeout.connect(treat_patient)

func treat_patient() -> void:
	Global.handle_choice_result(was_correct)
	treated_patient = true

func follow_reverse_path(delta: float) -> void:
	if reverse_path.size() > 0:
		var current_pos: Vector2 = global_position
		var next_path_position: Vector2 = reverse_path.get(0)
	
		var next_pos = current_pos + (current_pos.direction_to(next_path_position) * move_speed * delta)
		if next_path_position.distance_to(next_pos) < 10:
			reverse_path.remove_at(0)
		position = next_pos
	else:
		queue_free()
