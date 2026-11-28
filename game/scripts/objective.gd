class_name Objective
extends Node2D

signal objective_completed

@export var outline_color: Color
@export_range(0,10) var outline_width: float

var is_active := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Client.set_instance_shader_parameter("color",outline_color)
	$Client.set_instance_shader_parameter("width",0.0)

func set_active(active: bool) -> void:
	is_active = active
	$Client.set_instance_shader_parameter("width", outline_width if active else 0.0)

func _on_player_entered(area: Area2D) -> void:
	var player = area.get_parent() as Player
	if area.name == "HitBox" && is_active == true:
		objective_completed.emit()
		set_active(false)
