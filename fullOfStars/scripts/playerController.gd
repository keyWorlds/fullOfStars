extends CharacterBody2D

# Movimiento
var movimiento: Vector2 = Vector2.ZERO
var velocidad: float = 50.0
# Animaciones
@onready var sprite: AnimatedSprite2D = $AnimatedSprite
var animacion
var animacionEstatica
var puntosVida
var inventarioFood

@onready var menu: Window = get_node_or_null("../CanvasLayer/WindowDialog") as Window

func _ready():
	animacion = "idle_abajo"
	animacionEstatica = "idle_abajo"
	
	inventarioFood = 0
	puntosVida = 10
	
func _physics_process(_delta: float) -> void:
	movimiento = Vector2.ZERO
	
	if Input.is_action_pressed("ui_left") and !is_on_wall():
		movimiento.x = -velocidad
		animacion = "correr_izquierda"
		animacionEstatica = setAnimacion("izquierda")
	elif Input.is_action_pressed("ui_right") and !is_on_wall():
		movimiento.x = velocidad
		animacion = "correr_derecha"
		animacionEstatica = setAnimacion("derecha")
	elif Input.is_action_pressed("ui_up") and !is_on_wall():
		movimiento.y = -velocidad
		animacion = "correr_arriba"
		animacionEstatica = setAnimacion("arriba")
	elif Input.is_action_pressed("ui_down") and !is_on_wall():
		movimiento.y = velocidad
		animacion = "correr_abajo"
		animacionEstatica = setAnimacion("abajo")
	else:
		movimiento.x = 0
		movimiento.y = 0
		animacion = animacionEstatica

	if Input.is_key_pressed(KEY_I) and menu != null:
		menu.popup()
		menu.get_node("ItemList").clear()
		menu.get_node("ItemList").add_item("Alimentos: " + str(inventarioFood))
		menu.get_node("ItemList").add_item("Puntos de vida: " + str(puntosVida))

	sprite.play(animacion)
	velocity = movimiento
	move_and_slide()

func setAnimacion(direccion):
	var animacionElegida
	
	match direccion:
		"abajo":
			animacionElegida = "idle_abajo"
		"arriba":
			animacionElegida = "idle_arriba"
		"izquierda":
			animacionElegida = "idle_izquierda"
		"derecha":
			animacionElegida = "idle_derecha"

	return animacionElegida