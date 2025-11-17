# scripts/CarSelection.gd
extends Control

onready var taxi_button = $VBoxContainer/CarsContainer/TaxiButton
onready var combi_button = $VBoxContainer/CarsContainer/CombiButton
onready var pochi_button = $VBoxContainer/CarsContainer/PochiButton
onready var back_button = $VBoxContainer/BackButton

func _ready():
	# Conectar los botones a este script
	taxi_button.connect("pressed", self, "_on_taxi_button_pressed")
	combi_button.connect("pressed", self, "_on_combi_button_pressed")
	pochi_button.connect("pressed", self, "_on_pochi_button_pressed")
	back_button.connect("pressed", self, "_on_back_button_pressed")

func _on_taxi_button_pressed():
	GameManager.selected_car = "taxi"
	get_tree().change_scene("res://scenes/MainGame.tscn")

func _on_combi_button_pressed():
	GameManager.selected_car = "combi"
	get_tree().change_scene("res://scenes/MainGame.tscn")

func _on_pochi_button_pressed():
	GameManager.selected_car = "pochi"
	get_tree().change_scene("res://scenes/MainGame.tscn")

func _on_back_button_pressed():
	get_tree().change_scene("res://scenes/Menu.tscn")
