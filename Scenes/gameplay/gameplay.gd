extends Node

#region Vars and consts
var elapsed = 0

@onready var sprite_2d: Sprite2D = $Sprite2D

@onready var timers_node: Node = $Timers
@onready var random_event_timer: Timer = $Timers/RandomEventTimer
@onready var event_pins_node: Node2D = $EventPins

@onready var possible_event_nodes: Node2D = $PossibleEventNodes

const START_TIMER_WAIT_TIME: float = 2.0 #should be 10.0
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
	sprite_2d.position = Game.size / 2


# `start()` is called after pre_start and after the graphic transition ends.
func start():
	print("gameplay.gd: start() called")

func _ready() -> void:
	# Spawn the first event at the same time, after this it's random in the timeout function of said timer
	random_event_timer.wait_time = START_TIMER_WAIT_TIME
	random_event_timer.start()

func _process(delta):
	elapsed += delta
	sprite_2d.position.x = 0 + 150 * sin(2 * 0.4 * PI * elapsed)
	sprite_2d.position.y = 0 + 100 * sin(2 * 0.2 * PI * elapsed)
	#Game.size.x / 2
	#Game.size.y / 2

func random_house_select() -> Node2D:
	var random_index = randi() % possible_event_nodes.get_child_count()
	#print(random_index)
	return possible_event_nodes.get_child(random_index)

func _on_random_event_timer_timeout() -> void:
	# Set next timer to be from 10 to 30 seconds from the end of the last one
	random_event_timer.wait_time = float((randi() % 20) + START_TIMER_WAIT_TIME)
	
	#print("Event!!!!!! next event: " + str(random_event_timer.wait_time))
	
	random_event_timer.start()
	
	# House selected for random event
	var selected_house: Node2D = random_house_select()
	
	# Make sure it is a valid node
	while !selected_house.has_method("get_has_event"):
		selected_house = random_house_select()
	
	while selected_house.get_has_event():
		selected_house = random_house_select()
	
	selected_house.trigger_event()
	
	#print("Selected: " + str(selected_house.name))
	


func _on_population_status_update_timer_timeout() -> void:
	Global.people_sick += randi() % 5 + 1
