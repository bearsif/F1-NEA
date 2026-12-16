extends Node

signal lap_time_updated(updated_lap_time)
signal fastest_lap_updated(updated_fastest_lap)

var _lap_time: float = 0.0
var _fastest_lap: float = 10000.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		_lap_time += delta
		lap_time_updated.emit(float(_lap_time))


func _on_start_line_body_entered(body: Node2D) -> void:
		if _lap_time <= _fastest_lap:
			_fastest_lap = _lap_time
			fastest_lap_updated.emit(float(_fastest_lap))
		_lap_time = 0
	
