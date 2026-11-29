class_name Objective
extends Node2D

signal objective_completed

@onready var client: AnimatedSprite2D = $Body/Client

@export var outline_color: Color
@export_range(0,10) var outline_width: float
@export var levels: Array[int] = []
@onready var reward: AudioStreamPlayer = $"../../Audio/Reward"

var is_active := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	client.set_instance_shader_parameter("color",outline_color)
	client.set_instance_shader_parameter("width",0.0)
	client.play("Idle"+str(randi_range(1,6)))
	

func set_active(active: bool) -> void:
	is_active = active
	client.set_instance_shader_parameter("width", outline_width if active else 0.0)
	
func _on_player_entered(area: Area2D) -> void:
	var player = area.get_parent() as Player
	if area.name == "HitBox" && is_active == true:
		objective_completed.emit()
		reward.play()
		set_active(false)
