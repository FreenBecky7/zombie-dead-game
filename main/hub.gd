extends Control

func modificar_tiempo(new_val):
	$MarginContainer/LblTimer.text=str(new_val)
# Called when the node enters the scene tree for the first time.
func modificar_puntos(new_val):
	$MarginContainer/LblScore.text=str(new_val)
