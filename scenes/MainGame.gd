# scripts/MainGame.gd
extends Node

# Cargamos la ESCENA de la persona, no solo la imagen
export var person_scene: PackedScene = preload("res://scenes/Person.tscn")

onready var player = $Player
onready var score_label = $UI/ScoreLabel
onready var time_label = $UI/TimeLabel
onready var spawn_timer = $PersonSpawnTimer
onready var game_timer = $GameTimer
onready var game_over_panel = $UI/GameOverPanel
onready var final_score_label = $UI/GameOverPanel/VBoxContainer/FinalScoreLabel
onready var high_score_label = $UI/GameOverPanel/VBoxContainer/HighScoreLabel
onready var restart_button = $UI/GameOverPanel/VBoxContainer/RestartButton
onready var menu_button = $UI/GameOverPanel/VBoxContainer/MenuButton
onready var pause_menu = $UI/PauseMenu
onready var pause_resume_button = $UI/PauseMenu/Panel/VBoxContainer/ResumeButton
onready var pause_restart_button = $UI/PauseMenu/Panel/VBoxContainer/RestartButton
onready var pause_menu_button = $UI/PauseMenu/Panel/VBoxContainer/MenuButton2

var score = 0
var time_left = 30
var screen_size
var is_paused = false

func _ready():
	# Obtener tamaño de pantalla
	screen_size = get_viewport().size
	
	# Conectar señales
	spawn_timer.connect("timeout", self, "_on_person_spawn_timer_timeout")
	game_timer.connect("timeout", self, "_on_game_timer_timeout")
	player.connect("person_collected", self, "_on_player_collected_person")
	restart_button.connect("pressed", self, "_on_restart_button_pressed")
	menu_button.connect("pressed", self, "_on_menu_button_pressed")
	
	# Conectar botones de pausa
	pause_resume_button.connect("pressed", self, "_on_pause_resume_button_pressed")
	pause_restart_button.connect("pressed", self, "_on_pause_restart_button_pressed")
	pause_menu_button.connect("pressed", self, "_on_pause_menu_button_pressed")
	
	# Configurar temporizadores
	game_timer.wait_time = 1.0  # 1 segundo
	spawn_timer.wait_time = 1.5  # Aparece una persona cada 1.5 segundos
	
	# Inicializar juego
	start_game()

func start_game():
	GameManager.start_game()
	score = 0
	time_left = GameManager.game_time
	
	# Actualizar UI
	update_ui()
	
	# Ocultar panel de game over
	game_over_panel.visible = false
	
	# Iniciar temporizadores
	spawn_timer.start()
	game_timer.start()

func update_ui():
	score_label.text = "Pasajeros: " + str(score)
	time_label.text = "Tiempo: " + str(time_left)

func _on_player_collected_person():
	score += 1
	GameManager.current_score = score
	update_ui()

func _on_person_spawn_timer_timeout():
	if not GameManager.is_game_active:
		return
		
	# Limitar el número máximo de personas en pantalla
	var current_people = get_tree().get_nodes_in_group("people")
	if current_people.size() >= 8:  # Máximo 8 personas
		return
		
	# Crear una instancia de la escena del pasajero
	var person_instance = person_scene.instance()
	
	# Elegir una posición aleatoria en la pantalla (con márgenes)
	var margin = 50
	var random_x = rand_range(margin, screen_size.x - margin)
	var random_y = rand_range(margin, screen_size.y - margin)
	person_instance.global_position = Vector2(random_x, random_y)
	
	# Añadirlo a la escena
	add_child(person_instance)

func _on_game_timer_timeout():
	if not GameManager.is_game_active:
		return
		
	time_left -= 1
	update_ui()
	
	if time_left <= 0:
		end_game()

func end_game():
	GameManager.end_game()
	
	# Detener temporizadores
	spawn_timer.stop()
	game_timer.stop()
	
	# Eliminar todas las personas restantes
	var people = get_tree().get_nodes_in_group("people")
	for person in people:
		person.queue_free()
	
	# Mostrar panel de game over
	show_game_over()

func show_game_over():
	game_over_panel.visible = true
	final_score_label.text = "Puntuación Final: " + str(score)
	
	if score >= GameManager.high_score:
		high_score_label.text = "¡NUEVO RÉCORD! " + str(score)
		high_score_label.modulate = Color.gold
	else:
		high_score_label.text = "Récord: " + str(GameManager.high_score)
		high_score_label.modulate = Color.white

func _on_restart_button_pressed():
	get_tree().change_scene("res://scenes/MainGame.tscn")

func _on_menu_button_pressed():
	get_tree().change_scene("res://scenes/Menu.tscn")

func _input(event):
	if event.is_action_pressed("ui_cancel") and GameManager.is_game_active:  # ESC key
		toggle_pause()

func toggle_pause():
	is_paused = !is_paused
	pause_menu.visible = is_paused
	get_tree().paused = is_paused

func _on_pause_resume_button_pressed():
	toggle_pause()

func _on_pause_restart_button_pressed():
	get_tree().paused = false
	get_tree().change_scene("res://scenes/MainGame.tscn")

func _on_pause_menu_button_pressed():
	get_tree().paused = false
	get_tree().change_scene("res://scenes/Menu.tscn")
