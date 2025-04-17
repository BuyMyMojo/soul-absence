extends Control

#region Variables
@onready var sick_people: ProgressBar = %SickPeople
@onready var cured_people: ProgressBar = %CuredPeople
@onready var money_counter: Label = %MoneyCounter

@onready var doctor_counter: Label = %DoctorCounter
@onready var priest_counter: Label = %PriestCounter

@onready var dialogue_container: Control = %DialogueContainer # Will contain one dialog at a time
#endregion


func _ready() -> void:
	# Access and set the Global variables to the UI metrics
	sick_people.max_value = Global.population_total
	sick_people.value = Global.people_sick + 15
	
	cured_people.max_value = 20 # Change to cured people to win
	cured_people.value = Global.people_cured
	
	money_counter.text = str(Global.current_money)
	
	doctor_counter.text = str(Global.available_doctors)
	priest_counter.text = str(Global.available_priests)
