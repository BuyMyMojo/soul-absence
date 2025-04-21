extends Marker2D
class_name NavPoint

@export var connections: Array[NavPoint] = []

@export var debug_texture: Texture2D = preload("res://Assets/sprites/DEBUG/DEBUG_NavPoint.png")
var debug_sprite: Sprite2D

var point_index: int = -1

func set_point_index(x: int) -> void:
	point_index = x
	if Global.debug_mode:
		var text: Label = Label.new()
		text.text = str(point_index)
		add_child(text)

func get_point_index() -> int:
	return point_index

func _ready() -> void:
	if !Engine.is_editor_hint():
		# Handle In Game
		SignalBus.debug_mode_changed.connect(debug_visuals)
		debug_visuals()

func debug_visuals() -> void:
	if Global.debug_mode:
		if !debug_sprite:
			debug_sprite = Sprite2D.new()
			debug_sprite.texture = debug_texture
			add_child(debug_sprite)
	else:
		if debug_sprite:
			debug_sprite.queue_free()
