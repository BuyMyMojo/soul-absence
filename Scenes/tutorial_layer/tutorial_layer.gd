extends CanvasLayer

@onready var intro_container: MarginContainer = $IntroContainer
@onready var tutorial_container: MarginContainer = $TutorialContainer


func _on_begin_button_pressed() -> void:
	visible = false
	get_tree().paused = false


func _on_next_pressed() -> void:
	intro_container.visible = false
	tutorial_container.visible = true


func _on_back_pressed() -> void:
	intro_container.visible = true
	tutorial_container.visible = false
