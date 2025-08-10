extends CanvasLayer

@export var max_health: int = 5
var curr_health: int
var curr_score: int = 0

@onready var health_label: Label = $Health
@onready var score_label: Label = $Score
@onready var game_manager: Node = %GameManager
@onready var h_box_container: HBoxContainer = $MarginContainer/HBoxContainer

static var heart_image := load("res://assets/sprites/heart.png")

func _ready() -> void:
	curr_health = max_health
	_update_health_text()
	_update_score_text()

func _update_health_text() -> void:
	health_label.text = "Health: " + str(curr_health)
	for child in h_box_container.get_children():
		child.queue_free()
		
	for i in range(curr_health):
		var text_rect = TextureRect.new()
		text_rect.texture = heart_image
		h_box_container.add_child(text_rect)

func _update_score_text() -> void:
	score_label.text = "Score: " + str(curr_score)

func increase_score() -> void:
	curr_score += 1
	_update_score_text()

func decrease_health(amount: int) -> void:
	curr_health = max(curr_health - amount, 0)
	_update_health_text()
	# Kamu bisa tambahkan logika game over jika curr_health == 0

func reset() -> void:
	curr_health = max_health
	curr_score = 0
	_update_health_text()
	_update_score_text()

func set_health(amount: int):
	curr_health = clamp(amount,0,max_health)
	_update_health_text()
