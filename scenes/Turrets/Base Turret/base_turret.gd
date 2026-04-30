extends Node2D
class_name Turret

@export var turret_range : float
@export var fire_rate : int # rpm (rounds per minute)
@export var bullet_scene : PackedScene
@export var max_ammo : int
@export var ammo_per_shot : int

# delay in seconds
var fire_delay_max : float = 60 / fire_rate if fire_rate != 0 else 0
var fire_delay : float = 0.0

var ammo : int = max_ammo

enum UPDATE_MODE { RAW_NUMBER = 1, MULTIPLIER = 2}

@onready var anim_sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var range_area : CollisionShape2D = $Area2D/CollisionShape2D
@onready var muzzle : Marker2D = $Muzzle

var body_detected : bool = false
var body_entered : Node2D = null

# mode 1 -> total rpm
# mode 2 -> base rpm multiplier
func update_fire_rate(mode: UPDATE_MODE, new_fire_rate : float) -> void:
	if mode == UPDATE_MODE.RAW_NUMBER:
		fire_rate = new_fire_rate
	elif mode == UPDATE_MODE.MULTIPLIER:
		fire_rate *= new_fire_rate
		
	fire_delay_max = 60.0 / float(fire_rate)

func update_range(mode: UPDATE_MODE, new_range: float) -> void:
	if mode == UPDATE_MODE.RAW_NUMBER:
		turret_range = new_range
	if mode == UPDATE_MODE.MULTIPLIER:
		turret_range *= new_range
	range_area.scale = Vector2(turret_range, turret_range)

func shooting(delta: float) -> void:
	var bullet = bullet_scene.instantiate()
	bullet.global_position = muzzle.global_position
	bullet.rotation = global_rotation - PI/2
	
	get_tree().root.add_child(bullet)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		body_detected = true
		body_entered = body

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		body_detected = false
		body_entered = null
