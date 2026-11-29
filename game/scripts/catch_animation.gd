extends AnimationPlayer

@export var camera: Camera2D
@export var player: Player
@export var in_game_ui: InGameUI

var law: Globals.Law

func _ready() -> void:
	Globals.player_caught.connect(_on_player_caught)

func pause_game() -> void:
	print("Paused game")
	get_tree().paused = true

func resume_game() -> void:
	print("Resume game")
	get_tree().paused = false

func reset_camera_offset() -> void:
	var tween = create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(camera, "offset", Vector2.ZERO, 2)

func reset_player_speed() -> void:
	player.speed = 0.0

func show_text() -> void:
	in_game_ui.show_catch_text(law)

func hide_text() -> void:
	in_game_ui.hide_catch_text()

func _on_player_caught(law: Globals.Law) -> void:
	print("Player animation caught")
	self.law = law
	play("caught")
