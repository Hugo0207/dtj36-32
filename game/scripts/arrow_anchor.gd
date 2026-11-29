extends Control

@export var character: Node2D

@export var hover: float = 40.0
@onready var arrow: AnimatedSprite2D = $Arrow
 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	arrow.play() 
	arrow.position = Vector2.ZERO

func is_on_screen(world_pos : Vector2) -> bool:
	# check objective position compared to cam and then return if it is on cam
	var screen_pos := get_viewport().get_canvas_transform() * world_pos
	return get_viewport_rect().has_point(screen_pos)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		
	if LevelManager.todo_list.is_empty() or get_tree().paused:
		visible = false
		return
		
	character = GameManager.player
	visible = true
	
	var edge_gap: float = 80.0
	var screen_pos = character.get_global_transform_with_canvas().origin
	var objective_pos := LevelManager.todo_list[0].global_position
	var objective_screen := get_viewport().get_canvas_transform() * objective_pos
	var screen_size := get_viewport_rect().size
	
	var target_pos: Vector2
	var target_rot: float
	
	if is_on_screen(objective_pos):
		# hover over the objective
		target_rot = PI / 2
		target_pos = objective_screen + Vector2(0, -hover)
		
	else:
		#point outside of screen
		var center := screen_size / 2.0
		var dir := objective_screen - center
		var half := center - Vector2(edge_gap, edge_gap)
		var t:= INF
		if dir.x != 0.0:
			t = min(t, half.x / abs(dir.x))
		if dir.y != 0.0:
			t = min(t, half.y / abs(dir.y))
		target_pos = center+dir*t
		target_rot = dir.angle()
		
	var w = 1.0
	global_position = global_position.lerp(target_pos, w)
	arrow.rotation = lerp_angle(arrow.rotation, target_rot, w)
	
	
	
