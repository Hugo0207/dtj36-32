extends Node

signal timer_update(int)
signal objective_update()

@onready var timer: Timer = $ObjectiveTimer

var level_data: LevelData

var todo_list: Array[Objective]
var tries_left: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.player_caught.connect(_on_player_caught)

func start_level(in_level_data: LevelData, in_teleport_player: bool) -> void:
	level_data = in_level_data
	if in_teleport_player:
		GameManager.player.position = level_data.spawn_point
	await get_tree().process_frame
	tries_left = level_data.tries
	todo_list.clear()
	pick_objectives(find_possible_objectives())
	Globals.level_started.emit(level_data)
	objective_update.emit()
	timer.start(level_data.time_to_complete)

func find_possible_objectives() -> Array[Objective]:
	var objectives: Array[Objective] = []
	var root := get_tree().current_scene
	for node in root.find_children("*", "Node2D", true, false):
		if node is Objective and node.levels.has(level_data.level):
			objectives.append(node)
	return objectives

func pick_objectives(possible_objectives: Array[Objective]) -> void:
	var pool := possible_objectives.duplicate()
	var last_picked_objective: Objective
	if pool.is_empty() :
		print("ERROR: EMPTY POOL")
		return
	for idx in range(level_data.objective_number):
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
	todo_list[0].objective_completed.connect(_on_objective_completed, CONNECT_ONE_SHOT)

func _process(delta: float) -> void:
	timer_update.emit(ceili(timer.time_left))
	
func _on_objective_completed() -> void:
	todo_list.remove_at(0)
	objective_update.emit()
	if todo_list.is_empty():
		Globals.level_completed.emit()
		return
	var current := todo_list[0]
	current.objective_completed.connect(_on_objective_completed, CONNECT_ONE_SHOT)
	current.set_active(true)

func _on_objective_timer_timeout() -> void:
	Globals.game_over.emit(Globals.Law.HARD_WORK)

func _on_player_caught(law: Globals.Law) -> void:
	print("Player caught by law: ", Globals.get_law_name(law))
	tries_left -= 1
	
	if tries_left == 0:
		print("Game over")
		Globals.game_over.emit(law)
	else:
		pass
