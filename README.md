# Recoge Pasajeros - Juego en Godot 3.2

## 🚗 Descripción del Juego

**Recoge Pasajeros** es un divertido juego de acción donde controlas un vehículo y tienes que recoger tantos pasajeros como puedas en un tiempo limitado de 30 segundos.

## 🎮 Características del Juego

### Vehículos Disponibles
- **Taxi**: El clásico vehículo de transporte urbano
- **Combi**: Para transportar más pasajeros
- **Pochi**: El vehículo más ágil

### Mecánicas de Juego
- ⏱️ **Timer de 30 segundos**: Recoge tantos pasajeros como puedas
- 🚗 **Sprites direccionales**: Los vehículos cambian de imagen según la dirección
- 🏃 **Pasajeros en movimiento**: Los pasajeros caminan por la pantalla
- 🎯 **Sistema de puntuación**: Cada pasajero recogido suma 1 punto
- 🏆 **Récord persistente**: Tu mejor puntuación se guarda automáticamente
- ⭐ **Efectos visuales**: Partículas al recoger pasajeros
- 🔊 **Efectos de sonido**: Audio al recoger cada pasajero

### Controles
- **Flechas del teclado** o **WASD**: Mover el vehículo
- **ESC**: Pausar el juego
- **Sprites direccionales**: El vehículo cambia de imagen según la dirección de movimiento

## 🛠️ Características Técnicas

### Adaptado para Godot 3.2
- ✅ Sintaxis compatible con Godot 3.2
- ✅ Nodos y señales actualizadas
- ✅ Sistema de escenas optimizado
- ✅ Configuración de proyecto correcta

### Mejoras Implementadas
- **Sistema de pausa**: Presiona ESC durante el juego
- **Pantalla de instrucciones**: Accesible desde el menú principal
- **Límite de pasajeros**: Máximo 8 pasajeros en pantalla simultáneamente
- **Efectos de partículas**: Visuales al recoger pasajeros
- **UI mejorada**: Interfaces más pulidas y responsivas
- **Navegación completa**: Botones para volver entre escenas

### Estructura del Proyecto
```
recoge-pasajeros/
├── assets/               # Imágenes del juego
├── scenes/              # Escenas del juego
│   ├── Menu.tscn           # Menú principal
│   ├── CarSelection.tscn   # Selección de vehículo
│   ├── MainGame.tscn       # Juego principal
│   ├── Player.tscn         # Jugador
│   ├── Person.tscn         # Pasajeros
│   ├── ParticleEffect.tscn # Efectos visuales
│   └── Instructions.tscn   # Pantalla de instrucciones
├── scripts/             # Scripts del juego
│   ├── GameManager.gd      # Gestor global del juego
│   ├── Menu.gd            # Lógica del menú
│   ├── CarSelection.gd    # Selección de vehículo
│   ├── MainGame.gd        # Lógica principal del juego
│   ├── Player.gd          # Control del jugador
│   ├── Person.gd          # Comportamiento de pasajeros
│   └── Instructions.gd    # Pantalla de ayuda
└── project.godot        # Configuración del proyecto
```

## 🚀 Cómo Jugar

1. **Inicia el juego** desde el menú principal
2. **Lee las instrucciones** si es tu primera vez
3. **Selecciona tu vehículo** favorito
4. **Recoge pasajeros** moviéndote por la pantalla
5. **¡Supera tu récord!**

## 🎯 Consejos para Obtener Más Puntos

- Los pasajeros se mueven lentamente, planifica tu ruta
- Mantente cerca del centro para acceder rápidamente a todos los lados
- Los pasajeros aparecen cada 1.5 segundos, ¡aprovecha cada oportunidad!
- Usa la rotación automática del vehículo para orientarte mejor

## 🔧 Instalación y Configuración

1. Abre el proyecto en **Godot 3.2** o superior (compatible con 3.x)
2. Asegúrate de que todos los assets estén importados correctamente
3. La escena principal está configurada en `scenes/Menu.tscn`
4. ¡Ejecuta el proyecto y disfruta!

## 📈 Características Avanzadas

- **Persistencia de datos**: El récord se guarda automáticamente
- **Sistema modular**: Fácil de expandir con nuevas características
- **Código documentado**: Comentarios explicativos en español
- **Arquitectura escalable**: Preparado para futuras mejoras

¡Disfruta jugando **Recoge Pasajeros**! 🎉