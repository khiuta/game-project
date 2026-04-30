extends Node2D

@export var speed: float = 2500.0
var velocity: Vector2 = Vector2.ZERO

func _ready():
	# Use the rotation assigned by the spawner to determine direction
	# This captures the 'dynamic' angle at the exact moment of creation
	velocity = Vector2.from_angle(rotation) * speed

func _process(delta: float):
	# Now simply move by that stored velocity
	global_position += velocity * delta
