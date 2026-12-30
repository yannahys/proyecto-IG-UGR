extends StaticBody3D

# Referencias a los hijos del grafo de escena
@onready var luz: OmniLight3D = $LuzFuego
@onready var fuego: GPUParticles3D = $Fuego
@onready var humo: GPUParticles3D = $Humo
@onready var chispas: GPUParticles3D = $Chispas

var encendida: bool = true
var tiempo: float = 0.0

func _process(delta: float) -> void:
	# Si está encendida, hacemos parpadear ligeramente la energía de la luz con senos
	if encendida:
		tiempo += delta
		luz.light_energy = 3.0 + sin(tiempo * 8.0) * 0.4 + sin(tiempo * 17.0) * 0.2

# Esta función la llamará el Jugador cuando pulse [E] mirando la hoguera
func alternar() -> void:
	encendida = not encendida
	fuego.emitting = encendida
	humo.emitting = encendida
	chispas.emitting = encendida
	luz.visible = encendida
