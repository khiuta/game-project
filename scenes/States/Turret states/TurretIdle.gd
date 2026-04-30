extends State
class_name TurretIdle

@export var turret : Turret

func Enter():
	pass
	
func Physics_update(_delta: float):
	pass
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		turret.body_detected = true
		turret.body_entered = body
		Transitioned.emit(self, "detected")
