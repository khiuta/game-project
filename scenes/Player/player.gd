extends CharacterBody2D
class_name Player

@onready var anim_sprite : AnimatedSprite2D = $AnimatedSprite2D

@export var speed : float = 100.0

# controls the sprite prior to the currently played sprite
var previous_direction : Vector2 = Vector2(0, 1) # facing down

func _physics_process(delta: float) -> void:
	move_and_slide()
