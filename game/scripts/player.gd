class_name Player
extends CharacterBody2D

enum TransportMean {SCOOTER, BIKE}

@export_range(0, 1000) var speed: float
@export var transportMean: TransportMean

func set_transport(mean: TransportMean) -> void:
	transportMean = mean

func calculate_direction(mean: TransportMean) -> Vector2:
	var direction
	match mean:
		TransportMean.SCOOTER:
			return Input.get_vector("scooter_left", "scooter_right", "scooter_up", "scooter_down").normalized()
		TransportMean.BIKE:
			return Vector2(0, 0)
	return Vector2(0,0)

func _physics_process(delta: float) -> void:
	var direction := calculate_direction(transportMean)
	velocity = speed * direction
	move_and_slide()
	position += velocity * delta
