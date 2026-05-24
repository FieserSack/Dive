extends Node
## Sauerstoff-Verbrauch, Auffüllen und Tod bei 0 %.

signal oxygen_changed(current: float, maximum: float)
signal oxygen_depleted

var config: OxygenConfig

var _current: float = 100.0
var _max: float = 100.0
var _player: Node2D
var _depleted_emitted: bool = false


func _ready() -> void:
	if config == null:
		config = load("res://config/oxygen.tres") as OxygenConfig
	_apply_config_defaults()


func set_config(new_config: OxygenConfig) -> void:
	config = new_config
	_apply_config_defaults()
	oxygen_changed.emit(_current, _max)


func register_player(player: Node2D) -> void:
	_player = player


func get_current() -> float:
	return _current


func get_max() -> float:
	return _max


func refill(amount: float) -> void:
	_current = minf(_max, _current + amount)
	_depleted_emitted = false
	oxygen_changed.emit(_current, _max)


func reset_to_full() -> void:
	_current = _max
	_depleted_emitted = false
	oxygen_changed.emit(_current, _max)


func _process(delta: float) -> void:
	if config == null or _player == null:
		return

	if not DepthTracker.is_player_underwater():
		_current = _max
		_depleted_emitted = false
		oxygen_changed.emit(_current, _max)
		return

	var depth := DepthTracker.get_depth()
	var drain := config.base_drain_rate * (1.0 + depth * config.depth_factor)
	_current = maxf(0.0, _current - drain * delta)
	oxygen_changed.emit(_current, _max)

	if _current <= 0.0 and not _depleted_emitted:
		_depleted_emitted = true
		oxygen_depleted.emit()


func _apply_config_defaults() -> void:
	if config:
		_max = config.max_oxygen
	else:
		_max = 100.0
	_current = _max
