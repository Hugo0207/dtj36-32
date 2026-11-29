class_name Player
extends CharacterBody2D

@export_range(0, 5000) var max_speed: float = 300
@export_range(0, 5000) var acceleration_strength: float = 200
@export_range(0, 5000) var deceleration_strength: float = 800
@export_range(0, 5000) var break_strength: float = 1000
@export_range(0, 5000) var speed_maniability_decay: float = 10
@export_range(0, 5000) var maniability_debuf: float = 100
@export_range(0, 500) var maniability: float = 300
@onready var klaxon: AudioStreamPlayer = $"../Audio/Klaxon"

@export var transport: Globals.Transport

@onready var sprite: AnimatedSprite2D = $Sprite

var speed: float
var direction: Vector2 = Vector2(-1, 0)

func set_transport(transport: Globals.Transport) -> void:
	transport = transport

#func calculate_direction(tMean: Transport) -> Vector2:
	#var direction
	#match tMean:
		#Transport.SCOOTER:
			#return Input.get_vector("scooter_left", "scooter_right", "scooter_up", "scooter_down").normalized()
		#Transport.BIKE:
			#return Vector2(0, 0)
	#return Vector2(0,0)
	
func changeAnimation(animName: String) -> void:
	sprite.play(animName)

func _ready() -> void:
	GameManager.player = self

func _physics_process(delta: float) -> void:
	var tangential_input: float = Input.get_axis("scooter_down", "scooter_up")
	var normal_input: float = Input.get_axis("scooter_left", "scooter_right")
	
	if Input.is_action_just_pressed("scooter_left"):
		Globals.lean_left.emit()
	
	if Input.is_action_just_pressed("klaxon"):
		if !(klaxon.playing):
			klaxon.play()
		Globals.klaxon.emit()
	
	if Input.is_action_just_pressed("scooter_up") and Globals.Law.POLLUTION in LevelManager.level_data.laws:
		await get_tree().create_timer(0.5).timeout
		Globals.player_caught.emit(Globals.Law.POLLUTION)
	
	var tangential_acceleration: float
	if tangential_input > 0.0:
		tangential_acceleration = acceleration_strength
	elif tangential_input < 0.0:
		tangential_acceleration = -break_strength
	else:
		tangential_acceleration = -deceleration_strength
	
	var normal_acceleration = maniability * normal_input / (maniability_debuf + speed/speed_maniability_decay)
	
	speed += tangential_acceleration * delta
	speed = clampf(speed, 0, max_speed)
	
	direction = direction.rotated(normal_acceleration * delta)
	
	velocity = speed * direction
	var angle = direction.angle()
	
	if angle<-PI/3 and angle>(-2*PI/3):
		rotation = angle+(PI/2)
		changeAnimation('Up')
	if angle<(-2*PI/3) or angle>(2*PI/3):
		rotation = angle + PI
		changeAnimation('Left')
	if angle<(2*PI/3) and angle>(PI/3):
		rotation = angle-(PI/2)
		changeAnimation('Down')
	if angle>(-PI/3) and angle<(PI/3):
		rotation = angle
		changeAnimation('Right')
	
	move_and_slide()
