extends Node

signal debug_mode_changed
signal spawn_unit_request(type: Global.UnitType, target_location: Vector2, was_correct: bool, house_type: Global.HouseType)

signal event_pin_clicked(name: String, target_pos: Vector2, house_type: Global.HouseType)

signal update_ui_metrics

signal play_cured
signal play_sick
signal play_error
signal play_door

signal updated_scores
