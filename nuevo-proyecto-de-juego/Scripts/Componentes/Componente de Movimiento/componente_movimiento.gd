class_name MovementComponent
extends Node

@export_category("Referencias")
@export var body: CharacterBody2D

@export_category("Configuración")
@export var speed: float = 300.0
@export var jump_velocity: float = -400.0

# Cualquier controlador (InputComponent o la IA de un enemigo) escribe aquí
var direction: float = 0.0

func _physics_process(delta: float) -> void:
	if body == null:
		return

	# Gravedad
	if not body.is_on_floor():
		body.velocity += body.get_gravity() * delta

	# Movimiento horizontal
	if direction != 0.0:
		body.velocity.x = direction * speed
	else:
		body.velocity.x = move_toward(body.velocity.x, 0.0, speed)

	body.move_and_slide()

func jump() -> void:
	if body != null and body.is_on_floor():
		body.velocity.y = jump_velocity
