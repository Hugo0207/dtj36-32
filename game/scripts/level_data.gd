class_name LevelData
extends Resource

@export var time_to_complete: float = 90.0
@export var level: int = 0
@export var objective_number: int = 1
@export var tries: int = 2
@export var spawn_point: Vector2 = Vector2(0,0)
@export var laws: Array[Globals.Law] = []

func _init(
	in_time_to_complete: float, 
	in_level: int, 
	in_objective_number: int, 
	in_tries: int,
	in_spawn_point: Vector2,
	in_laws: Array[Globals.Law] = []
) -> void:
	time_to_complete = in_time_to_complete
	level = in_level
	objective_number = in_objective_number
	tries = in_tries
	spawn_point = in_spawn_point
	laws = in_laws
