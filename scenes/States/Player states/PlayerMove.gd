extends State
class_name PlayerMove

@export var animation_tree : AnimationTree
@export var player : Player
@export var player_speed : float = 100.0

func Enter():
	pass
	
func Physics_update(_delta: float):
	var input_direction : Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if input_direction == Vector2.ZERO:
		Transitioned.emit(self, "idle")
		return
	
	player.velocity = input_direction * player_speed
	animation_tree.set("parameters/Walk/blend_position", input_direction)
	player.previous_direction = input_direction
		
	
