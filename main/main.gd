extends Node2D

const NIVEL_BASICO = 5
var cerebro_scene = preload("res://area_2d/area_2d.tscn")
var ene=preload("res://Enemigo/enemigo.tscn")
var level = 0
var screensize = Vector2.ZERO
var time_left = 0
var score = 0

@onready var GameOverTimer=Timer.new()
func _ready() -> void:
	randomize()
	time_left=2
	timer_opciones()
	$HUD.modificar_puntos(score)
	$HUD.modificar_tiempo(time_left)
	screensize = get_viewport().get_visible_rect().size
	generar_cerebros()

# Genera los cerebros en posiciones aleatorias dentro de la pantalla
func generar_cerebros():
	for index in range(NIVEL_BASICO + level):
		var cerebro = cerebro_scene.instantiate()
		cerebro.position=Vector2(randf_range(0, screensize.x),randf_range(0,screensize.y))
		$Contenedor.add_child(cerebro)
		cerebro.connect("picked",Callable(self,"on_area_picked"))

# Lógica del juego que se ejecuta cada frame
func _process(delta: float) -> void:
	# Solo generar nuevos cerebros cuando todos hayan sido recogidos
	if $Contenedor.get_child_count() == 0:
		level +=1
		time_left+=3
		$HUD.modificar_tiempo(time_left)
		generar_cerebros()

# Función que se llama cuando un cerebro es recogido
func on_area_picked(area):
	score+=1
	print("Hola, aquí anda el score: ", score)
	$HUD.modificar_puntos(score)
	area.queue_free()  # Elimina el nodo correctamente

func  timer_opciones():
	GameOverTimer.wait_time=5
	GameOverTimer.connect("timeout", Callable(self, "_onGameOverTimer_timeout"))
	add_child(GameOverTimer)
	
func _onGameOverTimer_timeout():
	get_tree().change_scene_to_file("res://menu/inicio.tscn")
	
func _on_gametimer_timeout() -> void:
	time_left-=1
	$HUD.modificar_tiempo(time_left)
	if time_left<=0:
		gameOver()

func gameOver():
	print("Estoy en el gameOver del main")
	$GameTimer.stop()
	$HUD/LblGameOver.visible=true
	$CharacterBody2D.game_overPlayer()
	GameOverTimer.start()

func _spawn_falling_enemigo():
	var enemigo= ene.instantiate()
	enemigo.position=Vector2(randi()%900,0)
	add_child(enemigo)
	
func _on_game_timer_timeout() -> void:
	print("Timer...")
	time_left-=1
	$HUD.modificar_tiempo(time_left)
	if time_left<=0:  # Asegúrate de que el nodo exista
		$HUD/LblGameOver.visible=true
		gameOver()


		

	


func _on_timer_enemigo_timeout() -> void:
	_spawn_falling_enemigo() 
