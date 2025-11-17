# scripts/ParticleEffect.gd
extends Node2D

onready var particles = $CPUParticles2D

func _ready():
	# Configurar partículas para efecto de recogida
	if particles:
		particles.emitting = false
		particles.amount = 20
		particles.lifetime = 1.0
		particles.local_coords = false
		particles.emission_shape = CPUParticles2D.EMISSION_SHAPE_SPHERE
		particles.spread = 45.0
		particles.initial_velocity = 100.0
		particles.gravity = Vector2(0, 98)
		particles.scale_amount = 0.5

func play_pickup_effect():
	if particles:
		particles.restart()
		particles.emitting = true
		
	# Auto-destruir después de un tiempo
	yield(get_tree().create_timer(2.0), "timeout")
	queue_free()