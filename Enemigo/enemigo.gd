extends Area2D

@export var speed = 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	connect("body_entered", Callable(self, "_on_body_entered"))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$AnimatedSprite2D.play()
	position.y += speed * delta
	if position.y > 800:
		queue_free()

func _on_body_entered(body):
	if body.is_in_group("player"):
		body.die()  # Llama a la función de muerte en el jugador
		queue_free()  # Destruye al enemigo después de la colisión

func game_overChocolate():
	set_process(false)
	set_physics_process(false)
