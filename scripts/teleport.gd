extends Area2D

@export var target_position_node: NodePath

#func _ready() -> void:
	#connect("body_entered",Callable(self,"_on_body_entered"))

func _on_body_entered(body: Node2D) -> void:
	print("teleport entered")
	if body.is_in_group("player"):
		var target_node = get_node_or_null(target_position_node)
		if target_node:
			body.global_position = target_node.global_position
