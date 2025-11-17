# scripts/AudioManager.gd
extends Node

# Sistema de audio básico para el juego
var pickup_sound_player: AudioStreamPlayer
var background_music_player: AudioStreamPlayer

func _ready():
	# Crear reproductores de audio
	pickup_sound_player = AudioStreamPlayer.new()
	background_music_player = AudioStreamPlayer.new()
	
	add_child(pickup_sound_player)
	add_child(background_music_player)
	
	# Configurar volumen
	pickup_sound_player.volume_db = -10
	background_music_player.volume_db = -20

func play_pickup_sound():
	# Solo reproducir si hay un sonido cargado
	if pickup_sound_player.stream:
		pickup_sound_player.play()

func play_background_music():
	if background_music_player.stream:
		background_music_player.play()

func stop_background_music():
	background_music_player.stop()