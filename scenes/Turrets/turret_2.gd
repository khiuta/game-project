extends Turret

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_range(UPDATE_MODE.RAW_NUMBER, 200)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
