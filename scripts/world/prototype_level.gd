extends Node2D

@export var waterline_y: float = 280.0

@export var world_bounds: Rect2 = Rect2(-64, -64, 2400, 3200)

@onready var _player: CharacterBody2D = $Player
@onready var _depth_background: ColorRect = $DepthBackground
@onready var _parallax_far: Parallax2D = $ParallaxFar
@onready var _parallax_mid: Parallax2D = $ParallaxMid
@onready var _parallax_near: Parallax2D = $ParallaxNear
@onready var _terrain: TileMapLayer = $Terrain
@onready var _waterline_visual: ColorRect = $WaterlineVisual

const _TILE_SOURCE := 0
const _TILE_ATLAS := Vector2i(0, 0)


func _ready() -> void:
	_paint_terrain()
	_waterline_visual.position.y = waterline_y
	_waterline_visual.size.x = world_bounds.size.x + 128.0

	DepthTracker.set_waterline(waterline_y)
	DepthTracker.depth_changed.connect(_on_depth_changed)

	if OxygenManager.config == null:
		var cfg := load("res://config/oxygen.tres") as OxygenConfig
		OxygenManager.set_config(cfg)

	_player.set_camera_limits(
		world_bounds.position.x,
		world_bounds.position.y,
		world_bounds.position.x + world_bounds.size.x,
		world_bounds.position.y + world_bounds.size.y
	)

	_on_depth_changed(0.0)


func _on_depth_changed(depth: float) -> void:
	if _depth_background.material:
		_depth_background.material.set_shader_parameter("depth", depth)

	var t := clampf(depth / 600.0, 0.0, 1.0)
	_parallax_far.modulate = Color(1.0, 1.0, 1.0, 1.0 - t * 0.15)
	_parallax_mid.modulate = Color(1.0 - t * 0.1, 1.0 - t * 0.05, 1.0, 1.0)
	_parallax_near.modulate = Color(1.0 - t * 0.2, 1.0 - t * 0.15, 1.0 - t * 0.05, 1.0)


func _paint_terrain() -> void:
	# Oberflächen-Plattform (Tile-Y=18 entspricht ca. Y=288 bei 16px-Tiles)
	for x in range(-3, 40):
		_terrain.set_cell(Vector2i(x, 18), _TILE_SOURCE, _TILE_ATLAS)

	# Unterwasser-Plattformen und Höhlenweg
	for x in range(5, 18):
		_terrain.set_cell(Vector2i(x, 28), _TILE_SOURCE, _TILE_ATLAS)
	for x in range(20, 32):
		_terrain.set_cell(Vector2i(x, 36), _TILE_SOURCE, _TILE_ATLAS)
	for x in range(8, 14):
		_terrain.set_cell(Vector2i(x, 44), _TILE_SOURCE, _TILE_ATLAS)
	for x in range(16, 28):
		_terrain.set_cell(Vector2i(x, 52), _TILE_SOURCE, _TILE_ATLAS)
	for x in range(4, 12):
		_terrain.set_cell(Vector2i(x, 60), _TILE_SOURCE, _TILE_ATLAS)
	for x in range(22, 35):
		_terrain.set_cell(Vector2i(x, 68), _TILE_SOURCE, _TILE_ATLAS)
	for x in range(10, 22):
		_terrain.set_cell(Vector2i(x, 76), _TILE_SOURCE, _TILE_ATLAS)

	# Seitenwände (begrenzte Spielwelt)
	for y in range(18, 80):
		_terrain.set_cell(Vector2i(-3, y), _TILE_SOURCE, _TILE_ATLAS)
		_terrain.set_cell(Vector2i(39, y), _TILE_SOURCE, _TILE_ATLAS)
