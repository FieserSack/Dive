extends CharacterBody2D

enum MovementState { SURFACE, UNDERWATER }

const SURFACE_SPEED := 220.0
const UNDERWATER_SPEED := 180.0
const JUMP_VELOCITY := -380.0
const SWIM_UP_SPEED := -170.0
const SWIM_DOWN_SPEED := 210.0
const SURFACE_GRAVITY := 980.0
const UNDERWATER_GRAVITY := 140.0

@onready var _camera: Camera2D = $Camera2D

var _movement_state: MovementState = MovementState.SURFACE


func _ready() -> void:
	add_to_group("player")
	GameState.set_spawn(global_position)
	DepthTracker.register_player(self)
	OxygenManager.register_player(self)
	OxygenManager.oxygen_depleted.connect(_on_oxygen_depleted)


func _physics_process(delta: float) -> void:
	_update_movement_state()

	var gravity := UNDERWATER_GRAVITY if _movement_state == MovementState.UNDERWATER else SURFACE_GRAVITY
	if not is_on_floor():
		velocity.y += gravity * delta

	var direction := Input.get_axis("move_left", "move_right")
	var speed := UNDERWATER_SPEED if _movement_state == MovementState.UNDERWATER else SURFACE_SPEED
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, 900.0 * delta)

	if _movement_state == MovementState.SURFACE:
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
	else:
		if Input.is_action_pressed("swim_up"):
			velocity.y = SWIM_UP_SPEED
		elif Input.is_action_pressed("swim_down"):
			velocity.y = SWIM_DOWN_SPEED

	move_and_slide()


func _update_movement_state() -> void:
	if global_position.y > DepthTracker.waterline_y:
		_movement_state = MovementState.UNDERWATER
	else:
		_movement_state = MovementState.SURFACE


func _on_oxygen_depleted() -> void:
	global_position = GameState.get_spawn()
	velocity = Vector2.ZERO
	OxygenManager.reset_to_full()


func set_camera_limits(left: float, top: float, right: float, bottom: float) -> void:
	_camera.limit_left = int(left)
	_camera.limit_top = int(top)
	_camera.limit_right = int(right)
	_camera.limit_bottom = int(bottom)
	_camera.limit_smoothed = true
