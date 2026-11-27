
extends CharacterBody2D

# Velocidad del personaje en píxeles por segundo.
@export var velocidad: float = 100.0


# Se ejecuta en cada actualización de la física.
func _physics_process(_delta: float) -> void:
	# Detectamos las teclas WASD usando las acciones
	# que ya tenemos configuradas en el proyecto.
	var direccion = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	# Calculamos hacia dónde se moverá el personaje.
	velocity = direccion * velocidad

	# Movemos el personaje respetando las colisiones.
	move_and_slide()
