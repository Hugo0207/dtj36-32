extends Node

signal timer_update(int)
signal objective_update()

@onready var timer: Timer = $ObjectiveTimer
@onready var police_siren: AudioStreamPlayer = $PoliceSiren
@onready var game_over_sound: AudioStreamPlayer = $GameOverSound
@onready var decree: AudioStreamPlayer = $Decree

var level_data: LevelData

var todo_list: Array[Objective]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.player_caught.connect(_on_player_caught)
	Globals.klaxon.connect(_on_klaxon)
	Globals.level_started.connect(_on_level_started)
	Globals.lean_left.connect(_on_left_lean)
	
func start_level(in_level_data: LevelData, in_teleport_player: bool) -> void:
	level_data = in_level_data
	if in_teleport_player:
		GameManager.player.position = level_data.spawn_point
		GameManager.player.direction = Vector2(-1,0)
		GameManager.player.speed = 0.0
	await get_tree().process_frame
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
	Globals.player_caught.emit(Globals.Law.HARD_WORK)

func _on_klaxon() -> void:
	if Globals.Law.KLAXON not in LevelManager.level_data.laws:
		return
	Globals.player_caught.emit(Globals.Law.KLAXON)
	
func _on_left_lean() -> void:
	if Globals.Law.LEAN_LEFT not in LevelManager.level_data.laws:
		return
	Globals.player_caught.emit(Globals.Law.LEAN_LEFT)
	
func _on_player_caught(law: Globals.Law) -> void:
	timer.stop()
	if police_siren.finished:
		police_siren.play()

func _on_level_started(_level_data: LevelData) -> void:
	police_siren.stop()
