extends Node

var debug_mode: bool = true


func _init() -> void:
	Console.register_custom_command("debug", _toggle_debug_mode)

func _toggle_debug_mode() -> String:
	if debug_mode:
		debug_mode = false
	else:
		debug_mode = true
	
	SignalBus.debug_mode_changed.emit()
	
	return("Debug mode is now " + ("True" if debug_mode else "False"))
