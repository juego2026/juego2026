extends Node2D

@onready var arbol = $Arbol_Arce


func _unhandled_input(event: InputEvent) -> void:
	
	
	
	if event.is_action_pressed("attack"):
	
	
	
		if is_instance_valid(arbol):
			
			arbol.recibir_golpe()
