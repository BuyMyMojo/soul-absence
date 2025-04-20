extends Node

#region Vars and consts
const DIALOGUE_CONTAINER = preload("res://Scenes/dialogue/dialogue_container.tscn")
const START_TIMER_WAIT_TIME: float = 	2.0
const EVENT_WAIT_TIME: float = 			3.0

@onready var timers_node: Node = $Timers
@onready var random_event_timer: Timer = $Timers/RandomEventTimer

@onready var possible_event_nodes: Node2D = %PossibleEventNodes
@onready var ui_layer: CanvasLayer = %"UI Layer"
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
	

func _ready() -> void:
	# Spawn the first event at the same time, after this it's random in the timeout function of said timer
	random_event_timer.wait_time = START_TIMER_WAIT_TIME
	random_event_timer.start()
	SignalBus.event_pin_clicked.connect(_on_event_pin_clicked)
	
func _process(delta):
	pass

func _on_event_pin_clicked(house_name: String):
	var new_dialogue_container = DIALOGUE_CONTAINER.instantiate()
	ui_layer.add_child(new_dialogue_container)

	# Use the house_name variable to send the icon of the doctor or preist to the event point that has that house name as its parent
	
func random_house_select() -> Node2D:
	var random_index = randi() % possible_event_nodes.get_child_count()
	#print(random_index)
	return possible_event_nodes.get_child(random_index)

func _on_random_event_timer_timeout() -> void:
	# Set next timer to be from 10 to 30 seconds from the end of the last one
	random_event_timer.wait_time = float((randi() % 20) + START_TIMER_WAIT_TIME)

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
	Global.people_sick += randi() % 3 + 1
	#print("Selected: " + str(selected_house.name))
	
	random_event_timer.start()
	
# Creates more sick people every second
func _on_population_status_update_timer_timeout() -> void:
	Global.people_sick += randi() % 3 + 1
