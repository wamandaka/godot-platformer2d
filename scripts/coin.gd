extends Area2D

@onready var game_manager: Node = %GameManager
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var ui: CanvasLayer = $"../../UI"

func _on_body_entered(_body: Node2D) -> void:
	print("coin touched")
	game_manager.add_point()
	ui.increase_score()
	#queue_free()
	animation_player.play("pickup")
