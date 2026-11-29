class_name InGameUI
extends Control

@onready var timer_label: Label = $TimerLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	LevelManager.timer_update.connect(update_timer_label)

func update_timer_label(time_in_sec: int) -> void:
	var minute_text := time_in_sec/60
	var second_text := time_in_sec%60 
	timer_label.text = "%02d:%02d" % [minute_text, second_text]
