extends CanvasLayer

@onready var _oxygen_bar: ProgressBar = %OxygenBar
@onready var _depth_label: Label = %DepthLabel

var _pulse_tween: Tween


func _ready() -> void:
	OxygenManager.oxygen_changed.connect(_on_oxygen_changed)
	DepthTracker.depth_changed.connect(_on_depth_changed)
	_on_oxygen_changed(OxygenManager.get_current(), OxygenManager.get_max())
	_on_depth_changed(DepthTracker.get_depth())


func _on_oxygen_changed(current: float, maximum: float) -> void:
	_oxygen_bar.max_value = maximum
	_oxygen_bar.value = current
	var ratio := current / maximum if maximum > 0.0 else 0.0
	if ratio < 0.25:
		_start_low_oxygen_pulse()
	else:
		_stop_low_oxygen_pulse()
		_oxygen_bar.modulate = Color.WHITE


func _on_depth_changed(depth: float) -> void:
	_depth_label.text = "Tiefe: %.0f m" % depth


func _start_low_oxygen_pulse() -> void:
	if _pulse_tween and _pulse_tween.is_valid():
		return
	_pulse_tween = create_tween().set_loops()
	_pulse_tween.tween_property(_oxygen_bar, "modulate", Color(1.0, 0.25, 0.25), 0.35)
	_pulse_tween.tween_property(_oxygen_bar, "modulate", Color(1.0, 0.55, 0.55), 0.35)


func _stop_low_oxygen_pulse() -> void:
	if _pulse_tween:
		_pulse_tween.kill()
		_pulse_tween = null
