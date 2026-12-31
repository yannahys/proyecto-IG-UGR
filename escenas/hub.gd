extends CanvasLayer

# Referencias a nodos de la escena principal (asignar en el Inspector)
@export var sol: DirectionalLight3D
@export var world_env: WorldEnvironment
@export var nieve: GPUParticles3D

# Referencias a los controles de nuestra UI
@onready var panel: PanelContainer = $PanelControles
@onready var slider_hora: HSlider = $PanelControles/VBoxContainer/SliderHora
@onready var check_nieve: CheckButton = $PanelControles/VBoxContainer/CheckNieve
@onready var check_niebla: CheckButton = $PanelControles/VBoxContainer/CheckNiebla
@onready var check_glow: CheckButton = $PanelControles/VBoxContainer/CheckGlow
@onready var check_ssao: CheckButton = $PanelControles/VBoxContainer/CheckSSAO

var env: Environment
var cielo: ProceduralSkyMaterial

func _ready() -> void:
	# Empezamos con el panel oculto para disfrutar la escena limpia
	panel.visible = false

	# Guardamos acceso directo al Environment y al cielo procedural
	env = world_env.environment
	cielo = env.sky.sky_material as ProceduralSkyMaterial

	# Conectamos las señales por código (Patrón Observador visto en clase)
	slider_hora.value_changed.connect(_on_hora_cambiada)
	check_nieve.toggled.connect(_on_nieve_toggled)
	check_niebla.toggled.connect(_on_niebla_toggled)
	check_glow.toggled.connect(_on_glow_toggled)
	check_ssao.toggled.connect(_on_ssao_toggled)

	# Aplicamos la hora inicial del slider (noche)
	_on_hora_cambiada(slider_hora.value)

func _unhandled_input(event: InputEvent) -> void:
	# Pulsar Tab muestra/oculta el panel y libera/captura el ratón
	if event.is_action_pressed("toggle_ui"):
		panel.visible = not panel.visible
		if panel.visible:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _on_hora_cambiada(valor: float) -> void:
	# 1. Rotamos el Sol en el eje X: de 15° (noche) a -55° (mediodía)
	sol.rotation_degrees.x = lerp(15.0, -55.0, valor)
	sol.light_energy = lerp(0.15, 1.2, valor)

	# 2. Interpolamos los colores del cielo y la niebla con lerp()
	var cielo_noche := Color("#0a0f24")
	var cielo_dia := Color("#3a7bd5")
	var horiz_noche := Color("#1c263b")
	var horiz_atardecer := Color("#d97b43")
	var horiz_dia := Color("#a8c8f0")

	if valor < 0.5:
		var t := valor * 2.0 # normalizamos [0, 0.5] -> [0, 1]
		cielo.sky_top_color = cielo_noche.lerp(Color("#2a4d8f"), t)
		cielo.sky_horizon_color = horiz_noche.lerp(horiz_atardecer, t)
	else:
		var t := (valor - 0.5) * 2.0 # normalizamos [0.5, 1] -> [0, 1]
		cielo.sky_top_color = Color("#2a4d8f").lerp(cielo_dia, t)
		cielo.sky_horizon_color = horiz_atardecer.lerp(horiz_dia, t)

	# Ajustamos niebla y luz ambiental para que acompañen la hora del día
	env.fog_light_color = cielo.sky_horizon_color
	env.ambient_light_energy = lerp(0.25, 0.7, valor)

func _on_nieve_toggled(activo: bool) -> void:
	nieve.emitting = activo

func _on_niebla_toggled(activo: bool) -> void:
	env.fog_enabled = activo

func _on_glow_toggled(activo: bool) -> void:
	env.glow_enabled = activo

func _on_ssao_toggled(activo: bool) -> void:
	env.ssao_enabled = activo
