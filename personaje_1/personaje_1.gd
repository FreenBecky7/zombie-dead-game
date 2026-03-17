extends CharacterBody2D
@export var speed = 350

# Añadir referencia al sprite del personaje
@onready var sprite = $Sprite2D  # Cambia el nombre si tu sprite tiene otro nombre



func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed

func _physics_process(delta):
	get_input()
	
	# Mueve al personaje
	move_and_slide()

	# Verificar límites de la pantalla
	clamp_position_to_screen()
	process_animation()
# Función que restringe al personaje dentro de los límites de la pantalla
func clamp_position_to_screen():
	var screen_size = get_viewport().size  # Tamaño real de la ventana
	var half_sprite_width = sprite.texture.get_width() / 2
	var half_sprite_height = sprite.texture.get_height() / 2

	# Asegurarse de que el personaje se mantenga dentro de los límites de la pantalla,
	# tomando en cuenta el tamaño del sprite
	position.x = clamp(position.x, half_sprite_width, screen_size.x - half_sprite_width)
	position.y = clamp(position.y, half_sprite_height, screen_size.y - half_sprite_height)
	#Crear metodo para animar personaje
func process_animation ():
	if velocity. x<0:
		$Sprite2D.flip_h=true
	else: $Sprite2D.flip_h=false
		
func game_overPlayer():
	print("Hola estoy en el game over")
	set_process(false)
	set_physics_process(false)
