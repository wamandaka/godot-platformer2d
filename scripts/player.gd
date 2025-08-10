extends CharacterBody2D


@export var SPEED := 300.0
@export var jump_power := 10
@export var max_health :=5
@export var weapon_damage :=1

var JUMP_VELOCITY = -10.0
var can_move := true
var health: int
var start_position: Vector2
var is_hurt := false
var is_dead := false
var hurt_duration := 0.3
var hurt_timer := 0.0
var curr_score: int
var attacking := false
var attack_cooldown := 0.9
var attact_timer :=0.0


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var hurt_sound: AudioStreamPlayer2D = $HurtSound
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound
@onready var ui: CanvasLayer = $"../UI"
@onready var attack_sound: AudioStreamPlayer2D = $AttackSound

func _ready() -> void:
	health = max_health

func take_damage(amount: int):
	health -= amount
	ui.decrease_health(amount)
	ui.set_health(health)
	is_hurt = true
	hurt_timer = hurt_duration
	hurt_sound.play()
	print("darah:" + str(health))
	
	if health <= 0:
		die()
	
func die():
	print("player mati")
	#collision_shape_2d.queue_free()
	is_dead = true
	can_move = false
	await get_tree().create_timer(1.5).timeout
	call_deferred("_reload_scene")

func _reload_scene():
	get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	if attact_timer > 0:
		attact_timer -= delta
	
	if is_hurt:
		hurt_timer -= delta
		if hurt_timer <= 0:
			is_hurt = false
		if animated_sprite.animation != "got_hit":
			animated_sprite.play("got_hit")
		return

	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY * jump_power
		jump_sound.play()

	if Input.is_action_just_pressed("attack") and attact_timer <= 0:
		attack()
		return
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	#play animations
	if !is_dead and not attacking:
		if is_on_floor():
			if direction == 0:
				animated_sprite.play("idle")
			else:
				animated_sprite.play("run")
		else:
			animated_sprite.play("jump")
		
	else:
		if is_dead:
			if animated_sprite.animation != "die":
				animated_sprite.play("die")
			velocity = Vector2.ZERO
			move_and_slide()
			return

	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
func attack():
	var overlapping_objects = $AttackArea.get_overlapping_areas()
	for area in overlapping_objects:
		var parent = area.get_parent()
		parent.take_damage(weapon_damage)
		
	attacking = true
	attact_timer = attack_cooldown
	animated_sprite.play("attack_2")
	attack_sound.play()
	
	await animated_sprite.animation_finished
	attacking = false
