class_name EnemyMoveComponent
extends MoveComponent


var _direction: float = 1.0
var _should_jump: bool = false

@onready var direction_timer: Timer = $DirectionTimer
@onready var jump_timer: Timer = $JumpTimer


func _ready() -> void:
	@warning_ignore("return_value_discarded")
	direction_timer.timeout.connect(_on_direction_timer_timeout)
	@warning_ignore("return_value_discarded")
	jump_timer.timeout.connect(_on_jump_timer_timeout)


func get_movement_direction() -> float:
	return _direction

func wants_jump() -> bool:
	if _should_jump:
		_should_jump = false
		return true
	return false


func _on_direction_timer_timeout() -> void:
	_direction = -1.0 if randf() > 0.5 else 1.0


func _on_jump_timer_timeout() -> void:
	_should_jump = true if randf() > 0.95 else false
