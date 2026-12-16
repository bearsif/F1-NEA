extends CharacterBody2D

class_name Car

signal health_updated(updated_health)
signal speed_updated(updated_speed)


@export var max_speed: float = 300.0
@export var friction: float = 300.0
@export var acceleration: float = 100
@export var steer_strength: float = 6.0
@export var min_steer_factor: float = 0.5
@export var bounce_time: float = 0.8
@export var bounce_force: float = 30.0
@export var max_health: float = 100.0

var _throttle: float = 0.0
var _steer: float = 0.0
var _speed: float = 0.0
var _health: float = max_health
var _damage_cooldown: float = 0.5
var _start_position: Vector2
var _start_rotation: float
var _saved_position: Vector2
var _saved_rotation: float


func _ready() -> void:
	_start_position = global_position
	_start_rotation = global_rotation



func _process(_delta: float) -> void:
	_throttle = Input.get_action_strength("ui_up")
	_steer = Input.get_axis("ui_left", "ui_right")
	
	
func _physics_process(delta: float) -> void:
	apply_throttle(delta)
	apply_rotation(delta)
	velocity = transform.x * _speed
	speed_updated.emit(_speed)
	move_and_slide()
	if get_slide_collision_count() > 0 and _damage_cooldown <= 0:
		take_damage(_speed * 0.05)
		_damage_cooldown = 0.5
		_speed = 0
	_damage_cooldown -= delta
		 
		
		
func take_damage(amount: float) -> void:
	_health = clampf(_health - amount, 0.0, max_health)
	max_speed = clampf((_health/100) * 300.0, 150.0, 300.0)
	if _health <= 0:
		_saved_position = global_position - Vector2(20, 20)
		_saved_rotation = global_rotation
		_respawn()
	health_updated.emit(_health)
	

func apply_throttle(delta: float) -> void:
	if _throttle > 0.0:
		_speed += acceleration * delta
		acceleration = ((300 - _speed)/ 300) * 150
	else:
		_speed -= friction * delta
		
	_speed = clampf(_speed, 0.0, max_speed)
	
func get_steer_factor() -> float:
	return clampf(
		1.0 - pow(_speed/ max_speed, 2.0),
		min_steer_factor,
		1.0
	) * steer_strength
	
		
		
func apply_rotation(delta: float) -> void:
	rotate(get_steer_factor() * delta * _steer)
	
func _reset() -> void:
	global_position = _start_position
	global_rotation = _start_rotation
	_health = 100
	
func _respawn() -> void:
	global_position = _saved_position
	global_rotation = _saved_rotation
	max_speed = 300
	_health = 100
	
	
		
		
		
		
