extends State
class_name TurretDetected

@export var turret : Turret

func Enter():
	turret.ammo = turret.max_ammo
	turret.fire_delay_max = 60.0 / float(turret.fire_rate)
	turret.fire_delay = turret.fire_delay_max
	print("fire delay: " + str(turret.fire_delay_max))

func shooting(delta: float) -> void:
	turret.fire_delay += delta
	if turret.ammo > 0 and turret.fire_delay >= turret.fire_delay_max:
		print("shooting after: " + str(turret.fire_delay) + "s")
		turret.anim_sprite.play("default")
		
		var bullet = turret.bullet_scene.instantiate()
		bullet.global_position = turret.muzzle.global_position
		bullet.rotation = turret.global_rotation - PI/2
		
		get_tree().root.add_child(bullet)
		
		turret.ammo -= turret.ammo_per_shot
		turret.fire_delay = 0.0

func Physics_update(_delta: float):
	if turret.body_detected:
		turret.look_at(turret.body_entered.position)
		# fix the sprite direction
		turret.rotate(PI/2)
		shooting(_delta)

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		turret.body_detected = false
		turret.body_entered = null
		Transitioned.emit(self, "idle")
