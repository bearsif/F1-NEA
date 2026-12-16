extends CanvasLayer

func _ready() -> void:
	$"../Car".health_updated.connect(_on_car_health_updated)
	$"../Car".speed_updated.connect(_on_speed_updated)
	$"..".lap_time_updated.connect(_on_lap_time_updated)
	$"..".fastest_lap_updated.connect(_on_fastest_lap_updated)
	
	

func _on_car_health_updated(updated_health: float) -> void:
	$DamageBar.value = updated_health
	
func _on_speed_updated(updated_speed: float) -> void:
	$Velocity.text = str("Velocity: ", int(updated_speed))
	
func _on_lap_time_updated(updated_lap_time: float) -> void:
	$LapTime.text = str("Lap Time: ", float(snapped(updated_lap_time, 0.001)))
	
func _on_fastest_lap_updated(updated_fastest_lap: float) -> void:
	$FastestLap.text = str("Fasetst Lap: ", float(snapped(updated_fastest_lap,0.001)))
