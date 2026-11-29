extends Area2D


@onready var cooldown_timer: Timer = $Cooldown

var enable: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var overlapping_areas = get_overlapping_areas()
	assert(len(overlapping_areas) <= 1)
	
	if overlapping_areas.is_empty():
		return
	
	
	var overlapping_area = overlapping_areas[0]
	var player: Player = overlapping_area.get_parent()
	await get_tree().create_timer(0.5).timeout
	catch_player()

func catch_player() -> void:
	if not enable or Globals.Law.GRASS not in LevelManager.level_data.laws:
		return
	enable = false
	cooldown_timer.start()
	print("GRASS send player caught")
	Globals.player_caught.emit(Globals.Law.GRASS)

func _on_cooldown_timeout() -> void:
	enable = true
