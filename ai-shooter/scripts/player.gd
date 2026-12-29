class_name Player extends Area2D

signal fired(spawn_position: Vector2)

@export var speed: float = 300.0
@export var fire_interval : float = 0.25

@onready var marker_2d: Marker2D = $Marker2D

const HALF_SIZE : Vector2 = Vector2(16,12)

var bullet_cooldown : float = 0.0

func _physics_process(delta: float) -> void:
	# contadores
	bullet_cooldown = maxf(bullet_cooldown - delta, 0.0)
	
	# movimento da nave
	var direction : Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var viewport_size : Vector2 = get_viewport_rect().size
	position += direction * speed * delta
	position = position.clamp(HALF_SIZE, viewport_size - HALF_SIZE)
	
	# disparo
	if Input.is_action_pressed("fire") and bullet_cooldown <= 0:
		bullet_cooldown = fire_interval
		fired.emit(marker_2d.global_position)
