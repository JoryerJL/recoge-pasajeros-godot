# scripts/Menu.gd
extends Control

onready var play_button = $VBoxContainer/PlayButton
onready var instructions_button = $VBoxContainer/InstructionsButton
onready var high_score_label = $VBoxContainer/HighScoreLabel
onready var title_label = $VBoxContainer/TitleLabel

func _ready():
	# Conectar botones
	play_button.connect("pressed", self, "_on_play_button_pressed")
	instructions_button.connect("pressed", self, "_on_instructions_button_pressed")
	
	# Actualizar el high score en el menú
	high_score_label.text = "Récord: " + str(GameManager.high_score)

func _on_play_button_pressed():
	# Cambia a la escena de selección de coche
	get_tree().change_scene("res://scenes/CarSelection.tscn")

func _on_instructions_button_pressed():
	get_tree().change_scene("res://scenes/Instructions.tscn")
