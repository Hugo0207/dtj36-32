extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.game_over.connect(_on_game_over)
	Globals.level_completed.connect(_on_level_completed)
	Globals.player_caught.connect(_on_player_caught)

func get_law_name(law: Globals.Law) -> String:
	return Globals.Law.keys()[law]

func _on_game_over(law: Globals.Law) -> void:
	print("Game over by law: ", get_law_name(law))

func _on_player_caught(law: Globals.Law) -> void:
	print("Player caught by law: ", get_law_name(law))

func _on_level_completed() -> void:
	print("Level completed")
