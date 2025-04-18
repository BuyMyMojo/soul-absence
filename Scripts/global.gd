extends Node

#region Varaibles
var debug_mode: bool = true
var rng := RandomNumberGenerator.new()

var current_money: int = 0
var population_total: int = 150
var people_cured: int = 0
var people_sick: int = 0

var available_doctors: int = 2
var available_priests: int = 3

enum UnitType {DOCTOR, PRIEST}
enum HouseType {PEASANT, NOBLE}
#endregion

func _init() -> void:
	Console.register_custom_command("debug", _toggle_debug_mode)
	Console.register_custom_command("spawn_doctor", _spawn_unit)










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
