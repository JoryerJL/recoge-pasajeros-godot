# scripts/Instructions.gd
extends Control

onready var back_button = $VBoxContainer/BackButton

func _ready():
	back_button.connect("pressed", self, "_on_back_button_pressed")

func _on_back_button_pressed():
	get_tree().change_scene("res://scenes/Menu.tscn")