extends Node

@export var possible_objectives: Array[Objective]
@export_range(1, 10) var objective_to_complete: int

var todo_list: Array[Objective]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var pool := possible_objectives.duplicate()
	var last_picked_objective: Objective
	if pool.is_empty() :
		print("EMPTY ARRAY")
		return
	for idx in range(objective_to_complete):
		var picked_objective: Objective
		picked_objective = pool.pick_random()
		todo_list.append(picked_objective)
		pool.erase(picked_objective)
		if idx > 0:
			pool.append(last_picked_objective)
		last_picked_objective = picked_objective
	
	if len(todo_list) == 0:
		return
	
	todo_list[0].set_active(true)
	todo_list[0].objective_completed.connect(_on_objective_completed)

func _activate_next() -> void:
	if todo_list.is_empty():
		print("LEVEL COMPLETED")
		return
	var current := todo_list[0]
	current.objective_completed.connect(_on_objective_completed, CONNECT_ONE_SHOT)
	current.set_active(true)

func _on_objective_completed() -> void:
	print("OBJECTIVE COMPLETED")
	todo_list.remove_at(0)
	_activate_next()
