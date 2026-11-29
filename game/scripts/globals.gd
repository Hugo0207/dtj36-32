extends Node

enum Transport {SCOOTER, BIKE}
enum Law {HARD_WORK, ONE_WAY, KLAXON, LEAN_LEFT, GRASS, POLLUTION}

func get_law_name(law: Globals.Law) -> String:
	return Globals.Law.keys()[law]

signal player_caught(law: Law)
signal level_completed
signal game_completed
signal level_started(level_data: LevelData)
signal klaxon
signal lean_left

const LAW_TEXTS := {
	Law.HARD_WORK: "Be late for a pizza delivery.",
	Law.ONE_WAY: "Take a one way street the wrong way.",
	Law.KLAXON: "Honking.",
	Law.LEAN_LEFT: "Leaning to the left.",
	Law.GRASS: "Driving on grass.",
	Law.POLLUTION: "Polluting.",
}

const LAW_NAMES := {
	Law.HARD_WORK: "Hardwork",
	Law.ONE_WAY: "One-way",
	Law.KLAXON: "Honk",
	Law.LEAN_LEFT: "Left leaning",
	Law.GRASS: "Grass driving",
	Law.POLLUTION: "Anti-pollution",
}

var level_datas: Array[LevelData] = [
	LevelData.new(120.0,0,2,Vector2(-690.0,811.0), [Law.HARD_WORK]), 
	LevelData.new(120.0,1,3,Vector2(-690.0,811.0), [Law.HARD_WORK, Law.ONE_WAY]),
	LevelData.new(100.0,2,3,Vector2(-690.0,811.0), [Law.HARD_WORK, Law.ONE_WAY, Law.GRASS]), 
	LevelData.new(90.0,3,4,Vector2(-690.0,811.0), [Law.HARD_WORK, Law.ONE_WAY, Law.GRASS]),
	LevelData.new(100.0,4,5,Vector2(-690.0,811.0), [Law.HARD_WORK, Law.ONE_WAY, Law.GRASS, Law.KLAXON]),
	LevelData.new(90.0,5,5,Vector2(-690.0,811.0), [Law.HARD_WORK, Law.ONE_WAY, Law.GRASS, Law.KLAXON]),
	LevelData.new(90.0,6,5,Vector2(-690.0,811.0), [Law.HARD_WORK, Law.ONE_WAY, Law.GRASS, Law.KLAXON, Law.LEAN_LEFT]),
	LevelData.new(3600.0,7,1,Vector2(-690.0,811.0), [Law.HARD_WORK, Law.ONE_WAY, Law.GRASS, Law.KLAXON, Law.LEAN_LEFT, Law.POLLUTION])
]

func _ready():
	seed(67)
