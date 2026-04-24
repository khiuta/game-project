extends State
class_name PlayerIdle

@export var player : CharacterBody2D

func Enter():
	pass
	
func Physics_update(_delta: float):
	var input_direction : Vector2 = Input.get_vector("move_down", "move_left", "move_right", "move_up")
	
	if input_direction != Vector2.ZERO:
		Transitioned.emit(self, "move")
