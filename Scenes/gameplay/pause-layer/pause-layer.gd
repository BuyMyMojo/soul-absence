extends CanvasLayer

@onready var pause := self
@onready var pause_button := $MarginContainer/Control/PauseButton
@onready var resume_option := $MarginContainer/Control/VBoxOptions/Resume
@onready var label: Label = $MarginContainer/Control/Label
@onready var pause_options := $MarginContainer/Control/VBoxOptions
@onready var color_rect: ColorRect = $ColorRect

@onready var nodes_grp1 := [pause_button, label] # should be visible during gamemplay and hidden during pause
@onready var nodes_grp2 := [pause_options, color_rect] # should be visible only in pause menu

@onready var options_button: LinkButton = $MarginContainer/Control/VBoxOptions/Options
@onready var options_layer: CanvasLayer = $OptionsLayer

@onready var pause_menu_audio_player: AudioStreamPlayer = $PauseMenuAudioPlayer

@export var button_focus_sound: AudioStream
@export var button_click_sound: AudioStream


func _ready() -> void:
	pause_hide()


func pause_show() -> void:
	show()
	#for n in nodes_grp1:
		#n.hide()
	#for n in nodes_grp2:
		#n.show()


func pause_hide() -> void:
	#for n in nodes_grp1:
		#if n:
			#n.show()
#
	#for n in nodes_grp2:
		#if n:
			#n.hide()
	hide()


func _unhandled_input(event) -> void:
	if event.is_action_pressed("pause"):
		
		if get_tree().paused:
			resume()
		else:
			pause_game()
		
		get_viewport().set_input_as_handled()


func resume() -> void:
	get_tree().paused = false
	pause_hide()


func pause_game() -> void:
	resume_option.grab_focus()
	get_tree().paused = true
	pause_show()


func _on_Resume_pressed() -> void:
	resume()


func _on_PauseButton_pressed() -> void:
	pause_game()


func _on_main_menu_pressed() -> void:
	Game.change_scene_to_file("res://Scenes/menu/menu.tscn", {"show_progress_bar": false})

func _on_options_button_pressed() -> void:
	#play_button_click_sound() # Disabled for now
	options_layer.visible = true


func _on_options_layer_visibility_changed() -> void:
	if !$OptionsLayer.visible:
		await get_tree().create_timer(0.1).timeout # Doesn't work unless we wait for a sec?
		options_button.grab_focus()

var block_menu_sound: bool = true
func _on_button_focused() -> void:
	if block_menu_sound:
		block_menu_sound = false
	else:
		play_button_focus_sound()

func _on_buton_mouse_enter() -> void:
	play_button_focus_sound()

func play_button_focus_sound() -> void:
	# Don't overwite button click sound while it's playing
	if pause_menu_audio_player.stream == button_click_sound and pause_menu_audio_player.playing:
		pass
	else:
		pause_menu_audio_player.stream = button_focus_sound
		pause_menu_audio_player.play()

func play_button_click_sound() -> void:
	pause_menu_audio_player.stream = button_click_sound
	pause_menu_audio_player.play()
