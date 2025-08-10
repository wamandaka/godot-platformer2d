extends Node2D

@export var speed := 60
@export var dmg := 1
@export var health := 2.0

var direction = 1
var taken_damage := false
static var heart_image := load("res://assets/sprites/heart.png")

@onready var ray_cast_right: RayCast2D = $Area2D/RayCastRight
@onready var ray_cast_left: RayCast2D = $Area2D/RayCastLeft
@onready var animated_sprite: AnimatedSprite2D = $Area2D/AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var box_container: BoxContainer = $BoxContainer


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for child in box_container.get_children():
		child.queue_free()
	for i in range(health):
		var text_rect = TextureRect.new()
		text_rect.texture = heart_image
		box_container.add_child(text_rect)
	if health <=0:
		animated_sprite.play("die")
		
		await animated_sprite.animation_finished
		#collision_shape_2d.queue_free()
		queue_free()
	if !taken_damage:
		animated_sprite.play("idle")
		if ray_cast_right.is_colliding():
			direction = -1
			animated_sprite.flip_h = true
		if ray_cast_left.is_colliding():
			direction = 1
			animated_sprite.flip_h = false
		position.x += direction * speed * delta

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.take_damage(dmg)

func take_damage(damage):
	health -= damage
	if animated_sprite.animation != "got_hit":
		animated_sprite.play("got_hit")
	print(health)
	taken_damage = true
	
	await animated_sprite.animation_finished
	taken_damage = false
