extends Node

#region DEV OPTIONS
const PAUSE_ON_EVENT: bool = true # Pauses the game while the player is making decisions
#endregion

#region Varaibles
var debug_mode: bool = false
var is_currently_in_decision: bool = false
@onready var rng := RandomNumberGenerator.new()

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

var available_doctors: int = 2:
	get:
		return available_doctors
	set(value):
		available_doctors = value
		SignalBus.update_ui_metrics.emit()
var available_priests: int = 3:
	get:
		return available_priests
	set(value):
		available_priests = value
		SignalBus.update_ui_metrics.emit()

enum UnitType {DOCTOR, PRIEST}
enum HouseType {PEASANT, NOBLE}

const STARTER_SICK_COUNTER: int = 15

var target_location: Vector2
var target_house_type: HouseType
#endregion

func can_spawn_unit() -> bool:
	return (available_doctors + available_priests > 0)

func handle_choice_result(result: bool, house_type: HouseType) -> void:
	if result:
		var mult: int = 1
		if house_type == HouseType.NOBLE:
			mult = 2
		people_cured += 1 * mult
		people_sick -= 3 * mult
		#SignalBus.play_cured.emit()
	else:
		people_sick += 2
		#SignalBus.play_sick.emit()

func _init() -> void:
	Console.register_custom_command("debug", _toggle_debug_mode)
	Console.register_custom_command("fps", _get_fps)
	#Console.register_custom_command("spawn_doctor", _spawn_unit)

func get_target_location() -> Vector2:
	return target_location

func get_target_house() -> HouseType:
	return target_house_type

func remove_unit(type: UnitType) -> void:
	match type:
		UnitType.DOCTOR:
			if available_doctors > 0:
				available_doctors -= 1
			
		UnitType.PRIEST:
			if available_priests > 0:
				available_priests -= 1

func add_unit(type: UnitType) -> void:
	match type:
		UnitType.DOCTOR:
			available_doctors += 1
			
		UnitType.PRIEST:
			available_priests += 1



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

func _get_fps() -> String:
	return str(Engine.get_frames_per_second())
