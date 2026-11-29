extends Area2D

@export var DIRECTION: Vector2 = Vector2(0,-1)
const ANGLE: float = deg_to_rad(45)
const COS_ANGLE: float = cos(ANGLE)

@onready var cooldown_timer: Timer = $Cooldown

var enable: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var overlapping_areas = get_overlapping_areas()
	assert(len(overlapping_areas) <= 1)
	
	if overlapping_areas.is_empty():
		return
	
	var overlapping_area = overlapping_areas[0]
	var player: Player = overlapping_area.get_parent()
	
	if player.direction.dot(DIRECTION) > COS_ANGLE:
		catch_player()

func catch_player() -> void:
	if not enable or Globals.Law.ONE_WAY not in LevelManager.level_data.laws:
		return
	enable = false
	cooldown_timer.start()
	print("One-way send player caught")
	Globals.player_caught.emit(Globals.Law.ONE_WAY)

func _on_cooldown_timeout() -> void:
	enable = true
