class_name InGameUI
extends Control

@onready var timer_label: Label = $TimerLabel
@onready var pizza_rect: TextureRect = $Pizza
@onready var catch_labels: Control = $CatchLabels
@onready var top_catch_label: RichTextLabel = $CatchLabels/Top
@onready var bottom_catch_label: RichTextLabel = $CatchLabels/Bottom
@onready var objective_label: Label = $ObjectiveLabel
@onready var game_over: Control = $GameOver
@onready var button_sfx: AudioStreamPlayer2D = $ButtonSfx
@onready var arrow_anchor: Control = $ArrowAnchor

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	LevelManager.timer_update.connect(update_timer_label)
	LevelManager.objective_update.connect(update_objective_label)

func update_timer_label(time_in_sec: int) -> void:
	var minute_text := time_in_sec/60
	var second_text := time_in_sec%60 
	timer_label.text = "%02d:%02d" % [minute_text, second_text]

func update_objective_label() -> void:
	var found: int = LevelManager.level_data.objective_number - len(LevelManager.todo_list)
	objective_label.text = "%d/%d" % [found, LevelManager.level_data.objective_number]
	pass

func hide_hud() -> void:
	arrow_anchor.visible = false
	timer_label.visible = false
	pizza_rect.visible = false
	objective_label.visible = false

func show_hud() -> void:
	arrow_anchor.visible = true
	timer_label.visible = true
	pizza_rect.visible = true
	objective_label.visible = true

func show_catch_text(law: Globals.Law) -> void:
	top_catch_label.text = "You violated the " + Globals.LAW_NAMES[law] + " Law."
	bottom_catch_label.text = "Quickly sent to prison, you never delivered pizza again..."
	catch_labels.visible = true
	
func hide_catch_text() -> void:
	catch_labels.visible = false


func load_game_scene(path: String) -> void:
	get_tree().change_scene_to_file(path)
	
func _on_retry_button_pressed() -> void:
	LevelManager.stop_siren()
	button_sfx.play()
	await button_sfx.finished
	load_game_scene("res://scenes/game.tscn")

func _on_main_menu_button_pressed() -> void:
	LevelManager.stop_siren()
	button_sfx.play()
	await button_sfx.finished
	load_game_scene("res://scenes/main_menu.tscn")
