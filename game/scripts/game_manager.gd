extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.game_over.connect(_on_game_over)
	Globals.level_completed.connect(_on_level_completed)

func _on_game_over(law: Globals.Law) -> void:
	pass
	
func _on_level_completed() -> void:
	pass
