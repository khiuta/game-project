extends State
class_name PlayerMove

var direction_map : Dictionary = {
	Vector2(0, 0): "stopped",
	Vector2(1, 0): "walk_right_down",
	Vector2(-1, 0): "walk_left_down",
	Vector2(0, 1): "walk_down",
	Vector2(0, -1): "walk_up",
	Vector2(1, -1).normalized(): "walk_right_up",
	Vector2(-1, -1).normalized(): "walk_left_up",
	Vector2(1, 1).normalized(): "walk_right_down",
	Vector2(-1, 1).normalized(): "walk_left_down"
}

@export var player : CharacterBody2D
@export var player_speed : float = 100.0

@onready var player_sprite : AnimatedSprite2D = $"../../AnimatedSprite2D"

var player_direction : String

func Enter():
	pass
	
func Physics_update(_delta: float):
	var input_direction : Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if input_direction == Vector2.ZERO:
		Transitioned.emit(self, "Idle")
	
	player.velocity = input_direction * player_speed
	player_direction = direction_map.get(input_direction)
	if player_direction != "stopped": 
		player_sprite.play(player_direction)
	
	
