extends Camera2D

@export var target: Node2D
@export var look_ahead := 42.0
@export var look_speed := 3.0

var _look := Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_callback = Camera2D.CAMERA2D_PROCESS_PHYSICS
	position_smoothing_enabled = true
	position_smoothing_speed = 6.0
	snap_to_target()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if not is_instance_valid(target) or get_tree().paused:
		return
	global_position = target.global_position
	var dir := Vector2.ZERO
	var vel = target.get("velocity")  # null if the target has no velocity
	if vel is Vector2:
		dir = vel.normalized()
	_look = _look.lerp(dir * look_ahead, look_speed * _delta)
	offset = _look

func fit_to_tilemap(layer: TileMapLayer) -> void:
	var used := layer.get_used_rect()
	var cell := layer.tile_set.tile_size
	var top_left := layer.to_global(Vector2(used.position * cell))
	var bottom_right := layer.to_global(Vector2(used.end * cell))
	limit_left = int(top_left.x)
	limit_top = int(top_left.y)
	limit_right = int(bottom_right.x)
	limit_bottom = int(bottom_right.y)

func snap_to_target() -> void:
	global_position = target.global_position
	reset_smoothing()
