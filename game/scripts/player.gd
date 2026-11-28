class_name Player
extends CharacterBody2D

enum Transport {SCOOTER, BIKE}

@export_range(0, 500) var speed: float
@export_range(0, 500) var cameraOffsetSpeed: float
@export var transport: Transport
@export var camera: Camera2D

func set_transport(transport: Transport) -> void:
	transport = transport

func calculate_direction(tMean: Transport) -> Vector2:
	var direction
	match tMean:
		Transport.SCOOTER:
			return Input.get_vector("scooter_left", "scooter_right", "scooter_up", "scooter_down").normalized()
		Transport.BIKE:
			return Vector2(0, 0)
	return Vector2(0,0)

func _physics_process(delta: float) -> void:
	var direction := calculate_direction(transport)
	velocity = speed * direction
	move_and_slide()
	position += velocity * delta
	camera.offset = direction * cameraOffsetSpeed * delta
