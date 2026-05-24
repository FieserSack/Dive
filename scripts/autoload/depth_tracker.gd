extends Node
## Berechnet Tiefe relativ zur Wasserlinie des aktuellen Levels.

signal depth_changed(depth: float)

var waterline_y: float = 0.0
var current_depth: float = 0.0

var _player: Node2D


func set_waterline(y: float) -> void:
	waterline_y = y
	_update_depth()


func register_player(player: Node2D) -> void:
	_player = player
	_update_depth()


func get_depth() -> float:
	return current_depth


func is_player_underwater() -> bool:
	if _player == null:
		return false
	return _player.global_position.y > waterline_y


func _process(_delta: float) -> void:
	_update_depth()


func _update_depth() -> void:
	if _player == null:
		return
	var new_depth := maxf(0.0, waterline_y - _player.global_position.y)
	if is_equal_approx(new_depth, current_depth):
		return
	current_depth = new_depth
	depth_changed.emit(current_depth)
