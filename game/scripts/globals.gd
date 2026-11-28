extends Node

enum Transport {SCOOTER, BIKE}
enum Law {HARD_WORK, ONE_WAY}

signal player_caught(law: Law)
signal level_completed
signal game_over(law: Law)
