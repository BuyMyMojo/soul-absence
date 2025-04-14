extends CenterContainer

@onready var options_layer: Node = get_parent()

func _input(event):
	if event.is_action_pressed("pause") and options_layer.visible:
		_close_menu()

func _close_menu() -> void:
	options_layer.visible = false
	
