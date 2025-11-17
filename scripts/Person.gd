# scripts/Person.gd
extends Area2D

onready var sprite = $Sprite2D

# Cargar las 3 texturas de persona que tienes
var textures = [
	preload("res://assets/persona1.png"),
	preload("res://assets/persona2.png"),
	preload("res://assets/persona3.png")
]

# Velocidad de movimiento de la persona
var move_speed = 50
var direction = Vector2.ZERO

func _ready():
	# Elegir una de las 3 imágenes al azar
	sprite.texture = textures[randi() % textures.size()]
	
	# Dar una dirección aleatoria de movimiento
	direction = Vector2(rand_range(-1, 1), rand_range(-1, 1)).normalized()
	
	# Escalar la persona para que sea más visible (más grande)
	scale = Vector2(0.6, 0.6)

func _process(delta):
	if GameManager.is_game_active:
		# Mover la persona lentamente
		position += direction * move_speed * delta
		
		# Cambiar dirección ocasionalmente
		if randf() < 0.01:  # 1% de probabilidad cada frame
			direction = Vector2(rand_range(-1, 1), rand_range(-1, 1)).normalized()
		
		# Mantener la persona dentro de los límites de la pantalla
		var screen_size = get_viewport().size
		var margin = 50
		
		if position.x <= margin or position.x >= screen_size.x - margin:
			direction.x *= -1
		if position.y <= margin or position.y >= screen_size.y - margin:
			direction.y *= -1
			
		# Añadir una animación simple de "llamar" al taxi
		sprite.rotation_degrees = sin(OS.get_ticks_msec() * 0.005) * 10
