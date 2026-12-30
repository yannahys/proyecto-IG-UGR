extends CharacterBody3D

# Variables editables desde el Inspector (@export)
@export var velocidad: float = 5.0
@export var gravedad: float = 9.8
@export var sensibilidad_raton: float = 0.002

# Referencias a los nodos hijos (usamos @onready para obtenerlos cuando la escena está lista)
@onready var camara: Camera3D = $Camera3D
@onready var rayo: RayCast3D = $Camera3D/RayCast3D

func _ready() -> void:
	# Capturamos el ratón al empezar para poder mirar en primera persona
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	# 1. Rotar cámara con el movimiento del ratón
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		# Giro horizontal: rotamos TODO el cuerpo (eje Y global)
		rotate_y(-event.relative.x * sensibilidad_raton)
		# Giro vertical: rotamos SOLO la cámara (eje X local) y limitamos para no dar la vuelta
		camara.rotate_x(-event.relative.y * sensibilidad_raton)
		camara.rotation.x = clamp(camara.rotation.x, deg_to_rad(-80), deg_to_rad(80))

	# 2. Tecla Escape para liberar/volver a capturar el ratón
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	# Aplicamos gravedad si no estamos tocando el suelo
	if not is_on_floor():
		velocity.y -= gravedad * delta

	# Leemos la entrada del teclado usando el Input Map
	var input_dir := Vector2(
		Input.get_axis("izquierda", "derecha"),
		Input.get_axis("avanzar", "retroceder")
	)

	# Calculamos la dirección respecto hacia donde mira el Jugador (su transform.basis)
	var direccion := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if direccion:
		velocity.x = direccion.x * velocidad
		velocity.z = direccion.z * velocidad
	else:
		velocity.x = move_toward(velocity.x, 0, velocidad)
		velocity.z = move_toward(velocity.z, 0, velocidad)

	# Mueve el CharacterBody3D respetando colisiones y deslizamiento
	move_and_slide()
	
	# Comprobamos si el RayCast3D choca con un objeto interactuable al pulsar [E]
	if Input.is_action_just_pressed("interactuar") and rayo.is_colliding():
		var objeto = rayo.get_collider()
		# Buena práctica vista en clase: comprobar validez antes de llamar al método
		if is_instance_valid(objeto) and objeto.has_method("alternar"):
			objeto.alternar()
