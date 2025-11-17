# scripts/GameManager.gd
extends Node

# Esta variable guardará el nombre del coche elegido.
# Empezará como "taxi" por defecto.
var selected_car = "taxi"

# Configuraciones del juego
var game_time = 30  # Tiempo del juego en segundos
var high_score = 0
var current_score = 0

# Estados del juego
var is_game_active = false

func _ready():
	# Cargar el high score
	load_high_score()

func start_game():
	is_game_active = true
	current_score = 0

func end_game():
	is_game_active = false
	if current_score > high_score:
		high_score = current_score
		save_high_score()

func save_high_score():
	var file = File.new()
	file.open("user://high_score.save", File.WRITE)
	file.store_32(high_score)
	file.close()

func load_high_score():
	var file = File.new()
	if file.file_exists("user://high_score.save"):
		file.open("user://high_score.save", File.READ)
		high_score = file.get_32()
		file.close()

# Función para obtener texto del vehículo seleccionado
func get_car_display_name():
	match selected_car:
		"taxi":
			return "Taxi"
		"combi":
			return "Combi"
		"pochi":
			return "Pochi"
		_:
			return "Vehículo"

# Función para reiniciar el juego
func reset_game():
	current_score = 0
	is_game_active = false
