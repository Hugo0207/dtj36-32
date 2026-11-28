class_name ObjectiveManager
extends Node

signal timer_update(int)

@onready var timer: Timer = $ObjectiveTimer

@export var time_to_complete: float
@export var possible_objectives: Array[Objective]
@export_range(1, 10) var objective_number: int = 1
@export var tries_left: int = 2

var todo_list: Array[Objective]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	Globals.player_caught.connect(_on_player_caught)
	pick_objectives()
	timer.start(time_to_complete)

func pick_objectives() -> void:
	var pool := possible_objectives.duplicate()
	var last_picked_objective: Objective
	if pool.is_empty() :
		print("EMPTY ARRAY")
		return
	for idx in range(objective_number):
		var picked_objective: Objective
		picked_objective = pool.pick_random()
		todo_list.append(picked_objective)
		pool.erase(picked_objective)
		if idx > 0:
			pool.append(last_picked_objective)
		last_picked_objective = picked_objective
		
	if todo_list.is_empty():
		return
	todo_list[0].set_active(true)
	todo_list[0].objective_completed.connect(_on_objective_completed)

func _process(delta: float) -> void:
	timer_update.emit(ceili(timer.time_left))
	

func _on_objective_completed() -> void:
	todo_list.remove_at(0)
	if todo_list.is_empty():
		Globals.level_completed.emit()
		return
	var current := todo_list[0]
	current.objective_completed.connect(_on_objective_completed, CONNECT_ONE_SHOT)
	current.set_active(true)

func _on_objective_timer_timeout() -> void:
	Globals.game_over.emit(Globals.HARD_WORK)

func _on_player_caught(law: Globals.Law) -> void:
	tries_left -= 1
	if tries_left == 0:
		Globals.game_over.emit(law)
