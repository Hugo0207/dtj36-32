extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globals.level_datas.is_empty():
		print("ERROR: EMPTY LEVEL DATAS")
	LevelManager.start_level(Globals.level_datas[0], false)
