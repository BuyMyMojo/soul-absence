extends CenterContainer

@onready var options_layer: Node = get_parent()
@onready var first_UI_option: RebindableActionButton = $VBoxContainer/HotkeysContainer/GridContainer/UiUp/RebindableAction

func _input(event):
	if event.is_action_pressed("pause") and options_layer.visible:
		_close_menu()

func _close_menu() -> void:
	options_layer.visible = false
	


func _on_visibility_changed() -> void:
	if visible:
		first_UI_option.grab_focus()
