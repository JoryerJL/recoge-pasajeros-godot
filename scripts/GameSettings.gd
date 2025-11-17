# scripts/GameSettings.gd
extends Node

# Configuraciones del juego
var game_difficulty = "Normal"
var sound_enabled = true
var fullscreen = false

# Configuraciones de dificultad
var difficulty_settings = {
	"Fácil": {
		"game_time": 90,
		"spawn_rate": 2.0,
		"person_speed": 30
	},
	"Normal": {
		"game_time": 60,
		"spawn_rate": 1.5,
		"person_speed": 50
	},
	"Difícil": {
		"game_time": 45,
		"spawn_rate": 1.0,
		"person_speed": 70
	}
}

func get_current_settings():
	return difficulty_settings[game_difficulty]

func save_settings():
	var config = ConfigFile.new()
	config.set_value("settings", "difficulty", game_difficulty)
	config.set_value("settings", "sound_enabled", sound_enabled)
	config.set_value("settings", "fullscreen", fullscreen)
	config.save("user://settings.cfg")

func load_settings():
	var config = ConfigFile.new()
	if config.load("user://settings.cfg") == OK:
		game_difficulty = config.get_value("settings", "difficulty", "Normal")
		sound_enabled = config.get_value("settings", "sound_enabled", true)
		fullscreen = config.get_value("settings", "fullscreen", false)