class_name DashState
extends WalkState


@export var dash_cool_down_timer: Timer

var _time_left: float = 0.0
var _dash_direction: float = 1.0


func get_move_speed() -> float:
	return stats.dash_speed


func get_move_direction() -> float:
	return _dash_direction


func can_jump() -> bool:
	return false


func can_dash() -> bool:
	return false


func can_enter() -> bool:
	if dash_cool_down_timer:
		return dash_cool_down_timer.is_stopped()
	else:
		return true


func enter(_previous_state: State) -> void:
	_time_left = stats.dash_duration
	var input_dir: float = move_component.get_movement_direction()
	if not is_zero_approx(input_dir):
		_dash_direction = signf(input_dir)


func exit() -> void:
	if dash_cool_down_timer:
		dash_cool_down_timer.start()


func physics_update(delta: float) -> void:
	_time_left -= delta
	if _time_left <= 0.0:
		if is_zero_approx(move_component.get_movement_direction()):
			machine.change_state(&"idle")
		else:
			machine.change_state(&"walk")
		return
	
	super.physics_update(delta)