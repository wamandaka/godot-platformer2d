extends Node

var score := 0
@onready var label_score: Label = $LabelScore

func add_point() -> void:
	score += 1
	#print(score)
	label_score.text = "Skor anda adalah " + str(score)
