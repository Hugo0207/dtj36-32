class_name Obstacle
extends CharacterBody2D

@export var end: Vector2
@export var speed: float
@export var tolerance: float
@export var obstacle_name: String
@export var model_nb: int

@onready var sprite: AnimatedSprite2D = $AnimatedSprite
@onready var collision: CollisionShape2D = $CollisionShape

var start: Vector2
var direction: Vector2
var goal: Vector2
var anim_prefix: String

func _ready() -> void:
	start = position
	anim_prefix = obstacle_name + str(randi_range(1,model_nb))
	set_goal(end)

func _physics_process(_delta: float) -> void:
	direction = (goal - position).normalized()
	velocity = direction * speed
	move_and_slide()
		
	if has_reached(end):
		set_goal(start)
	if has_reached(start):
		set_goal(end)

func has_reached(point: Vector2) -> bool:
	return tolerance > position.distance_to(point) 
	
func set_goal(point: Vector2) -> void:
	goal = point
	direction = (goal - position).normalized()
	var angle = direction.angle()
	
	if angle<-PI/3 and angle>(-2*PI/3):
		sprite.play(anim_prefix+"Up")
		collision.rotation = 90.0
	if angle<(2*PI/3) and angle>(PI/3):
		sprite.play(anim_prefix+"Down")
		collision.rotation = 90.0
	if angle<(-2*PI/3) or angle>(2*PI/3):
		sprite.play(anim_prefix+"Left")
		collision.rotation = 0.0
	if angle>(-PI/3) and angle<(PI/3):
		sprite.play(anim_prefix+"Right")
		collision.rotation = 0.0
	
