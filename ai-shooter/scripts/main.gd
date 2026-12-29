extends Node2D

const BULLET = preload("uid://m8c6j1n373ra")

@onready var player: Player = $Player

func _ready() -> void:
	player.fired.connect(_on_player_fire)
	

func _on_player_fire(spawn_position : Vector2) -> void:
	var bullet : Bullet = BULLET.instantiate()
	add_child(bullet)
	bullet.global_position = spawn_position
