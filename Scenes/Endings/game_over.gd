extends CanvasLayer


func _on_button_pressed() -> void:
	Global.reset()
	get_tree().reload_current_scene()
