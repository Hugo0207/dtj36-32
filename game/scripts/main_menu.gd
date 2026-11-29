extends Control

@onready var button_sfx: AudioStreamPlayer2D = $ButtonSfx
@onready var title_container: VBoxContainer = $TitleContainer
@onready var help_scene: Control = $HelpScene

func _on_play_button_pressed() -> void:
	title_container.visible = false
	button_sfx.play()
	await button_sfx.finished
	load_game_scene()

func load_game_scene() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")
	
func _on_how_to_play_button_pressed() -> void:
	button_sfx.play()
	title_container.visible = false
	await 0.1
	help_scene.visible = true
	
func _on_back_button_pressed() -> void:
	button_sfx.play()
	help_scene.visible = false
	await 0.1
	title_container.visible = true
