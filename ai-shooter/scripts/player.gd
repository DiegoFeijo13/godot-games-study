extends Area2D

@export var speed: float = 300.0

const HALF_SIZE : Vector2 = Vector2(16,12)

func _physics_process(delta: float) -> void:
	var direction : Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var viewport_size : Vector2 = get_viewport_rect().size
	position += direction * speed * delta
	position = position.clamp(HALF_SIZE, viewport_size - HALF_SIZE)
