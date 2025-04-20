extends Control

@onready var npc_name_label: Label = %NpcNameLabel
@onready var npc_text_label: Label = %NpcTextLabel
@onready var fact_listlabel: Label = %FactListlabel

var correct_choice: int 

var dialogues_array: Array = [
	["Help... I can't feel my legs...",
	"The patient does not seem to be able to walk, and their eyes are turning pale.",
	Global.UnitType.PRIEST],
]

func _ready() -> void:
	var random_dialogue_index: int = randi() % dialogues_array.size()
	
	npc_text_label.text = dialogues_array[random_dialogue_index][0]
	fact_listlabel.text = dialogues_array[random_dialogue_index][1]
	correct_choice = dialogues_array[random_dialogue_index][2]
	
	visible = false

func _on_doc_button_pressed() -> void:
	#print("Doctor chosen")
	if correct_choice == Global.UnitType.DOCTOR:
		print('true!!!!')
	else:
		print('womp womp')
	
	visible = false


func _on_priest_button_pressed() -> void:
	#print("Priest chosen")
	if correct_choice == Global.UnitType.PRIEST:
		print('lesgo!!!!')
	else:
		print('wompity womp')
		
	visible = false
