extends Node

var current_level: int = 0
var player: Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.game_over.connect(_on_game_over)
	Globals.level_completed.connect(_on_level_completed)
	LevelManager.start_level(Globals.level_datas[current_level], false)

func _on_game_over(law: Globals.Law) -> void:
	print("Game over by law: ", Globals.get_law_name(law))

func _on_level_completed() -> void:
	print("Level completed")
	current_level += 1
	if current_level >= len(Globals.level_datas):
		print("Game completed")
		Globals.game_completed.emit()
		return
	LevelManager.start_level(Globals.level_datas[current_level], true)
