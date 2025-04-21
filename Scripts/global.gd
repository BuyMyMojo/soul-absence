extends Node

#region DEV OPTIONS
const PAUSE_ON_EVENT: bool = false # Pauses the game while the player is making decisions
const APPLY_MULT_TO_FAILED_CHOICE: bool = true # Pauses the game while the player is making decisions
#endregion

#region Varaibles
var debug_mode: bool = false
var is_currently_in_decision: bool = false
@onready var rng := RandomNumberGenerator.new()

const population_total: int = 120
const POPULATION_30_PERCENT: int = int(population_total * .3)
const POPULATION_60_PERCENT: int = int(population_total * .6)

var people_cured: int = 0:
	get:
		return people_cured
	set(value):
		people_cured = value
		SignalBus.update_ui_metrics.emit()
		SignalBus.updated_scores.emit()
		
var people_sick: int = 0:
	get:
		return people_sick
	set(value):
		people_sick = value
		SignalBus.update_ui_metrics.emit()
		SignalBus.updated_scores.emit()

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

const CURED_CITIZENS_FOR_VICTORY: int = 20
const STARTER_SICK_COUNTER: int = 15

var target_location: Vector2
var target_house_type: HouseType

var egg: bool = false
#endregion

func can_spawn_unit() -> bool:
	return (available_doctors + available_priests > 0)

func handle_choice_result(result: bool, house_type: HouseType) -> void:
	var mult: int = 1
	if house_type == HouseType.NOBLE:
			mult = 2

	if result:
		people_cured += 1 * mult
		people_sick -= 3 * mult
		#SignalBus.play_cured.emit()
	else:
		var incr_value := 2
		if APPLY_MULT_TO_FAILED_CHOICE:
			incr_value = incr_value * mult
		people_sick += incr_value
		#SignalBus.play_sick.emit()

func _init() -> void:
	Console.register_custom_command("debug", _toggle_debug_mode)
	Console.register_custom_command("fps", _get_fps)
	#Console.register_custom_command("spawn_doctor", _spawn_unit)
	
	people_sick = STARTER_SICK_COUNTER

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("egg"):
		egg = !egg

# In reality all these values should be moved to gameplay but it's not necesary for what is effectively a demo
func reset() -> void:
	people_cured = 0
	people_sick = STARTER_SICK_COUNTER
	is_currently_in_decision = false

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
