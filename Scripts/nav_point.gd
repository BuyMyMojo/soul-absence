extends Marker2D
class_name NavPoint

@export var connections: Array[NavPoint]

var debug_sprite: Sprite2D

func _ready() -> void:
	SignalBus.debug_mode_changed.connect(debug_visuals)
	debug_visuals()

func debug_visuals() -> void:
	if Global.debug_mode:
		if !debug_sprite:
			debug_sprite = Sprite2D.new()
			debug_sprite.texture = preload("res://Assets/sprites/DEBUG_NavPoint.png")
			add_child(debug_sprite)
	else:
		if debug_sprite:
			debug_sprite.queue_free()
