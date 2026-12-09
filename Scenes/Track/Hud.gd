extends CanvasLayer

func _ready() -> void:
	$"../Car".health_updated.connect(_on_car_health_updated)
	$"../Car".speed_updated.connect(_on_speed_updated)
	

func _on_car_health_updated(updated_health: float) -> void:
	$DamageBar.value = updated_health
	
func _on_speed_updated(updated_speed: float) -> void:
	$Velocity.text = str("velocity: ", int(updated_speed))
