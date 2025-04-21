extends Node

#region Varaibles
var debug_mode: bool = true
var rng := RandomNumberGenerator.new()

var population_total: int = 150

var people_cured: int = 0:
	get:
		return people_cured
	set(value):
		people_cured = value
		SignalBus.update_ui_metrics.emit()
		
var people_sick: int = 0:
	get:
		return people_sick
	set(value):
		people_sick = value
		SignalBus.update_ui_metrics.emit()

var available_doctors: int = 2
var available_priests: int = 3

enum UnitType {DOCTOR, PRIEST}
enum HouseType {PEASANT, NOBLE}

const STARTER_SICK_COUNTER: int = 15

var target_location: Vector2
#endregion

func can_spawn_unit() -> bool:
	return (available_doctors + available_priests > 0)

func handle_choice_result(result: bool) -> void:
	if result:
		people_cured += 1
		people_sick -= 3
		#SignalBus.play_cured.emit()
	else:
		people_sick += 2
		#SignalBus.play_sick.emit()

func _init() -> void:
	Console.register_custom_command("debug", _toggle_debug_mode)
	#Console.register_custom_command("spawn_doctor", _spawn_unit)

func set_cured():
	pass

func get_target_location() -> Vector2:
	return target_location







# === DEBUC CONSOLE STUFF ===

func _toggle_debug_mode() -> String:
	if debug_mode:
		debug_mode = false
	else:
		debug_mode = true
	
	SignalBus.debug_mode_changed.emit()
	
	return("Debug mode is now " + ("True" if debug_mode else "False"))

func _spawn_unit() -> String:
	SignalBus.spawn_unit_request.emit(UnitType.DOCTOR)
	
	return("Spawning doctor")
