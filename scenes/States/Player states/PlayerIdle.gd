extends State
class_name PlayerIdle

@export var animation_tree : AnimationTree
@export var player : Player

func Enter():
	# play idle animation according to where the player was going
	# before stopping
	animation_tree.set("parameters/Idle/blend_position", player.previous_direction)
	
func Physics_update(_delta: float):
	player.velocity = Vector2.ZERO
	
	var input_direction : Vector2 = Input.get_vector("move_down", "move_left", "move_right", "move_up")
	
	if input_direction != Vector2.ZERO:
		Transitioned.emit(self, "move")
		return
