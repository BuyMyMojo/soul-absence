extends Node

#region Vars and consts
const DIALOGUE_CONTAINER = preload("res://Scenes/dialogue/dialogue_container.tscn")
const START_TIMER_WAIT_TIME: float = 	2.0
const EVENT_WAIT_TIME: float = 			3.0

@onready var random_event_timer: Timer = $Timers/RandomEventTimer
@onready var population_status_update_timer: Timer = $Timers/PopulationStatusUpdateTimer

@onready var possible_event_nodes: Node2D = %PossibleEventNodes
@onready var ui_layer: CanvasLayer = %"UI Layer"

@onready var sfx_random_cough_female: AudioStreamPlayer = $Audio/SfxRandomCoughFemale
@onready var sfx_random_cough_male: AudioStreamPlayer = $Audio/SfxRandomCoughMale
@onready var sfx_cured: AudioStreamPlayer = $Audio/SfxCured
@onready var sfx_sick: AudioStreamPlayer = $Audio/SfxSick
@onready var sfx_error: AudioStreamPlayer = $Audio/SfxError

@onready var game_over: CanvasLayer = $GameOver
@onready var victory: CanvasLayer = $Victory

@onready var main_theme_layer_2: AudioStreamPlayer = $Audio/MainThemeLayer2
@onready var main_theme_layer_3: AudioStreamPlayer = $Audio/MainThemeLayer3

var is_game_over: bool = false

#endregion

# `pre_start()` is called when a scene is loaded.
# Use this function to receive params from `Game.change_scene(params)`.
func pre_start(params):
	var cur_scene: Node = get_tree().current_scene
	print("Scene loaded: ", cur_scene.name, " (", cur_scene.scene_file_path, ")")
	if params:
		for key in params:
			var val = params[key]
			print("   ", key, " = ", val)

# `start()` is called after pre_start and after the graphic transition ends.
func start():
	print("gameplay.gd: start() called")
	get_tree().paused = true
	


func _ready() -> void:
	# Spawn the first event at the same time, after this it's random in the timeout function of said timer
	random_event_timer.wait_time = START_TIMER_WAIT_TIME
	random_event_timer.start()
	SignalBus.event_pin_clicked.connect(_on_event_pin_clicked)
	
	SignalBus.play_cured.connect(play_cured)
	SignalBus.play_sick.connect(play_sick)
	SignalBus.play_error.connect(play_error)
	
	SignalBus.updated_scores.connect(_handle_game_end)

func _handle_game_end() -> void:
	if is_game_over:
		return
		
	if Global.people_cured >= Global.CURED_CITIZENS_FOR_VICTORY:
		is_game_over = true
		Global.people_cured = Global.CURED_CITIZENS_FOR_VICTORY # to stop any accidental overshot
		victory.visible = true
		get_tree().paused = true
	elif Global.people_sick >= Global.population_total:
		is_game_over = true
		Global.people_sick = Global.population_total # to stop any accidental overshot
		game_over.visible = true
		get_tree().paused = true

func _on_event_pin_clicked(house_name: String, target_location: Vector2, house_type: Global.HouseType):
	var new_dialogue_container = DIALOGUE_CONTAINER.instantiate()
	ui_layer.add_child(new_dialogue_container)

	# Use the house_name variable to send the icon of the doctor or preist to the event point that has that house name as its parent
	print_debug(house_name)
	Global.target_location = target_location
	Global.target_house_type = house_type
	
func random_house_select() -> Node2D:
	var random_index = randi() % possible_event_nodes.get_child_count()
	#print(random_index)
	return possible_event_nodes.get_child(random_index)

func _on_random_event_timer_timeout() -> void:
	random_event_timer.wait_time = float(randf_range(EVENT_WAIT_TIME, EVENT_WAIT_TIME * 2))

	#print("Event!!!!!! next event: " + str(random_event_timer.wait_time))
	# House selected for random event
	var selected_house: Node2D = random_house_select()
	
	# Make sure it is a valid node
	while !selected_house.has_method("get_has_event"):
		selected_house = random_house_select()
	
	# Make sure it's not already selected
	while selected_house.get_has_event():
		selected_house = random_house_select()
	
	selected_house.trigger_event()
	#print("Selected: " + str(selected_house.name))
	
	random_event_timer.start()
	
# Creates more sick people every second
func _on_population_status_update_timer_timeout() -> void:
	var people_sick_addition: int = randi_range(1, 3)
	
	Global.people_sick += people_sick_addition
	population_status_update_timer.wait_time = float(people_sick_addition * 2)
	population_status_update_timer.start()
	
	var random_choice: bool = randi_range(0, 1)
	
	if random_choice:
		sfx_random_cough_male.play()
	else:
		sfx_random_cough_female.play()
	
	const DEFAULT_MUSIC_DB: float = -2.0
	const FADE_IN_OUT_DURATION: float = 2.0
	const DISABLED_DB: float = -80.0
	
	# If sick are less than 30%
	if Global.people_sick < Global.POPULATION_30_PERCENT:
		# If the two layers are not disabled
		if main_theme_layer_2.volume_db != DISABLED_DB and main_theme_layer_3.volume_db != DISABLED_DB:
			var layer2_disabler_tween: Tween = get_tree().create_tween()
			var layer3_disabler_tween: Tween = get_tree().create_tween()
			layer2_disabler_tween.tween_property(main_theme_layer_2, "volume_db", DISABLED_DB, FADE_IN_OUT_DURATION)
			layer3_disabler_tween.tween_property(main_theme_layer_3, "volume_db", DISABLED_DB, FADE_IN_OUT_DURATION)
			
	# If sick are between 30% and 60%
	elif Global.people_sick >= Global.POPULATION_30_PERCENT and Global.people_sick < Global.POPULATION_60_PERCENT:
		var layer2_tween: Tween = get_tree().create_tween()
		layer2_tween.tween_property(main_theme_layer_2, "volume_db", DEFAULT_MUSIC_DB, FADE_IN_OUT_DURATION)
		
	# If sick are more than 60%
	elif Global.people_sick >= Global.POPULATION_60_PERCENT:
		var layer3_tween: Tween = get_tree().create_tween()
		layer3_tween.tween_property(main_theme_layer_3, "volume_db", DEFAULT_MUSIC_DB, FADE_IN_OUT_DURATION)

func play_cured():
	sfx_cured.play()
	
func play_sick():
	sfx_sick.play()

func play_error():
	sfx_error.play()

func _process(delta: float) -> void:
	_handle_egg2()

@onready var sub_viewport_container: SubViewportContainer = $Dog/SubViewportContainer
@onready var camera_3d: Camera3D = $Dog/SubViewportContainer/SubViewport/Camera3D
@onready var video_stream_player: VideoStreamPlayer = $Dog/VideoStreamPlayer

func _handle_egg2() -> void:
	if Input.is_action_just_pressed("egg3"):
		video_stream_player.visible = !video_stream_player.visible
		if video_stream_player.is_playing():
			video_stream_player.stop()
		else:
			video_stream_player.play()
	elif Input.is_action_just_pressed("egg2"):
		sub_viewport_container.visible = !sub_viewport_container.visible
		#camera_3d.current = !camera_3d.current
