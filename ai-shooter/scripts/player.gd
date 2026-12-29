extends Area2D

@export var speed: float = 300.0

func _physics_process(delta: float) -> void:
	var direction : Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	position += direction * speed * delta
