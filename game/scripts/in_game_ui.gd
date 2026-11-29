class_name InGameUI
extends Control

@onready var timer_label: Label = $TimerLabel
@onready var catch_labels: Control = $CatchLabels
@onready var top_catch_label: RichTextLabel = $CatchLabels/Top
@onready var bottom_catch_label: RichTextLabel = $CatchLabels/Bottom
@onready var objective_label: Label = $ObjectiveLabel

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

func show_catch_text(law: Globals.Law) -> void:
	top_catch_label.text = "You have violated the law: " + Globals.Law.keys()[law] 
	bottom_catch_label.text = "bottom"
	catch_labels.visible = true
	
func hide_catch_text() -> void:
	catch_labels.visible = false
