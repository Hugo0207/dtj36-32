extends Area2D

const DIRECTION = Vector2(0,1)
const ANGLE = deg_to_rad(45)
const COS_ANGLE = cos(ANGLE)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var overlapping_areas = get_overlapping_areas()
	assert(len(overlapping_areas) <= 1)
	
	if overlapping_areas.is_empty():
		return
	
	var overlapping_area = overlapping_areas[0]
	var player: Player = overlapping_area.get_parent()
	
	if player.direction.dot(DIRECTION) < COS_ANGLE:
		Globals.player_caught.emit(Globals.Law.ONE_WAY)
