extends Node
## Persistenter Spielzustand (Spawn, Checkpoints ab Phase 2).

var spawn_position: Vector2 = Vector2.ZERO


func set_spawn(position: Vector2) -> void:
	spawn_position = position


func get_spawn() -> Vector2:
	return spawn_position
