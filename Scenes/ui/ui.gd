extends Control

@onready var sick_people: ProgressBar = %SickPeople
@onready var cured_people: ProgressBar = %CuredPeople
@onready var money_counter: Label = %MoneyCounter


func _ready() -> void:
	# Access and set the Global variables to the UI metrics
	sick_people.max_value = Global.population_total
	sick_people.value = Global.people_sick + 15
	cured_people.value = Global.people_cured
	money_counter.text = str(Global.current_money)
	
