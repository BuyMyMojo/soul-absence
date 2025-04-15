extends Marker2D
class_name NavPoint

@export var connections: Array[NavPoint]

func _ready() -> void:
	if Global.debug_mode:
		var debug_sprite := Sprite2D.new()
		debug_sprite.texture = preload("res://Assets/sprites/icon.png")
		add_child(debug_sprite)
