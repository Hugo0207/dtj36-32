extends AnimationPlayer

@export var camera: Camera2D
@export var player: Player
@export var in_game_ui: InGameUI

var law: Globals.Law

func _ready() -> void:
	Globals.player_caught.connect(_on_player_caught)

func reset_camera_offset() -> void:
	var tween = create_tween()
	tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(camera, "offset", Vector2.ZERO, 2)

func reset_player_speed() -> void:
	player.speed = 0.0

func show_text() -> void:
	in_game_ui.hide_hud()
	in_game_ui.show_catch_text(law)

func hide_text() -> void:
	in_game_ui.hide_catch_text()

func show_game_over() -> void:
	in_game_ui.game_over.visible = true

func _on_player_caught(law: Globals.Law) -> void:
	self.law = law
	play("caught")
	Globals.player_caught.disconnect(_on_player_caught)
