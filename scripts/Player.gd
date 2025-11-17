# scripts/Player.gd
extends Area2D

# Una señal personalizada que "emitiremos" cuando recojamos a alguien.
signal person_collected

# Exportar una variable la hace visible en el Inspector de Godot.
export var speed = 300 # Píxeles por segundo

onready var sprite = $Sprite2D

# Diccionarios para guardar las texturas direccionales de los coches
var car_textures = {
	"taxi": {
		"up": preload("res://assets/taxi/taxi-arriba.png"),
		"down": preload("res://assets/taxi/taxi-abajo.png"),
		"left": preload("res://assets/taxi/taxi-izquierda.png"),
		"right": preload("res://assets/taxi/taxi-derecha.png")
	},
	"combi": {
		"up": preload("res://assets/combi/combi-arriba.png"),
		"down": preload("res://assets/combi/combi-abajo.png"),
		"left": preload("res://assets/combi/combi-izquierda.png"),
		"right": preload("res://assets/combi/combi-derecha.png")
	},
	"pochi": {
		"up": preload("res://assets/pochi/pochi-arriba.png"),
		"down": preload("res://assets/pochi/pochi-abajo.png"),
		"left": preload("res://assets/pochi/pochi-izquierda.png"),
		"right": preload("res://assets/pochi/pochi-derecha.png")
	}
}

var screen_size
var current_direction = "down"  # Dirección inicial
var pickup_sound: AudioStreamPlayer

func _ready():
	# 1. Obtener el tamaño de la pantalla
	screen_size = get_viewport().size
	
	# 2. Configurar el sonido
	pickup_sound = AudioStreamPlayer.new()
	pickup_sound.stream = preload("res://assets/audio/hit.wav")
	pickup_sound.volume_db = -5
	add_child(pickup_sound)
	
	# 3. Cargar la textura inicial
	var car_name = GameManager.selected_car
	if car_textures.has(car_name):
		sprite.texture = car_textures[car_name][current_direction]
	
	# 4. Ajustar el tamaño del carro (más pequeño)
	sprite.scale = Vector2(0.25, 0.25)
	
	# 5. Conectar nuestra propia señal "area_entered"
	connect("area_entered", self, "_on_area_entered")

# _process se ejecuta en cada fotograma
func _process(delta):
	# Solo moverse si el juego está activo
	if not GameManager.is_game_active:
		return
		
	var velocity = Vector2.ZERO # Empezamos sin movernos
	var new_direction = current_direction
	
	# Detectar entradas de teclado (también WASD para más comodidad)
	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):
		velocity.x += 1
		new_direction = "right"
	if Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A):
		velocity.x -= 1
		new_direction = "left"
	if Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S):
		velocity.y += 1
		new_direction = "down"
	if Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W):
		velocity.y -= 1
		new_direction = "up"

	# Cambiar la textura si cambió la dirección
	if new_direction != current_direction and velocity.length() > 0:
		current_direction = new_direction
		var car_name = GameManager.selected_car
		if car_textures.has(car_name) and car_textures[car_name].has(current_direction):
			sprite.texture = car_textures[car_name][current_direction]

	# Normalizar la velocidad para que no te muevas más rápido en diagonal
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		
	# Mover al jugador
	position += velocity * delta
	
	# Limitar al jugador a la pantalla (con márgenes para el sprite)
	var margin = 32
	position.x = clamp(position.x, margin, screen_size.x - margin)
	position.y = clamp(position.y, margin, screen_size.y - margin)

# Esta función se llama AUTOMÁTICAMENTE por la señal "area_entered"
func _on_area_entered(area):
	# ¿El área con la que chocamos está en el grupo "people"?
	if area.is_in_group("people") and GameManager.is_game_active:
		# Reproducir sonido de recogida
		pickup_sound.play()
		
		# Crear efecto de partículas en la posición de la persona
		var particle_scene = preload("res://scenes/ParticleEffect.tscn")
		var particle_instance = particle_scene.instance()
		get_parent().add_child(particle_instance)
		particle_instance.global_position = area.global_position
		particle_instance.play_pickup_effect()
		
		# 1. Destruimos a la persona
		area.queue_free()
		
		# 2. Emitimos nuestra señal personalizada
		emit_signal("person_collected")
