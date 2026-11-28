extends AnimatedSprite2D

var goal: Node2D
var goalPosition: Vector2


func pointTo(target: Node2D) -> void:
	if not is_instance_valid(target):
		return
		
	goalPosition = target.global_position
	look_at(goalPosition)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#code de sauvetage si on trouve pas le target? genre la fleche apparait pas dans ce cas
	
	pointTo(goal)
