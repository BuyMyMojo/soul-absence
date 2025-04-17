extends AudioStreamPlayer

@export var sounds: Array[AudioStream]


func _on_finished() -> void:
	var random_sound: int = Global.rng.randi_range(0, sounds.size()-1)
	
	stream = sounds[random_sound]
