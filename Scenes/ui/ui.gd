extends Control

#region Variables
@onready var sick_people: ProgressBar = %SickPeople
@onready var cured_people: ProgressBar = %CuredPeople

@onready var sick_people_counter: Label = %SickPeopleCounter
@onready var cured_people_counter: Label = %CuredPeopleCounter

@onready var doctor_counter: Label = %DoctorCounter
@onready var priest_counter: Label = %PriestCounter
#endregion


func _ready() -> void:
	cured_people.max_value = 20 # Change to cured people to win
	sick_people.max_value = Global.population_total
	
	update_ui_metrics()
	SignalBus.update_ui_metrics.connect(update_ui_metrics)

func update_ui_metrics():
	# Access and set the Global variables to the UI metrics
	sick_people.value = Global.people_sick + Global.STARTER_SICK_COUNTER
	sick_people_counter.text = str(Global.people_sick + Global.STARTER_SICK_COUNTER)
	
	cured_people.value = Global.people_cured
	cured_people_counter.text = str(Global.people_cured)
		
	doctor_counter.text = str(Global.available_doctors)
	priest_counter.text = str(Global.available_priests)
