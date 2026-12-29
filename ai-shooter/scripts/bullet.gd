class_name Bullet extends Area2D

@onready var visible_on_screen_notifier_2d: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D

@export var speed : float = 600.0

func _ready() -> void:
	visible_on_screen_notifier_2d.screen_exited.connect(_on_screen_exited)	

func _physics_process(delta: float) -> void:
	position.x += speed * delta

func _on_screen_exited() -> void:
	queue_free()
