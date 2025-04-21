extends Control

@onready var btn_play: TextureButton = $MarginContainer/Control/VBoxContainer/PlayButton
@onready var options_button: TextureButton = $MarginContainer/Control/VBoxContainer/OptionsButton
@onready var btn_exit: TextureButton = $MarginContainer/Control/VBoxContainer/ExitButton

@onready var options_layer: CanvasLayer = $OptionsLayer
@onready var controls_layer: CanvasLayer = $ControlsLayer

@onready var menu_sfx_player: AudioStreamPlayer = $Audio/MenuSFXPlayer

@export var button_focus_sound: AudioStream
@export var button_click_sound: AudioStream


func _ready() -> void:
	# needed for gamepads to work
	btn_play.grab_focus()
	if true:
		options_button.queue_free() # remove options button for now, it is only a volume slider which isn't really needed right now...
	if OS.has_feature('web'):
		btn_exit.queue_free() # exit button dosn't make sense on HTML5


func _on_PlayButton_pressed() -> void:
	play_button_click_sound()
	await menu_sfx_player.finished
	
	var params := {
		"show_progress_bar": true,
		#"a_number": 10,
		#"a_string": "Ciao!",
		#"an_array": [1, 2, 3, 4],
		#"a_dict": {
			#"name": "test",
			#"val": 15
		#},
	}
	Game.change_scene_to_file("res://Scenes/gameplay/gameplay.tscn", params)


func _on_ExitButton_pressed() -> void:
	play_button_click_sound()
	await menu_sfx_player.finished
	# gently shutdown the game
	var transitions := get_node_or_null("/root/Transitions")
	if transitions:
		transitions.fade_in({
			'show_progress_bar': false
		})
		await transitions.anim.animation_finished
		await get_tree().create_timer(0.3).timeout
	get_tree().quit()


func _on_options_button_pressed() -> void:
	play_button_click_sound()
	options_layer.visible = true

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
	if menu_sfx_player.stream == button_click_sound and menu_sfx_player.playing:
		pass
	else:
		menu_sfx_player.stream = button_focus_sound
		menu_sfx_player.play()

func play_button_click_sound() -> void:
	menu_sfx_player.stream = button_click_sound
	menu_sfx_player.play()


func _on_options_layer_visibility_changed() -> void:
	if !$OptionsLayer.visible:
		await get_tree().create_timer(0.1).timeout # Doesn't work unless we wait for a sec?
		options_button.grab_focus()


func _on_controls_button_pressed() -> void:
	controls_layer.visible = true

enum BUTTON_TYPE {PLAY, OPTIONS, EXIT}

func _on_button_mouse_entered_style(target: BUTTON_TYPE) -> void:
	var target_node: Control
	match target:
		BUTTON_TYPE.PLAY:
			target_node = btn_play
		BUTTON_TYPE.OPTIONS:
			target_node = options_button
		BUTTON_TYPE.EXIT:
			target_node = btn_exit
			
	target_node.modulate = Color.from_rgba8(200, 200, 200, 255)

func _on_button_mouse_exit_style(target: BUTTON_TYPE) -> void:
	var target_node: Control
	match target:
		BUTTON_TYPE.PLAY:
			target_node = btn_play
		BUTTON_TYPE.OPTIONS:
			target_node = options_button
		BUTTON_TYPE.EXIT:
			target_node = btn_exit
			
	target_node.modulate = Color.from_rgba8(255, 255, 255, 255)
