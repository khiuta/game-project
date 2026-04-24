extends Node2D

@export var shooting_range_multiplier : float = 1
@export var fire_rate : int = 30 # rpm (rounds per minute)
@export var bullet_scene : PackedScene = preload("res://scenes/bullet.tscn")
@export var max_ammo = 100
@export var ammo_per_shot = 1

# delay in seconds
var fire_delay_max : float = 60 / fire_rate
var fire_delay : float = 0.0

var ammo : int = max_ammo

# enemies in range
var enemies_detected : Array = []

@onready var anim_sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var range_area : CollisionShape2D = $Area2D/CollisionShape2D
@onready var muzzle : Marker2D = $Muzzle

var body_detected : bool = false
var body_entered : Node2D = null

# mode 1 -> total rpm
# mode 2 -> base rpm multiplier
func update_fire_rate(mode: int, new_fire_rate : float) -> void:
	if mode == 1:
		fire_rate = new_fire_rate
	elif mode == 2:
		fire_rate *= new_fire_rate
	else:
		print("Fire rate option not existent. Staying the same.")
		
	fire_delay_max = 60.0 / float(fire_rate)
	# speeding up the sprite animation if the rpm is too high
	if fire_delay_max < 1:
		anim_sprite.speed_scale = 1.0 / fire_delay_max

func shooting(delta: float) -> void:
	fire_delay += delta
	if ammo > 0 and fire_delay >= fire_delay_max:
		#print(fire_delay)
		anim_sprite.play("turret")
		
		var bullet = bullet_scene.instantiate()
		bullet.global_position = muzzle.global_position
		bullet.rotation = global_rotation - PI/2
		
		get_tree().root.add_child(bullet)
		
		ammo -= ammo_per_shot
		fire_delay = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_fire_rate(2, 4)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if body_detected:
		look_at(body_entered.position)
		# fix the sprite direction
		rotate(PI/2)
		shooting(delta)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		body_detected = true
		body_entered = body
		print("detectado")


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		body_detected = false
		body_entered = null
		print("saiu")
