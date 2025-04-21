extends Node

const DOOR1_SFX: AudioStream = preload("res://Assets/sfx/door_1.wav")
const DOOR2_SFX: AudioStream = preload("res://Assets/sfx/door_2.wav")

func _ready() -> void:
	SignalBus.play_door.connect(_play_spawn_sound)

func _play_spawn_sound() -> void:
	var audio_player: AudioStreamPlayer = AudioStreamPlayer.new()
	audio_player.bus = "SFX"
	audio_player.stream = DOOR2_SFX
	audio_player.finished.connect(audio_player.queue_free)
	audio_player.autoplay = true
	add_child(audio_player)
