extends Area2D

var tween: Tween
signal picked
var screensize = Vector2.ZERO  # Tamaño de la pantalla

# Llamado cuando el nodo entra en el árbol de la escena por primera vez
func _ready() -> void:
	tween = create_tween()
#Efecto escalar
	tween.tween_property($Sprite2D,"scale", Vector2(0.2, 0.2), 0.2) #Colocar los
	tween.tween_property($Sprite2D, "scale", Vector2(0.2,0.2),0.2)
# Efecto de desvanecer
	tween.tween_property($Sprite2D, "modulate:a", 0.0,2.0)
	tween.tween_property($Sprite2D,"modulate:a", 1.0,1.0)
	tween.tween_property($Sprite2D, "rotation", 2 * PI * 2, 2.0)
	connect("body_entered",Callable(self,"_on_body_entered"))
 
#Conectar la señal que permite la interacción de los objetos connect("body_entered", Callable(self, "_on_body_entered")
	screensize = get_viewport().get_visible_rect().size
	limitar_posicion()

# Función que limita la posición del cerebro dentro de la pantalla
func limitar_posicion():
	var cerebro_size = Vector2.ZERO
	var shape = get_node("CollisionShape2D").shape
	if shape is RectangleShape2D:
		cerebro_size = shape.get_extents() * scale
	elif shape is CircleShape2D:
		cerebro_size = Vector2(shape.radius, shape.radius) * scale

	# Limitar la posición para que no se salga de la pantalla
	position.x = clamp(position.x, cerebro_size.x / 0.3, screensize.x - cerebro_size.x / 0.3)
	position.y = clamp(position.y, cerebro_size.y / 0.3, screensize.y - cerebro_size.y / 0.3)

	print("Posición ajustada del cerebro: ", position)

# Llamado cuando el cerebro es recogido
func pickup():
	tween.play()
	call_deferred("queue_free")

# Llamado cuando otro cuerpo entra en el área del cerebro (señal)
func _on_body_entered(body):
	if body.is_in_group("player"):
		emit_signal("picked", self)
		queue_free()
