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

func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		queue_redraw()

#func _draw() -> void:
	#if Engine.is_editor_hint():
		#var is_selected: bool = (self in EditorInterface.get_selection().get_selected_nodes())
		#if !connections.is_empty() and is_selected:
			#var lines: PackedVector2Array
			#var mini_lines: PackedVector2Array
			#for point in connections:
				#if point:
					#lines.append(to_local(global_position))
					#mini_lines.append(to_local(global_position))
					#lines.append(to_local(point.global_position))
					#mini_lines.append(global_position.direction_to(point.global_position).normalized())
			#
			#if connections.front():
				#draw_multiline(lines, Color.AQUA, 16)
				#draw_multiline(mini_lines, Color.RED, 32)
