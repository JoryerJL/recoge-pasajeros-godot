# scripts/PauseMenu.gd
extends Control

onready var resume_button = $VBoxContainer/ResumeButton
onready var restart_button = $VBoxContainer/RestartButton
onready var menu_button = $VBoxContainer/MenuButton

var is_paused = false

func _ready():
	visible = false
	resume_button.connect("pressed", self, "_on_resume_button_pressed")
	restart_button.connect("pressed", self, "_on_restart_button_pressed")
	menu_button.connect("pressed", self, "_on_menu_button_pressed")

func _input(event):
	if event.is_action_pressed("ui_cancel") and GameManager.is_game_active:  # ESC key
		toggle_pause()

func toggle_pause():
	is_paused = !is_paused
	visible = is_paused
	get_tree().paused = is_paused

func _on_resume_button_pressed():
	toggle_pause()

func _on_restart_button_pressed():
	get_tree().paused = false
	get_tree().change_scene("res://scenes/MainGame.tscn")

func _on_menu_button_pressed():
	get_tree().paused = false
	get_tree().change_scene("res://scenes/Menu.tscn")