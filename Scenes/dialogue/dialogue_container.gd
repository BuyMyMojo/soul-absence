extends Control

@onready var npc_name_label: Label = %NpcNameLabel
@onready var npc_text_label: Label = %NpcTextLabel
@onready var fact_listlabel: Label = %FactListlabel
@onready var mouse_over_sound: AudioStreamPlayer = $MouseOverSound

var correct_choice: int 

@onready var doc_button: TextureButton = $MarginContainer/HBoxContainer/VBoxContainer2/HBoxContainer/DocButton
@onready var priest_button: TextureButton = $MarginContainer/HBoxContainer/VBoxContainer2/HBoxContainer/PriestButton
@onready var close_btn: TextureButton = $MarginContainer/HBoxContainer/MarginContainer/Close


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
	Global.UnitType.PRIEST],
	
	['"I.. think I\'m going to be sick"',
	'"The patient is a vibrant shade of green and is dry heaving"',
	Global.UnitType.DOCTOR
	],
	
	['"Do you have any soup?"',
	'"This kind old lady has the sniffles"',
	Global.UnitType.DOCTOR
	],
	
	['"Have some candy"',
	'"This kind old lady is staring into the corner holding out a rock to no one"',
	Global.UnitType.PRIEST
	],
	
	['"Where... am I?"',
	'"The patient is walking in circles on the street"',
	Global.UnitType.PRIEST
	],
	
	['"Do you have a news paper I could borrow?"',
	'"The patient asked you calmly but they are covered in bruises"',
	Global.UnitType.PRIEST
	],
	
	['"It\'s a bit cold in here, could you light my fire please?"',
	'"Every cold breath of the patient\'s is visible from how cold their body is"',
	Global.UnitType.PRIEST
	],
	
	# 🏳️‍🌈🏳️‍🌈🏳️‍🌈
	['"Please call my wife! I need her!"',
	'"The patient\'s leg is barely attached, she is struggling to stay concious"',
	Global.UnitType.DOCTOR
	],
	
	['"Please call my husband! I need him!"',
	'"The patient\'s leg is barely attached, he is struggling to stay concious"',
	Global.UnitType.DOCTOR
	],
	# 🏳️‍🌈🏳️‍🌈🏳️‍🌈
	
	['"Filthy soulstealer..."',
	'"The patient clutches their arm while rocking back and forth"',
	Global.UnitType.PRIEST
	],
	
	['"(A low growl is coming from the patient.)"',
	'"The patient very slowly approaches while shivering"',
	Global.UnitType.PRIEST
	],
	
	['"This iron stuff tastes terrible..."',
	'"The patient is having coughing fits resulting in blood"',
	Global.UnitType.DOCTOR
	],
	
	['"how do you supose they breath in those masks?"',
	'"The patient is cold to the touch"',
	Global.UnitType.PRIEST
	],
]

func _ready() -> void:
	var super_hard_roll: int = randi() % 10000
	
	# egg 4
	if super_hard_roll == 1234:
		npc_text_label.text = "Do you wanna have a bad time?"
		fact_listlabel.text = "It's... a skeleton with a blue eye?"
		correct_choice = Global.UnitType.PRIEST
	else:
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


func _on_button_mouse_entered() -> void:
	mouse_over_sound.play()

enum TARGET_BUTTON {DOCTOR, PRIEST, CLOSE}

func _on_button_mouse_entered_style(target: TARGET_BUTTON) -> void:
	match target:
		TARGET_BUTTON.DOCTOR:
			doc_button.modulate = Color.from_rgba8(200, 200, 200, 255)
		TARGET_BUTTON.PRIEST:
			priest_button.modulate = Color.from_rgba8(200, 200, 200, 255)
		TARGET_BUTTON.CLOSE:
			close_btn.modulate = Color.from_rgba8(200, 200, 200, 255)

func _on_button_mouse_exit_style(target: TARGET_BUTTON) -> void:
	match target:
		TARGET_BUTTON.DOCTOR:
			doc_button.modulate = Color.WHITE
		TARGET_BUTTON.PRIEST:
			priest_button.modulate = Color.WHITE
		TARGET_BUTTON.CLOSE:
			close_btn.modulate = Color.WHITE
