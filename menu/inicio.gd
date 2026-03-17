extends Control

var main = preload("res://main/main.tscn")  # Carga la escena una vez

func _ready() -> void:
	pass  # No necesitas hacer nada aquí si no hay lógica adicional


func _on_button_pressed() -> void:
	var iniciar = main.instantiate()  # Usa la variable global 'main'
	add_child(iniciar)  # Agrega la escena instanciada al árbol de nodos
	$Label.visible = false  # Oculta el Label
	$Button.visible = false 
	$Button2.visible = false  # Oculta el Button
	

func _on_button_2_pressed() -> void:
	get_tree().quit()  # Cierra el juego
