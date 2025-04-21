extends Control

@onready var npc_name_label: Label = %NpcNameLabel
@onready var npc_text_label: Label = %NpcTextLabel
@onready var fact_listlabel: Label = %FactListlabel

var correct_choice: int 

var dialogues_array: Array = [
	['"Help... I can\'t feel my legs..."',
	"The patient does not seem to be able to walk, is shivering, and their eyes are turning pale.",
	Global.UnitType.PRIEST],
	
	['"I feel a terrible emptiness inside me."',
	"Patient's voice is cold and distant.",
	Global.UnitType.PRIEST],
	
	['"It is over for me... I cannot be saved..."',
	"Patient's fingers are frostbitten.",
	Global.UnitType.DOCTOR],
	
	['(The patient is silent.)',
	"The patient's breath is shallow, and they are missing a finger, yet they do not react to the pain.",
	Global.UnitType.PRIEST],
	
	['"I have dreams of a huge void swallowing me."',
	"The patient clutching a Church insignia, and seems to have a high fever with an infected wound.",
	Global.UnitType.DOCTOR],
	
	['"God won\'t hear our prayers. He has forsaken us."',
	"The patient limps and struggles to put weight on their left leg.",
	Global.UnitType.DOCTOR],
	
	['"Church scum! Soulstealer! Wretched crook!"',
	'"Patient is wheezing, shivering and has pale eyes."',
	Global.UnitType.PRIEST]
]

func _ready() -> void:
	var random_dialogue_index: int = randi() % dialogues_array.size()
	
	npc_text_label.text = dialogues_array[random_dialogue_index][0]
	fact_listlabel.text = dialogues_array[random_dialogue_index][1]
	correct_choice = dialogues_array[random_dialogue_index][2]

func choice_check(choice) -> bool:
	if choice == correct_choice:
		#Global.people_cured += 1
		#Global.people_sick -= 3
		SignalBus.play_cured.emit()
	else:
		#Global.people_sick += 2
		SignalBus.play_sick.emit()
	
	return (choice == correct_choice)

func _on_doc_button_pressed() -> void:
	if Global.available_doctors > 0:
		var was_correct := choice_check(Global.UnitType.DOCTOR)
		SignalBus.spawn_unit_request.emit(Global.UnitType.DOCTOR, Global.get_target_location(), was_correct)
		Global.is_currently_in_decision = false
		
		if Global.PAUSE_ON_EVENT:
			get_tree().paused = false
		
		queue_free()
	else:
		SignalBus.play_error.emit()


func _on_priest_button_pressed() -> void:
	if Global.available_priests > 0:
		var was_correct := choice_check(Global.UnitType.PRIEST)
		SignalBus.spawn_unit_request.emit(Global.UnitType.PRIEST, Global.get_target_location(), was_correct)
		Global.is_currently_in_decision = false
		
		if Global.PAUSE_ON_EVENT:
			get_tree().paused = false
		
		queue_free()
	else:
		SignalBus.play_error.emit()


func _on_close_button_down() -> void:
	Global.handle_choice_result(false, Global.HouseType.PEASANT)
	SignalBus.play_sick.emit()
	Global.is_currently_in_decision = false
	if Global.PAUSE_ON_EVENT:
			get_tree().paused = false
	queue_free()
